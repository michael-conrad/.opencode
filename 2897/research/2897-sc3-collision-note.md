# Evidence note — 2897 SC-3 RED run voided by fixture-path collision (2026-12-29)

- Finding: `setup-fixture-issues.sh` derives each fixture's flat path from the directory name's leading digits (`grep -oE '^[0-9]+'`). All five `2897-scN-fixture` dirs mapped to the single flat path `.issues/2897/`, last-copy-wins (glob order ⇒ SC-7 content).
- Effect: SC-3's RED run agent resolved `#2897-sc3-fixture` to `.issues/2897/` (containing SC-1 content) and implemented the wrong fixture — note_filter, not the two-stage slug plan. Its session is valid harness behavior but is not SC-3 evidence.
- Valid runs unaffected: SC-1's run read `.issues/2897/` which held SC-1's content (correct for that run); SC-2's run diffed and resolved `.issues/open/2897-sc2-fixture` (correct SC-2 content).
- Remediation: fixtures renamed to unique numeric prefixes (289701/289702/289703/289704/289707-scN-fixture), prompts updated, committed and pushed on the feature branch. SC-3 re-runs post-rename; SC-4's in-flight pre-rename run is evaluated for fixture resolution before its evidence is credited.
