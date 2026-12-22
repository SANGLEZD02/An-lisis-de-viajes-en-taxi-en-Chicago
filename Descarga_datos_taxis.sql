import pandas as pd
import requests
from bs4 import BeautifulSoup

url = "https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html"
response = requests.get(url)
response.raise_for_status()

soup = BeautifulSoup(response.text, "lxml")
table = soup.find("table", attrs={"id": "weather_records"})

headers = [th.get_text(strip=True) for th in table.find_all("th")]

rows = []
for tr in table.find_all("tr"):
    cells = [td.get_text(strip=True) for td in tr.find_all("td")]
    if cells:
        rows.append(cells)

weather_records = pd.DataFrame(rows, columns=headers)

print(weather_records)
