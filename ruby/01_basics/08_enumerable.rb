# How to run:
# ruby ruby/01_basics/08_enumerable.rb
#
# Covers: Enumerable methods; custom collection implementing `each`.
#
# Expected output (abbreviated):
# map: [2, 4, 6]
# select: [2]
# group_by: {"odd"=>[1, 3], "even"=>[2]}
# MyRange to_a: [5, 6, 7]

# Enumerable provides functional-style collection helpers: map/select/group_by
puts "map: #{[1, 2, 3].map { |x| x * 2 }.inspect}"
puts "select: #{[1, 2, 3].select(&:even?).inspect}"
grouped = [1, 2, 3].group_by { |x| x.even? ? 'even' : 'odd' }
puts "group_by: #{grouped.inspect}"

class MyRange
  # Including Enumerable adds many methods as long as we define #each
  include Enumerable

  def initialize(start_inc, end_inc)
    @start_inc = start_inc
    @end_inc = end_inc
  end

  # Required by Enumerable: yield each item to the given block
  def each
    value = @start_inc
    while value <= @end_inc
      yield value
      value += 1
    end
  end
end

# Enumerable#to_a is provided thanks to the included mixin
puts "MyRange to_a: #{MyRange.new(5, 7).to_a.inspect}"


