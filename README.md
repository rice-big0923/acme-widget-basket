# Acme Widget Basket

Ruby implementation of the Acme Widget Co basket exercise.

## Prerequisites

- Ruby 3.x
- Bundler (`gem install bundler`)

## Setup

From the project root:

```bash
bundle install
```

## Run tests

```bash
bundle exec rspec
```

All five specs should pass, including the four example baskets from the exercise.

## Usage in Ruby

Load the library and build a basket with the default catalogue, delivery rules, and offers:

```bash
irb -I lib -r acme_widget
```

```ruby
basket = build_basket
basket.add("R01").add("G01")
basket.total  # => 60.85
```

## Command line

Pass product codes as arguments. The CLI prints the basket total:

```bash
ruby bin/basket_cli.rb B01 G01
# Total: $37.85

ruby bin/basket_cli.rb R01 R01
# Total: $54.37

ruby bin/basket_cli.rb R01 G01
# Total: $60.85

ruby bin/basket_cli.rb B01 B01 R01 R01 R01
# Total: $98.27
```

Product codes: `R01` (Red Widget), `G01` (Green Widget), `B01` (Blue Widget).

## How it works

`Basket` takes a product catalog, delivery rules, and a list of offers on init.

- `add(code)` adds a product to the basket
- `total` sums line items, applies offers, then adds delivery

Delivery is based on the subtotal after discounts:

| Subtotal | Delivery |
|----------|----------|
| under $50 | $4.95 |
| under $90 | $2.95 |
| $90+ | free |

The red widget offer gives every second R01 at half price. Half price truncates to 2dp (32.95 / 2 = 16.47).

## Assumptions

- Delivery is calculated after offer discounts
- Prices are USD, stored as BigDecimal
- Unknown product codes raise an error
