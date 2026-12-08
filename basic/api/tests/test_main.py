from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health():
    res = client.get("/")
    assert res.status_code == 200
    assert res.json() == {"status": "ok"}


def test_add():
    res = client.get("/add", params={"a": 1, "b": 2})
    assert res.status_code == 200
    assert res.json() == {"result": 3}


def test_sub():
    res = client.get("/sub", params={"a": 5, "b": 3})
    assert res.json() == {"result": 2}


def test_mul():
    res = client.get("/mul", params={"a": 4, "b": 3})
    assert res.json() == {"result": 12}


def test_div():
    res = client.get("/div", params={"a": 10, "b": 4})
    assert res.json() == {"result": 2.5}


def test_div_by_zero():
    res = client.get("/div", params={"a": 1, "b": 0})
    assert res.status_code == 400


def test_invalid_param():
    res = client.get("/add", params={"a": "abc", "b": 1})
    assert res.status_code == 422


def test_api_key_required_when_secret_is_set(monkeypatch):
    monkeypatch.setenv("API_SHARED_SECRET", "himitsu")
    assert client.get("/add", params={"a": 1, "b": 2}).status_code == 403
    res = client.get("/add", params={"a": 1, "b": 2}, headers={"X-Api-Key": "chigau"})
    assert res.status_code == 403


def test_api_key_ok(monkeypatch):
    monkeypatch.setenv("API_SHARED_SECRET", "himitsu")
    res = client.get("/add", params={"a": 1, "b": 2}, headers={"X-Api-Key": "himitsu"})
    assert res.status_code == 200
    assert res.json() == {"result": 3}
