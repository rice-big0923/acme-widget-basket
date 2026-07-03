#!/usr/bin/env ruby

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "acme_widget"

if ARGV.empty?
  puts "usage: ruby bin/basket_cli.rb R01 G01 ..."
  exit 1
end

basket = build_basket
ARGV.each { |code| basket.add(code.upcase) }
printf "Total: $%.2f\n", basket.total
