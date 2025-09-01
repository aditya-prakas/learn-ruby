# How to run:
# ruby ruby/02_oop/01_class_objects.rb
#
# Covers: defining a class, instances, instance variables, `to_s`, equality.
#
# Expected output (abbreviated):
# Point(2, 3)
# same? true

# Define a simple class with instance state and basic protocol methods
class Point
  def initialize(x, y)
    @x = x
    @y = y
  end

  def to_s
    "Point(#{@x}, #{@y})"
  end

  def ==(other)
    other.is_a?(Point) && other.x == @x && other.y == @y
  end

  # explicit readers
  def x; @x; end
  def y; @y; end
end

# Construct two objects with the same coordinates and compare for value-equality
p1 = Point.new(2, 3)
p2 = Point.new(2, 3)
puts p1
puts "same? #{p1 == p2}"


