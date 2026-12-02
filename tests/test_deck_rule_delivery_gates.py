# Tier: regression — deck-rule content gate for .opencode#2797 (R-6 structural
# enforcement: the delivered-record naming gate and reopen-authority text must
# remain present in each named deck surface).
"""Delivered-record gate texts pinned across the deck surfaces (.opencode#2797)."""

from pathlib import Path

DECK = Path(__file__).resolve().parent.parent

def _card(rel: str) -> str:
    return " ".join((DECK / rel).read_text(encoding="utf-8").split())


def test_issues_conversion_requires_naming_of_delivered_record():
    # R-1 / SC-2: the §5 work-entry-conversion search-before-filing mandate
    # routes a requirement into an existing delivered/closed record only when
    # the developer's statement names that record; otherwise creation flow.
    text = _card("skills/issues/SKILL.md")
    assert ".opencode#2797" in text
    for phrase in (
        "delivered or closed record",
        "only when the developer's statement names that record",
        "defaults to the creation flow",
    ):
        assert phrase in text, f"missing conversion-gate text: {phrase!r}"


def test_issues_reopen_authority_requires_explicit_ticket_naming():
    # R-2 / SC-2: reopening a delivered-closed ticket (and classifying work on
    # it as pending) requires the developer's explicit naming of that ticket;
    # the §6 true-state judgment never treats an unapproved agent-authored
    # revision as pending work on a delivered ticket.
    text = _card("skills/issues/SKILL.md")
    for phrase in (
        "Reopening a delivered-closed ticket",
        "requires the developer's explicit naming of that ticket",
        "never treats an unapproved agent-authored revision as pending work on a delivered ticket",
    ):
        assert phrase in text, f"missing reopen-authority text: {phrase!r}"


def test_spec_revision_discipline_delivered_record_gate():
    # R-3 / SC-3: revision of a delivered spec's artifact — and of the
    # delivered ticket's remote body — proceeds only under the developer's
    # explicit naming of that record.
    text = _card("skills/spec/SKILL.md")
    assert ".opencode#2797" in text
    for phrase in (
        "Revision of a delivered spec's artifact",
        "and of the delivered ticket's remote body",
        "proceeds only under the developer's explicit naming of that record",
    ):
        assert phrase in text, f"missing delivered-record gate text: {phrase!r}"


def test_work_stage_routing_delivered_record_default():
    # R-4 / SC-4: a new-work request whose matched existing record is
    # delivered/closed routes to a new record unless the developer named the
    # delivered record as the target.
    text = _card("skills/work/SKILL.md")
    assert ".opencode#2797" in text
    for phrase in (
        "whose matched existing record is delivered or closed",
        "routes to a new record",
        "unless the developer named the delivered record as the target",
    ):
        assert phrase in text, f"missing delivered-record routing text: {phrase!r}"


def test_verify_receipts_fidelity_clause():
    # R-5 / SC-5: a verification summary must match the instrument output it
    # cites; executed output showing removals is never summarized as
    # appends-only.
    text = _card("skills/verify/SKILL.md")
    assert ".opencode#2797" in text
    for phrase in (
        "must match the instrument output it cites",
        "removals (or any non-claimed change)",
        "is never summarized as appends-only or otherwise mischaracterized",
    ):
        assert phrase in text, f"missing receipts-fidelity text: {phrase!r}"
