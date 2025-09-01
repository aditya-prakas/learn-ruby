# How to run:
# ruby ruby/02_oop/06_metaprogramming_basics.rb
#
# Covers: `send`, `define_method`, `method_missing`, `respond_to_missing?`, `singleton_class`.
#
# Expected output (abbreviated):
# 7
# dynamic getter: 42
# missing: get_color -> blue
# singleton greet: hi

# Simple class using Ruby 3 one-line method definition syntax
class Calculator
  def add(a, b) = a + b
end

# `send` invokes a method by name (symbol or string), bypassing visibility checks
calc = Calculator.new
puts calc.send(:add, 3, 4)

# Dynamically define methods and handle unknown messages
class Dynamic
  # define_method creates instance methods at runtime
  [:answer, :pi].each do |name|
    define_method(name) { name == :answer ? 42 : 3.14 }
  end

  # Intercept missing methods; delegate to super if not handled
  def method_missing(name, *args, **kwargs, &blk)
    if name.to_s.start_with?('get_')
      key = name.to_s.sub('get_', '')
      return { 'color' => 'blue' }[key]
    end
    super
  end

  # Advertise dynamic capabilities to reflection APIs
  def respond_to_missing?(name, include_private = false)
    name.to_s.start_with?('get_') || super
  end
end

# Use dynamic methods and method_missing-based accessors
d = Dynamic.new
puts "dynamic getter: #{d.answer}"
puts "missing: get_color -> #{d.get_color}"

# Define a singleton method on a single object (its eigenclass)
obj = Object.new
def obj.greet
  'hi'
end
puts "singleton greet: #{obj.greet}"


