from fastapi import APIRouter, HTTPException
from fastapi.responses import FileResponse
from services.downloader.core import download_stock_csv

router = APIRouter(prefix="/downloader", tags=["downloader"])

@router.post("/stock")
async def download_stock(data: dict):
    ticker = data.get("ticker")
    if not ticker:
        raise HTTPException(status_code=400, detail="ticker is required")

    try:
        filepath = download_stock_csv(ticker)
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Failed to download CSV: {e}")

    return FileResponse(filepath, filename=f"{ticker}_stock.csv", media_type="text/csv")
