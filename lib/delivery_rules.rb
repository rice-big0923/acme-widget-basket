require "bigdecimal"

class DeliveryRules
  Rule = Struct.new(:limit, :cost)

  def initialize(rules)
    @rules = rules.sort_by(&:limit)
  end

  def cost_for(subtotal)
    rule = @rules.find { |r| subtotal < r.limit }
    BigDecimal(rule.cost.to_s)
  end
end
