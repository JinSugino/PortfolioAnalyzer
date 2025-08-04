from fastapi import APIRouter, UploadFile, File, HTTPException
import pandas as pd
import io
from services.analyzer.core import calculate_portfolio_metrics

router = APIRouter(prefix="/analyzer", tags=["analyzer"])

@router.post("/analyze_csv")
async def analyze_csv(file: UploadFile = File(...)):
    try:
        contents = await file.read()
        df = pd.read_csv(io.StringIO(contents.decode("utf-8")))
    except Exception as e:
        raise HTTPException(status_code=400, detail=f"Failed to read CSV: {e}")

    result = calculate_portfolio_metrics(df)
    return {"status": "ok", "result": result}
