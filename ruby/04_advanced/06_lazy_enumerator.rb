# How to run:
# ruby ruby/04_advanced/06_lazy_enumerator.rb
#
# Covers: lazy enumerators for infinite sequences.
#
# Expected output (abbreviated):
# first 5 squares: [1, 4, 9, 16, 25]

# Create an infinite lazy sequence and transform it without realizing all values
inf = (1..).lazy
squares = inf.map { |x| x * x }
puts "first 5 squares: #{squares.first(5).inspect}"


