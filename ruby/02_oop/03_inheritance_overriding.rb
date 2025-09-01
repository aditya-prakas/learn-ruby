# How to run:
# ruby ruby/02_oop/03_inheritance_overriding.rb
#
# Covers: inheritance, overriding, `super`.
#
# Expected output (abbreviated):
# Animal speaks
# Dog barks

# Base class defines a method that can be specialized by subclasses
class Animal
  def speak
    'Animal speaks'
  end
end

# Subclass overrides and calls super to reuse/modify base behavior
class Dog < Animal
  def speak
    base = super
    base.sub('Animal', 'Dog').sub('speaks', 'barks')
  end
end

# Demonstrate polymorphic behavior
puts Animal.new.speak
puts Dog.new.speak


