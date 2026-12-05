import os
from datetime import date

import pytest

os.environ["DATABASE_URL"] = "sqlite:///:memory:"

from app import app, db, Reagent  # noqa: E402


@pytest.fixture
def client():
    app.config["TESTING"] = True

    with app.app_context():
        db.drop_all()
        db.create_all()

        yield app.test_client()

        db.session.remove()
        db.drop_all()


def sample_data():
    return {
        "name": "Test reagent",
        "formula": "NaCl",
        "hazard": "4",
        "weight": "500",
        "expiry": "2030-12-31"
    }


def test_homepage(client):
    response = client.get("/")
    assert response.status_code == 200


def test_health(client):
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json["status"] == "healthy"


def test_add_reagent(client):
    response = client.post(
        "/add", data=sample_data()
    )
    assert response.status_code == 302
    assert Reagent.query.count() == 1


def test_api(client):
    client.post("/add", data=sample_data())
    response = client.get("/api/reagents")

    assert response.status_code == 200
    assert len(response.json) == 1
    assert response.json[0]["formula"] == "NaCl"


def test_invalid_weight(client):
    data = sample_data()
    data["weight"] = "-100"

    response = client.post("/add", data=data)

    assert response.status_code == 400
    assert Reagent.query.count() == 0


def test_invalid_hazard(client):
    data = sample_data()
    data["hazard"] = "5"

    response = client.post("/add", data=data)

    assert response.status_code == 400


def test_expired_reagent(client):
    reagent = Reagent(
        name="Expired reagent",
        formula="NaCl",
        hazard="4",
        weight=100,
        expiry=date(2020, 1, 1)
    )

    assert reagent.expired is True


def test_edit_reagent(client):
    client.post("/add", data=sample_data())

    reagent = Reagent.query.first()
    data = sample_data()
    data["weight"] = "750"

    response = client.post(
        f"/edit/{reagent.id}", data=data
    )

    assert response.status_code == 302
    assert Reagent.query.first().weight == 750


def test_delete_reagent(client):
    client.post("/add", data=sample_data())

    reagent = Reagent.query.first()

    response = client.post(
        f"/delete/{reagent.id}"
    )

    assert response.status_code == 302
    assert Reagent.query.count() == 0


def test_search(client):
    client.post("/add", data=sample_data())

    response = client.get("/?search=Test")

    assert response.status_code == 200
    assert b"Test reagent" in response.data
