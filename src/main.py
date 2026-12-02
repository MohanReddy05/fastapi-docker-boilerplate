from fastapi import FastAPI

app = FastAPI(title="Simple FastAPI Application")


@app.get("/")
def home():
    return "Welcome to the FastAPI backend"