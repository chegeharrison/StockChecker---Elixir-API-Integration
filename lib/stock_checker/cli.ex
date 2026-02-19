defmodule StockChecker.CLI do
  def start do
    IO.puts("Enter stock symbols separated by commas (e.g. AAPL,MSFT,GOOGL):")
    symbols = IO.gets("> ")
               |> String.trim()
               |> String.split(",")
               |> Enum.map(&String.trim/1)

    prices = StockChecker.API.get_stock_prices(symbols)
    IO.inspect(prices)
  end
end
