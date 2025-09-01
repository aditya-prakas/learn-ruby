# How to run:
# ruby ruby/04_advanced/02_enumerators_fibers.rb
#
# Covers: Enumerator.new, external iteration, Fiber basics.
#
# Expected output (abbreviated):
# enum: [0, 1, 2]
# fiber: ping pong ping

# Create an external iterator with Enumerator.new and push values via yielder
e = Enumerator.new do |y|
  3.times { |i| y << i }
end
puts "enum: #{e.to_a.inspect}"

# Fibers are lightweight coroutines that yield/resume control cooperatively
f = Fiber.new do
  Fiber.yield 'ping'
  Fiber.yield 'pong'
  'ping'
end
puts "fiber: #{[f.resume, f.resume, f.resume].join(' ')}"


