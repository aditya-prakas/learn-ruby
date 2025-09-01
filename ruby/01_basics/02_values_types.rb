# How to run:
# ruby ruby/01_basics/02_values_types.rb
#
# This file covers Ruby core value types: Integer, Float, String, Symbol, Array, Hash, Range, true/false/nil.
#
# Expected output (abbreviated):
# 7 3.14 Hello Symbol(:token)
# [1, 2, 3]
# {:lang=>"ruby", :version=>3.1}
# 1..3 includes 2? true
# truthy values: true
# nil is falsy? true

# Core scalar types: Integer, Float, String, Symbol
int_val = 7
float_val = 3.14
string_val = "Hello"
symbol_val = :token
# puts can take multiple arguments and prints each on its own line
puts int_val, float_val, string_val, "Symbol(#{symbol_val.inspect})"

# Array literal; inspect renders a developer-friendly representation
array_val = [1, 2, 3]
puts array_val.inspect

# Hash literal with symbol keys (Ruby's keyword-style syntax)
hash_val = { lang: "ruby", version: 3.1 }
puts hash_val.inspect

# Inclusive Range from 1 to 3; ranges are iterable and queryable
range_val = (1..3)
puts "#{range_val} includes 2? #{range_val.include?(2)}"

# Truthiness: only false and nil are falsy; everything else is truthy in conditionals
puts "truthy values: #{!!'non-empty'}"
puts "nil is falsy? #{!nil}"


