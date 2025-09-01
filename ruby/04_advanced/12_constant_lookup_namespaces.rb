# How to run:
# ruby ruby/04_advanced/12_constant_lookup_namespaces.rb
#
# Covers: constant lookup, module nesting, `::`.
#
# Expected output (abbreviated):
# inner: 1
# outer: 2

# Top-level constant
X = 2

module Outer
  X = 1
  module Inner
    def self.inner
      X
    end

    def self.outer
      ::X
    end
  end
end

# Constant lookup uses lexical nesting; :: accesses the top-level
puts "inner: #{Outer::Inner.inner}"
puts "outer: #{Outer::Inner.outer}"


