# How to run:
# ruby ruby/01_basics/07_arrays_hashes.rb
#
# Covers: array ops (push/pop/map/select/reduce), hash ops (fetch/merge/default).
#
# Expected output (abbreviated):
# arr: [1, 2, 3, 4]
# squares: [1, 4, 9, 16]
# evens: [2, 4]
# sum: 10
# fetch lang: ruby
# merged: {:a=>1, :b=>2, :c=>3}
# default: 0

# Build and mutate an Array; << appends an element
arr = [1, 2, 3]
arr << 4
puts "arr: #{arr.inspect}"

# Map transforms each element and returns a new array
squares = arr.map { |x| x * x }
puts "squares: #{squares.inspect}"

# Select filters elements by predicate; &:even? is shorthand for { |x| x.even? }
evens = arr.select(&:even?)
puts "evens: #{evens.inspect}"

# Reduce folds the array to a single value, starting at 0 and applying :+
sum = arr.reduce(0, :+)
puts "sum: #{sum}"

# Hash literal and #fetch to get a value (raises if missing)
config = { lang: 'ruby', version: 3.1 }
puts "fetch lang: #{config.fetch(:lang)}"

# Merge creates a new hash with combined keys
merged = { a: 1, b: 2 }.merge(c: 3)
puts "merged: #{merged.inspect}"

# Hash with a default value of 0; missing keys return 0 instead of nil
counts = Hash.new(0)
counts[:missing] += 1
puts "default: #{counts[:anything]}"


