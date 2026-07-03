require "bigdecimal"

class Product
  attr_reader :code, :name, :price

  def initialize(code, name, price)
    @code = code
    @name = name
    @price = BigDecimal(price.to_s)
  end
end

class Catalog
  def initialize(products)
    @products = products.each_with_object({}) { |p, h| h[p.code] = p }
  end

  def [](code)
    @products.fetch(code) { raise ArgumentError, "unknown product: #{code}" }
  end
end
