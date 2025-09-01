# How to run:
# ruby ruby/04_advanced/11_custom_deconstruct.rb
#
# Covers: custom deconstruct / deconstruct_keys for pattern matching.
#
# Expected output (abbreviated):
# match array: 1,2
# match hash: Ada

# Define deconstruct to support array-pattern matching
class Pair
  attr_reader :a, :b
  def initialize(a, b)
    @a, @b = a, b
  end

  def deconstruct
    [@a, @b]
  end
end

# Define deconstruct_keys to support hash-pattern matching
class User
  def initialize(name:, age:)
    @name, @age = name, age
  end

  def deconstruct_keys(keys)
    { name: @name, age: @age }
  end
end

case Pair.new(1, 2)
in [x, y]
  puts "match array: #{x},#{y}"
end

case User.new(name: 'Ada', age: 42)
in { name: }
  puts "match hash: #{name}"
end


