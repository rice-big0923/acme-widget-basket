def build_basket
  catalog = Catalog.new([
    Product.new("R01", "Red Widget", "32.95"),
    Product.new("G01", "Green Widget", "24.95"),
    Product.new("B01", "Blue Widget", "7.95")
  ])

  delivery = DeliveryRules.new([
    DeliveryRules::Rule.new(50, "4.95"),
    DeliveryRules::Rule.new(90, "2.95"),
    DeliveryRules::Rule.new(Float::INFINITY, 0)
  ])

  offers = [SecondRedWidgetHalfPrice.new]

  Basket.new(catalog, delivery, offers)
end
