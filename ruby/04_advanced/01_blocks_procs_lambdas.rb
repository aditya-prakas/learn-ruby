# How to run:
# ruby ruby/04_advanced/01_blocks_procs_lambdas.rb
#
# Covers: blocks, yield, Proc vs lambda, capturing blocks.
#
# Expected output (abbreviated):
# yield: 6
# proc arity: ok
# lambda arity: wrong number of arguments

# Method that expects a block; yield invokes the provided block
def with_block
  result = yield 3
  puts "yield: #{result}"
end

# Pass a block that doubles the input
with_block { |x| x * 2 }

# Procs are lenient with arity (missing params become nil)
p1 = Proc.new { |a, b| "proc: #{a}, #{b}" }
puts 'proc arity: ok'
p1.call(1)

# Lambdas are strict with arity and behave like methods for return/arguments
l1 = ->(a, b) { "lambda: #{a}, #{b}" }
begin
  l1.call(1)
rescue ArgumentError
  puts 'lambda arity: wrong number of arguments'
end

# Capture a block as a Proc with & and call it explicitly
def capture(&blk)
  blk.call('hi')
end
capture { |m| m.upcase }


