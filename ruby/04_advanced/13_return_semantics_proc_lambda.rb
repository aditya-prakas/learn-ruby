# How to run:
# ruby ruby/04_advanced/13_return_semantics_proc_lambda.rb
#
# Covers: `return` semantics in Proc vs lambda.
#
# Expected output (abbreviated):
# proc returned from method: from proc
# lambda returned normally: from lambda

# Returning from within a Proc exits the enclosing method
def proc_return
  p = Proc.new { return 'from proc' }
  p.call
  'unreachable'
end

# Returning from within a lambda returns from the lambda itself
def lambda_return
  l = -> { return 'from lambda' }
  result = l.call
  "lambda returned normally: #{result}"
end

puts "proc returned from method: #{proc_return}"
puts lambda_return


