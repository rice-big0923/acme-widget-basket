require "spec_helper"

RSpec.describe Basket do
  let(:basket) { build_basket }

  it "totals B01, G01 at $37.85" do
    basket.add("B01").add("G01")
    expect(basket.total).to eq(BigDecimal("37.85"))
  end

  it "totals R01, R01 at $54.37" do
    basket.add("R01").add("R01")
    expect(basket.total).to eq(BigDecimal("54.37"))
  end

  it "totals R01, G01 at $60.85" do
    basket.add("R01").add("G01")
    expect(basket.total).to eq(BigDecimal("60.85"))
  end

  it "totals B01, B01, R01, R01, R01 at $98.27" do
    basket.add("B01").add("B01").add("R01").add("R01").add("R01")
    expect(basket.total).to eq(BigDecimal("98.27"))
  end

  it "rejects unknown product codes" do
    expect { basket.add("X99") }.to raise_error(ArgumentError, "unknown product: X99")
  end
end
