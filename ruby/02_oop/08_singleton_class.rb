# How to run:
# ruby ruby/02_oop/08_singleton_class.rb
#
# Covers: class methods, `class << self`, eigenclass/singleton_class.
#
# Expected output (abbreviated):
# Greeting.hello: Hello
# obj singleton hi: hi

# class << self opens the eigenclass to define class methods
class Greeting
  class << self
    def hello
      'Hello'
    end
  end
end

puts "Greeting.hello: #{Greeting.hello}"

# Open the eigenclass of a specific object to add per-object behavior
o = Object.new
class << o
  def hi
    'hi'
  end
end
puts "obj singleton hi: #{o.hi}"


