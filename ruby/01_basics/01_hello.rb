# How to run:
# ruby ruby/01_basics/01_hello.rb
#
# Expected output:
# Hello, Ruby!
# 2 + 3 = 5
# Name: Ada, Age: 42

# Print a string to standard output using the built-in Kernel#puts
puts "Hello, Ruby!"

# Integer arithmetic; local variable assignment stores the result
sum = 2 + 3
# String interpolation with \\#{...} evaluates Ruby expressions into the string
puts "2 + 3 = #{sum}"

# Local variable and a constant (constants are conventionally ALL_CAPS)
name = "Ada"
# Constants can be reassigned but Ruby will warn; treat them as immutable values
AGE = 42
# Interpolate both a variable and a constant into a string
puts "Name: #{name}, Age: #{AGE}"


