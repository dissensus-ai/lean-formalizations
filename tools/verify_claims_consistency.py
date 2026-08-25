#!/usr/bin/env python3
import argparse
import json
import re
from pathlib import Path
from typing import Dict, List, Tuple

ROOT = Path(__file__).resolve().parents[1]
COVERAGE = ROOT / "coverage.json"
CLAIMS = ROOT / "claims_matrix.json"
README = ROOT / "README.md"
PAPERMAP_ROOT = ROOT / "FarzullaProofs"
DEFAULT_REPORT = ROOT / "reports" / "paper_verification_report.md"

HEAD_RE = re.compile(r"^##\s+(.*)$")
BULLET_RE = re.compile(r"^-\s+(.*)$")
# Coverage-table row in the root README:
#   | `Module` | paper | status | what the Lean proves | theorems |
# The trailing theorem count is what distinguishes these from the per-module
# theorem tables, whose third column is prose.
README_ROW_RE = re.compile(
    r"^\|\s*`([A-Za-z0-9_]+)`\s*\|[^|]*\|\s*([^|]+?)\s*\|[^|]*\|\s*\d+\s*\|$"
)

# Status vocabulary. The Bronze/Silver/Gold tiering was withdrawn in the August 2026
# audit: it was self-assigned, it was applied to nearly every module, and the gates
# below keyed on the substrings "gold"/"silver" — so relabelling a module to anything
# else silently switched enforcement off. Statuses are now an explicit closed set and
# an unrecognised status is a FAIL, not a pass.
KNOWN_STATUSES = {
    "definitional-algebra",
    "definitional-algebra-assumption-carried",
    "retracted-functional",
}
# Statuses that assert dependence on assumptions Lean cannot discharge. These must
# carry non-empty paper-level assumption tags.
STATUSES_REQUIRING_TAGS = {
    "definitional-algebra-assumption-carried",
    "retracted-functional",
}


def parse_sections(text: str) -> Dict[str, List[str]]:
    sections: Dict[str, List[str]] = {}
    cur = None
    for line in text.splitlines():
        m = HEAD_RE.match(line.strip())
        if m:
            cur = m.group(1).strip()
            sections[cur] = []
            continue
        if cur is not None:
            sections[cur].append(line.rstrip("\n"))
    return sections


def bullets(lines: List[str]) -> List[str]:
    out = []
    for line in lines:
        m = BULLET_RE.match(line.strip())
        if m:
            out.append(m.group(1).strip())
    return out


def papermap_status(module: str) -> str:
    pm = PAPERMAP_ROOT / module / "PaperMap.md"
    if not pm.exists():
        return ""
    sections = parse_sections(pm.read_text(encoding="utf-8"))
    for heading, lines in sections.items():
        if heading.strip().lower() == "status":
            bs = bullets(lines)
            return bs[0] if bs else ""
    return ""


def readme_statuses() -> Dict[str, str]:
    """Statuses declared in the root README coverage table, keyed by module."""
    if not README.exists():
        return {}
    out: Dict[str, str] = {}
    for line in README.read_text(encoding="utf-8").splitlines():
        m = README_ROW_RE.match(line.rstrip())
        if m:
            out.setdefault(m.group(1), m.group(2).strip())
    return out


def severity(flag: bool) -> str:
    return "FAIL" if flag else "PASS"


def main() -> int:
    ap = argparse.ArgumentParser(description="Verify claims/status consistency and emit report.")
    ap.add_argument("--report", type=Path, default=DEFAULT_REPORT)
    args = ap.parse_args()

    cov = json.loads(COVERAGE.read_text(encoding="utf-8"))
    cm = json.loads(CLAIMS.read_text(encoding="utf-8"))

    cov_by_module = {p["module"]: p["status"] for p in cov["papers"]}
    cm_papers = {p["module"]: p for p in cm["papers"]}
    readme_by_module = readme_statuses()

    modules = sorted(set(cov_by_module) | set(cm_papers))
    rows = []
    fail = False

    for module in modules:
        cov_status = cov_by_module.get(module, "")
        cm_status = cm_papers.get(module, {}).get("status", "")
        pm_status = papermap_status(module)
        rm_status = readme_by_module.get(module, "")

        status_mismatch = not (
            cov_status == cm_status == pm_status == rm_status and cov_status != ""
        )

        claims = [c for c in cm["claims"] if c["module"] == module]
        claim_count = len(claims)
        transfer_claims = [c for c in claims if "transfer" in c["mapping_section"].lower()]
        transfer_without_tags = [c for c in transfer_claims if not c.get("assumption_tags")]
        gold_claims = [c for c in claims if "gold" in c["mapping_section"].lower()]
        gold_or_transfer = [c for c in claims if ("gold" in c["mapping_section"].lower() or
                                                  "transfer" in c["mapping_section"].lower())]
        missing_claim_level = [
            c for c in gold_or_transfer if c.get("assumption_scope") != "claim_level"
        ]

        # Rule: modules carrying assumptions must expose non-empty paper-level tags.
        #
        # This used to key on the substrings "gold"/"silver". That was a hole: relabelling a
        # module to any status not containing those words silently disabled enforcement,
        # so a downgrade looked like a pass. The check now works off an explicit status
        # vocabulary and FAILS CLOSED on anything it does not recognise.
        paper_tags = cm_papers.get(module, {}).get("assumption_tags", [])
        status_unknown = cov_status not in KNOWN_STATUSES
        needs_tags = cov_status in STATUSES_REQUIRING_TAGS
        gold_needs_tags = needs_tags  # retained key name for report compatibility
        gold_missing_tags = needs_tags and not paper_tags
        silver_missing_tags = status_unknown

        # Rule: modules with transfer claims should have assumption tags in matrix.
        transfer_missing_tags = len(transfer_without_tags) > 0
        # Rule: for gold modules, all gold/transfer claims should be claim-level tagged.
        gold_claim_level_missing = gold_needs_tags and len(missing_claim_level) > 0

        module_fail = (
            status_mismatch
            or gold_missing_tags
            or silver_missing_tags
            or transfer_missing_tags
            or gold_claim_level_missing
        )
        fail = fail or module_fail

        rows.append(
            {
                "module": module,
                "coverage_status": cov_status,
                "claims_status": cm_status,
                "papermap_status": pm_status,
                "readme_status": rm_status,
                "claim_count": claim_count,
                "transfer_claims": len(transfer_claims),
                "gold_claims": len(gold_claims),
                "assumption_tags": len(paper_tags),
                "claim_level_missing": len(missing_claim_level),
                "status_check": severity(status_mismatch),
                "gold_tag_check": severity(gold_missing_tags),
                "silver_tag_check": severity(silver_missing_tags),
                "transfer_tag_check": severity(transfer_missing_tags),
                "claim_level_check": severity(gold_claim_level_missing),
                "module_result": severity(module_fail),
            }
        )

    lines = []
    lines.append("# Paper Verification Report")
    lines.append("")
    lines.append("Generated by `tools/verify_claims_consistency.py`.")
    lines.append("")
    lines.append("## Summary")
    lines.append("")
    lines.append(f"- Modules checked: {len(rows)}")
    lines.append(f"- Overall result: {'FAIL' if fail else 'PASS'}")
    lines.append("")
    lines.append("## Per-paper checks")
    lines.append("")
    lines.append("| Module | Coverage | Claims | PaperMap | README | Claims | Gated | Transfer | Tags | Missing CL | Status Sync | Assumption Tags | Status Known | Transfer Tags | Claim-level | Result |")
    lines.append("|---|---|---|---|---|---:|---:|---:|---:|---:|---|---|---|---|---|---|")
    for r in rows:
        lines.append(
            f"| {r['module']} | {r['coverage_status']} | {r['claims_status']} | {r['papermap_status']} | "
            f"{r['readme_status'] or '(absent)'} | "
            f"{r['claim_count']} | {r['gold_claims']} | {r['transfer_claims']} | {r['assumption_tags']} | "
            f"{r['claim_level_missing']} | {r['status_check']} | {r['gold_tag_check']} | "
            f"{r['silver_tag_check']} | {r['transfer_tag_check']} | {r['claim_level_check']} | {r['module_result']} |"
        )

    lines.append("")
    lines.append("## Rules")
    lines.append("")
    lines.append("- `Status Sync`: `coverage.json`, `claims_matrix.json`, `PaperMap.md`, and the root `README.md` coverage table must all carry the same status.")
    lines.append("  Scope: checked for modules tracked in `coverage.json`/`claims_matrix.json` only, so README rows for untracked shared infrastructure (`Common`) are ignored.")
    lines.append("- `Assumption Tags`: modules whose status carries assumptions "
                 f"({', '.join(sorted(STATUSES_REQUIRING_TAGS))}) must expose non-empty assumption tags.")
    lines.append("- `Status Known`: the status must be in the declared vocabulary "
                 f"({', '.join(sorted(KNOWN_STATUSES))}). Unrecognised statuses FAIL. "
                 "This is deliberate: the previous version keyed on the substrings `gold`/`silver`, "
                 "so relabelling a module to anything else silently disabled its gates.")
    lines.append("- `Transfer Tags`: modules with transfer mappings must expose assumption tags in matrix.")
    lines.append("- `Claim-level`: assumption-carrying modules must use claim-level assumptions on gold/transfer claims.")
    lines.append("")
    lines.append("**What this report is not.** Every check here is a metadata-consistency check: "
                 "that labels agree across files and that declared tags are present. Nothing here "
                 "assesses whether a proof does any work. A `PASS` means the bookkeeping is coherent. "
                 "It is not an audit of mathematical substance.")

    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text("\n".join(lines) + "\n", encoding="utf-8")

    print(f"Wrote {args.report}")
    return 1 if fail else 0


if __name__ == "__main__":
    raise SystemExit(main())
