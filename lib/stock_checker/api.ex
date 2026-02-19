defmodule StockChecker.API do
  @moduledoc "Fetch stock data safely from Alpha Vantage API"

  @api_key "QWIOZ2SLCNYDKWXL"
  @base_url "https://www.alphavantage.co/query"
  @rate_limit 12_000 # 12 seconds per request

  # Ensure ETS table exists
  defp ensure_cache_table do
    unless :ets.whereis(:stock_cache) != :undefined do
      :ets.new(:stock_cache, [:named_table, :set, :public])
    end
  end

  # Fetch single stock price (with cache)
  def get_stock_price(symbol) do
    ensure_cache_table()

    case :ets.lookup(:stock_cache, symbol) do
      [{^symbol, price}] ->
        {:ok, price}

      [] ->
        url = "#{@base_url}?function=GLOBAL_QUOTE&symbol=#{symbol}&apikey=#{@api_key}"

        case HTTPoison.get(url) do
          {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
            case Jason.decode(body) do
              {:ok, %{"Global Quote" => quote}} when quote != %{} ->
                price = quote["05. price"]
                if price do
                  IO.puts("#{symbol} price: #{price}")
                  :ets.insert(:stock_cache, {symbol, price})
                  {:ok, price}
                else
                  {:error, "Price not found"}
                end

              {:ok, _} ->
                {:error, "No quote available. Maybe rate-limited?"}

              {:error, err} ->
                {:error, "JSON decode error: #{inspect(err)}"}
            end

          {:ok, %HTTPoison.Response{status_code: code}} ->
            {:error, "HTTP error code: #{code}"}

          {:error, err} ->
            {:error, "HTTP request failed: #{inspect(err)}"}
        end
    end
  end

  # Fetch multiple stocks safely
  def get_stock_prices(symbols) when is_list(symbols) do
    symbols
    |> Enum.map(fn symbol ->
      Process.sleep(@rate_limit) # avoid hitting free tier limit
      case get_stock_price(symbol) do
        {:ok, price} -> {symbol, price}
        {:error, reason} -> {symbol, "Error: #{reason}"}
      end
    end)
    |> Enum.into(%{})
  end
end
