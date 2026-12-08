from fastapi import FastAPI, HTTPException

app = FastAPI(title="Calculator API")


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
