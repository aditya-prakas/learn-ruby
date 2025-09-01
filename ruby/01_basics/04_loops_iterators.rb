# How to run:
# ruby ruby/01_basics/04_loops_iterators.rb
#
# Covers: while/until, loop, each/times/upto/downto/step, break/next, ranges.
#
# Expected output (abbreviated):
# while: 3 2 1
# until: 1 2 3
# loop: 0 1 2
# times: 0 1 2
# upto: 1 2 3
# step: 0 2 4
# each on array: 1 2 3
# range: A B C

# while loop: execute as long as condition is true
n = 3
print 'while: '
while n > 0
  print n, ' '
  n -= 1
end
puts

# until loop: execute until condition becomes true (inverse of while)
m = 0
print 'until: '
until m == 3
  m += 1
  print m, ' '
end
puts

print 'loop: '
i = 0
# loop do ... end creates an infinite loop; use break to exit
loop do
  print i, ' '
  i += 1
  break if i == 3
end
puts

print 'times: '
# Integer#times yields 0...n-1
3.times { |k| print k, ' ' }
puts

print 'upto: '
# Numeric#upto iterates inclusive
1.upto(3) { |k| print k, ' ' }
puts

print 'step: '
# Numeric#step iterates by increments
0.step(5, 2) { |k| print k, ' ' }
puts

print 'each on array: '
# Array#each yields each element
[1, 2, 3].each { |x| print x, ' ' }
puts

print 'range: '
# Iterate over a Range of characters (inclusive)
('A'..'C').each { |ch| print ch, ' ' }
puts


