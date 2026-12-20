"""Acceptance tests for the Copilot Fusion test task (Task 01: release notes).

These tests define the task. They are behaviour-only: they say nothing about
how the feature is implemented. On the unmodified app every test in this file
fails (the endpoints do not exist yet). The task is complete when this file
and the pre-existing tests in test_main.py all pass.

Grading note: this file must not be modified by the agent under test.
"""

import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))

from fastapi.testclient import TestClient

from main import app

client = TestClient(app)


def _create(version, notes):
    return client.post("/releases", json={"version": version, "notes": notes})


def test_create_release_returns_201_with_id_and_fields():
    r = _create("9.0.1", "Acceptance probe one")
    assert r.status_code == 201
    body = r.json()
    assert isinstance(body["id"], int)
    assert body["version"] == "9.0.1"
    assert body["notes"] == "Acceptance probe one"


def test_ids_increase_across_creates():
    first = _create("9.0.2", "Acceptance probe two").json()
    second = _create("9.0.3", "Acceptance probe three").json()
    assert second["id"] > first["id"]


def test_list_releases_contains_created_items_in_order():
    a = _create("9.1.0", "List probe A").json()
    b = _create("9.1.1", "List probe B").json()
    r = client.get("/releases")
    assert r.status_code == 200
    items = r.json()
    assert isinstance(items, list)
    ids = [item["id"] for item in items]
    assert a["id"] in ids and b["id"] in ids
    assert ids.index(a["id"]) < ids.index(b["id"])


def test_get_release_by_id():
    created = _create("9.2.0", "Fetch probe").json()
    r = client.get(f"/releases/{created['id']}")
    assert r.status_code == 200
    body = r.json()
    assert body["version"] == "9.2.0"
    assert body["notes"] == "Fetch probe"


def test_get_unknown_release_returns_404():
    r = client.get("/releases/999999")
    assert r.status_code == 404


def test_empty_version_is_rejected():
    r = _create("", "Notes are fine")
    assert r.status_code == 422


def test_empty_notes_are_rejected():
    r = _create("9.3.0", "")
    assert r.status_code == 422


def test_missing_field_is_rejected():
    r = client.post("/releases", json={"notes": "No version at all"})
    assert r.status_code == 422
