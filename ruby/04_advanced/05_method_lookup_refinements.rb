# How to run:
# ruby ruby/04_advanced/05_method_lookup_refinements.rb
#
# Covers: method lookup order, `prepend`, refinements.
#
# Expected output (abbreviated):
# greet: before: hi
# refined upcase: HI

# prepend places the module before the class in the method lookup chain
module Before
  def greet
    "before: #{super}"
  end
end

class Base
  def greet
    'hi'
  end
end

class Child < Base
  prepend Before
end

puts "greet: #{Child.new.greet}"

module UpcaseRef
  refine String do
    def shout
      upcase
    end
  end
end

# Refinements are lexically scoped; using activates them for this file/block
using UpcaseRef
puts "refined upcase: #{'hi'.shout}"


