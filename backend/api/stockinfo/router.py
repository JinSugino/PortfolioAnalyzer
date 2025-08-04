from fastapi import APIRouter, HTTPException
from services.stockinfo.core import get_stock_name_from_code

router = APIRouter(prefix="/stockinfo", tags=["stockinfo"])

@router.get("/stock_name/{code}")
async def stock_name(code: str):
    name = get_stock_name_from_code(code)
    if not name:
        raise HTTPException(status_code=404, detail="Stock name not found")
    return {"code": code, "name": name}
