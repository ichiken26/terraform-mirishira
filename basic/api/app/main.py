import os
import secrets

from fastapi import Depends, FastAPI, Header, HTTPException


def verify_api_key(x_api_key: str | None = Header(default=None)):
    """Workers から送られてくる合言葉（X-Api-Key ヘッダー）を確かめる"""
    expected = os.environ.get("API_SHARED_SECRET")
    if expected is None:
        # 環境変数が無いとき（手元での開発）は合言葉なしで動かす
        return
    if x_api_key is None or not secrets.compare_digest(x_api_key, expected):
        raise HTTPException(status_code=403, detail="合言葉が違います")


app = FastAPI(title="Calculator API", dependencies=[Depends(verify_api_key)])


@app.get("/")
def health():
    return {"status": "ok"}


@app.get("/add")
def add(a: float, b: float):
    return {"result": a + b}


@app.get("/sub")
def sub(a: float, b: float):
    return {"result": a - b}


@app.get("/mul")
def mul(a: float, b: float):
    return {"result": a * b}


@app.get("/div")
def div(a: float, b: float):
    if b == 0:
        raise HTTPException(status_code=400, detail="0で割ることはできません")
    return {"result": a / b}
