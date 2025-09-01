# How to run:
# ruby ruby/01_basics/05_methods.rb
#
# Covers: method definitions, default args, keyword args, splat/double-splat, return values.
#
# Expected output (abbreviated):
# add: 7
# greet: Hello, Ada!
# area: 12
# sum_all: 15
# build_url: /users?active=true&page=2

# Method with a positional default argument; last expression is implicitly returned
def add(a, b = 0)
  a + b # implicit return
end

# Method with keyword arguments and a default
def greet(name:, title: 'Hello')
  "#{title}, #{name}!"
end

# Mixing positional and keyword args; early return as a guard clause
def area(width, height: 1)
  return 0 if width <= 0 || height <= 0
  width * height
end

# Splat collects variable-length positional args into an array
def sum_all(*nums)
  nums.reduce(0, :+)
end

# Double-splat collects keyword args into a hash
def build_url(path, **params)
  query = params.map { |k, v| "#{k}=#{v}" }.join('&')
  query.empty? ? path : "#{path}?#{query}"
end

# Demonstrate calling methods and interpolating results
puts "add: #{add(3, 4)}"
puts "greet: #{greet(name: 'Ada')}"
puts "area: #{area(3, height: 4)}"
puts "sum_all: #{sum_all(1, 2, 3, 4, 5)}"
puts "build_url: #{build_url('/users', active: true, page: 2)}"


