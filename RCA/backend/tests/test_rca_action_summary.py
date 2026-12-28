from app.services.multi_agent_rca import RCAService


def test_action_items_summarize_closure_notes() -> None:
    notes = [
        "Restarted CA WLA agent service on ULFSW#05 and validated batch execution returned to normal.",
        "Updated scheduler parameter timeout to 900s and re-triggered failed job chain successfully.",
    ]

    actions = RCAService._summarize_action_items_from_closure_notes(notes)

    assert len(actions) == 2
    assert actions[0] == notes[0]
    assert actions[1] == notes[1]


def test_extract_closure_notes_uses_resolution_worknotes_comments() -> None:
    chunks = [
        {
            "text": "Resolution: Restarted listener process\nWork Notes: Applied config rollback\nComments: Monitoring stable",
        },
        {
            "text": "Resolution: N/A\nWork Notes: none\nComments: Re-triggered job stream",
        },
    ]

    extracted = RCAService._extract_closure_notes(chunks, limit=10)

    assert "Restarted listener process" in extracted
    assert "Applied config rollback" not in extracted
    assert "Monitoring stable" not in extracted
    assert "Re-triggered job stream" not in extracted
    assert "N/A" not in extracted
    assert "none" not in extracted


def test_extract_closure_notes_reads_metadata_fields() -> None:
    chunks = [
        {
            "text": "Symptoms: db space alert",
            "metadata": {
                "resolution": "Cleared archive logs and restarted db listener",
                "work_notes": "Validated free space threshold now under 75%",
                "comments": "Monitoring confirmed stable for 2 hours",
            },
        }
    ]

    extracted = RCAService._extract_closure_notes(chunks, limit=10)

    assert "Cleared archive logs and restarted db listener" in extracted
    assert "Validated free space threshold now under 75%" not in extracted
    assert "Monitoring confirmed stable for 2 hours" not in extracted


def test_action_items_from_metadata_notes_are_not_generic() -> None:
    chunks = [
        {
            "text": "Symptoms: db space alert",
            "metadata": {
                "resolution": "Cleared archive logs and restarted db listener",
                "work_notes": "Validated free space threshold now under 75%",
            },
        }
    ]
    notes = RCAService._extract_closure_notes(chunks, limit=10)
    actions = RCAService._summarize_action_items_from_closure_notes(notes)

    assert actions
    assert actions[0] == "Cleared archive logs and restarted db listener"


def test_extract_reference_close_notes_keeps_verbatim_resolution() -> None:
    chunks = [
        {
            "incident_id": "INC1",
            "metadata": {
                "resolution": "Close note line 1\nClose note line 2",
            },
        },
        {
            "incident_id": "INC2",
            "metadata": {
                "resolution": "Second incident close note",
            },
        },
    ]

    notes = RCAService._extract_reference_close_notes(chunks, limit=3)

    assert notes == [
        "Close note line 1\nClose note line 2",
        "Second incident close note",
    ]


def test_extract_similar_incident_numbers_keeps_order_and_uniques() -> None:
    chunks = [
        {"incident_id": "INC100"},
        {"incident_id": "INC100"},
        {"incident_id": "INC200"},
        {"incident_id": "INC300"},
    ]

    ids = RCAService._extract_similar_incident_numbers(chunks, limit=3)

    assert ids == ["INC100", "INC200", "INC300"]
