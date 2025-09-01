# How to run:
# ruby ruby/04_advanced/08_introspection_reflection.rb
#
# Covers: .class, .methods(false), instance_variables, ancestors, method source_location.
#
# Expected output (abbreviated):
# class: Sample
# methods(false) includes :ping? true
# ivars: [:@x]
# ancestors include Module? true
# src location: .../08_introspection_reflection.rb

# Define a class with an instance variable and a simple method
class Sample
  def initialize
    @x = 10
  end

  def ping; 'pong'; end
end

# Use reflection to inspect class, method table, instance vars, ancestors, and source
obj = Sample.new
puts "class: #{obj.class}"
puts "methods(false) includes :ping? #{obj.methods(false).include?(:ping)}"
puts "ivars: #{obj.instance_variables.inspect}"
puts "ancestors include Module? #{Sample.ancestors.include?(Module)}"
loc = obj.method(:ping).source_location&.first
puts "src location: #{loc}"


