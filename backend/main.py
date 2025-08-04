from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from api.downloader.router import router as downloader_router
from api.stockinfo.router import router as stockinfo_router
from api.analyzer.router import router as analyzer_router

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Flutterからのアクセス用（本番は適切制限を）
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(downloader_router)
app.include_router(stockinfo_router)
app.include_router(analyzer_router)
