import yfinance as yf
from datetime import datetime, timedelta

ticker = "ANT"  # Change to your desired ticker

end_date = datetime.today()
start_date = end_date - timedelta(days=7)

df = yf.download(
    ticker,
    start=start_date.strftime("%Y-%m-%d"),
    end=end_date.strftime("%Y-%m-%d"),
    progress=False
)

print(df[["Close"]])