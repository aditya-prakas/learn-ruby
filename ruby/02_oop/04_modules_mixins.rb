# How to run:
# ruby ruby/02_oop/04_modules_mixins.rb
#
# Covers: modules as namespaces, mixins with `include`, class methods with `extend`.
#
# Expected output (abbreviated):
# 3.0
# Helper.log: hi

# Modules can serve as namespaces and mixins to share behavior
module Geometry
  module Area
    def area
      width * height
    end
  end
end

module Helper
  def log(msg)
    "Helper.log: #{msg}"
  end

  # Methods intended to be added as class-level when extended
  module ClassMethods
    def version
      '1.0'
    end
  end
end

class Rect
  # include adds instance methods; extend adds class methods
  include Geometry::Area
  include Helper
  extend Helper::ClassMethods

  attr_reader :width, :height
  def initialize(width, height)
    @width, @height = width, height
  end
end

r = Rect.new(1.5, 2.0)
puts r.area
puts r.log('hi')
# class method added via extend
# puts Rect.version  # uncomment to see version


