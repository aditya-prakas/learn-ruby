# How to run:
# ruby ruby/04_advanced/04_pattern_matching.rb
#
# Covers: case/in pattern matching (arrays, hashes), guards, pin operator ^, deconstruction.
#
# Expected output (abbreviated):
# arr: got x=1, y=2
# hash: user Ada, age 42
# guard: big number 100
# pin: matched pinned 5

# Array pattern: bind first two elements and ignore the rest with splat
arr = [1, 2, 3]
case arr
in [x, y, *_]
  puts "arr: got x=#{x}, y=#{y}"
end

# Hash pattern: extract specific keys and capture the rest with **rest
hash = { user: 'Ada', age: 42, admin: true }
case hash
in { user:, age:, **rest }
  puts "hash: user #{user}, age #{age}"
end

# Type pattern with as-pattern (=>) and a guard condition
val = 100
case val
in Integer => n if n > 50
  puts "guard: big number #{n}"
end

# Pin operator ^ matches an already-bound variable value
expected = 5
case [5, 6]
in [^expected, _]
  puts 'pin: matched pinned 5'
else
  puts 'pin: no match'
end


