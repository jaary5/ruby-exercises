def stock_picker(stock_prices)
  best_days  = []
  best_price = 0

  stock_prices.each_with_index do |buy_price, buy_day|
    stock_prices.each_with_index do |sell_price, sell_day|
      next if sell_day <= buy_day

      profit = sell_price - buy_price
      if profit > best_price
        best_price = profit
        best_days = [buy_day, sell_day]
      end
    end
  end

  best_days
end

stock_price_with_days = [17, 3, 6, 9, 15, 8, 6, 1, 10]
p stock_picker(stock_price_with_days)
