# How to run:
# ruby ruby/04_advanced/10_keyword_args_ruby3.rb
#
# Covers: Ruby 3 keyword args separation.
#
# Expected output (abbreviated):
# ok: x=1, y=2
# hash to kwargs error captured

# Define a method requiring keyword arguments in Ruby 3
def foo(x:, y:)
  "ok: x=#{x}, y=#{y}"
end

# Pass keyword arguments explicitly
puts foo(x: 1, y: 2)

# Implicit hash-to-kwargs is restricted; splat with ** to pass as keywords
begin
  h = { x: 1, y: 2 }
  # In Ruby 3, implicit hash to kwargs is not allowed for all cases
  puts foo(h) # ArgumentError
rescue ArgumentError
  puts 'hash to kwargs error captured'
end

puts foo(**{ x: 1, y: 2 })


