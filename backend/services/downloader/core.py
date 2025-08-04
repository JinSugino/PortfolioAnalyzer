import os
from datetime import datetime
import yfinance as yf

DATA_DIR = os.path.join(os.path.dirname(__file__), "..", "..", "data")

def download_stock_csv(ticker: str, start_date: str = "2022-01-01", end_date: str = None) -> str:
    if end_date is None:
        end_date = datetime.today().strftime("%Y-%m-%d")

    df = yf.download(ticker, start=start_date, end=end_date)

    os.makedirs(DATA_DIR, exist_ok=True)
    filename = f"{ticker.replace('^','')}.csv"
    path = os.path.join(DATA_DIR, filename)

    df.to_csv(path)
    return path
