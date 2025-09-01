# How to run:
# ruby ruby/02_oop/07_operator_overloading.rb
#
# Covers: operator overloading (`+`), `<=>`, Comparable.
#
# Expected output (abbreviated):
# v3: (4, 6)
# compare: true

class Vec2
  # Comparable uses <=> to derive <, <=, >, >=, between?, etc.
  include Comparable

  attr_reader :x, :y

  def initialize(x, y)
    @x, @y = x, y
  end

  # Overload + to add two vectors component-wise
  def +(other)
    Vec2.new(@x + other.x, @y + other.y)
  end

  # Spaceship operator defines ordering (by magnitude here)
  def <=>(other)
    magnitude <=> other.magnitude
  end

  def to_s
    "(#{@x}, #{@y})"
  end

  def magnitude
    Math.sqrt(@x * @x + @y * @y)
  end
end

# Demonstrate operator overloading and comparison via Comparable
v1 = Vec2.new(1, 2)
v2 = Vec2.new(3, 4)
v3 = v1 + v2
puts "v3: #{v3}"
puts "compare: #{v1 < v2}"


