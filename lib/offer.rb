class Offer
  def discount(_items, _catalog)
    raise NotImplementedError
  end
end

class SecondRedWidgetHalfPrice < Offer
  CODE = "R01"

  def discount(items, catalog)
    count = items[CODE] || 0
    return 0 if count < 2

    price = catalog[CODE].price
    half = (price / 2).truncate(2)
    (count / 2) * (price - half)
  end
end
