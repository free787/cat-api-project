from fastapi import FastAPI
from src.external_api import router as external_router

app = FastAPI()

# Підключаємо наш роутер
app.include_router(external_router.router)

@app.get("/")
def root():
    return {"message": "Welcome to Cat API Service! Go to /docs to see usage."}