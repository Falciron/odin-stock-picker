def stock_picker(price_array)
  best_buy_price = nil
  best_sell_price = nil
  best_dates_array = nil
  best_amount_gained = nil

  # We can buy on any day except the last.
  price_array[0...-1].each_with_index do |buy_price, buy_date|
    max_eligible_sell_price = nil
    max_eligible_sell_date = nil

    # We can sell any day after we buy.
    price_array[buy_date + 1..].each_with_index do |sell_price, sell_date|
      if max_eligible_sell_price.nil? || sell_price > max_eligible_sell_price
        max_eligible_sell_price = sell_price
        date_range_offset = buy_date + 1
        max_eligible_sell_date = date_range_offset + sell_date
      end
    end

    max_gain_for_buy_price = max_eligible_sell_price - buy_price

    if best_amount_gained.nil? || max_gain_for_buy_price > best_amount_gained
      best_buy_price = buy_price
      best_sell_price = max_eligible_sell_price
      best_amount_gained = best_sell_price - best_buy_price
      best_dates_array = [buy_date, max_eligible_sell_date]
    end
  end

  best_dates_array
end

p stock_picker([17,3,6,9,15,8,6,1,10])
# [1, 4]