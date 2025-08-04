import requests
from bs4 import BeautifulSoup

def get_stock_name_from_code(code: str) -> str | None:
    url = f"https://finance.yahoo.co.jp/lookup?s={code}"
    headers = {"User-Agent": "Mozilla/5.0"}
    res = requests.get(url, headers=headers)
    if res.status_code != 200:
        return None
    soup = BeautifulSoup(res.text, "html.parser")
    table = soup.find("table", {"class": "yjMS"})
    if not table:
        return None
    first_row = table.find("tr", {"class": "yjMSrow"})
    if not first_row:
        return None
    cols = first_row.find_all("td")
    if len(cols) < 2:
        return None
    return cols[1].get_text(strip=True)
