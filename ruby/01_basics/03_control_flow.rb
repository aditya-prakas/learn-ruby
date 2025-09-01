# How to run:
# ruby ruby/01_basics/03_control_flow.rb
#
# Covers: if/elsif/else, modifier if/unless, case/when, ternary.
#
# Expected output (abbreviated):
# positive
# small
# odd
# 10

# Sample value to drive the branching examples below
n = 5

# Standard if/elsif/else conditional branching
if n > 0
  puts 'positive'
elsif n < 0
  puts 'negative'
else
  puts 'zero'
end

# Modifier forms: single-line conditional execution
puts 'small' if n < 10
puts 'not small' unless n < 10

# case/when can match exact values, ranges, or lists
case n
when 0 then puts 'zero'
when 1..3 then puts 'one to three'
when 4, 5 then puts 'odd' # matches 4 or 5 specifically
else puts 'other'
end

# Ternary expression: condition ? value_if_true : value_if_false
result = (n > 3) ? 10 : -10
puts result


