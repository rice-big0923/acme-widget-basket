require "bigdecimal"

class Basket
  def initialize(catalog, delivery_rules, offers = [])
    @catalog = catalog
    @delivery_rules = delivery_rules
    @offers = offers
    @items = Hash.new(0)
  end

  def add(code)
    @catalog[code]
    @items[code] += 1
    self
  end

  def total
    subtotal = @items.sum { |code, qty| @catalog[code].price * qty }
    discount = @offers.sum { |offer| offer.discount(@items, @catalog) }
    subtotal -= discount
    delivery = @delivery_rules.cost_for(subtotal)
    (subtotal + delivery).round(2)
  end
end
