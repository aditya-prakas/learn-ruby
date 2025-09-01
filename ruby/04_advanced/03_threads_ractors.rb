# How to run:
# ruby ruby/04_advanced/03_threads_ractors.rb
#
# Covers: Threads with Queue; Ractor intro (Ruby 3+). Ractor lines are skipped on older Rubies.
#
# Expected output (abbreviated):
# threads sum: 55
# ractor sum: 55

require 'thread'

# Use a thread and a thread-safe Queue to sum values concurrently
q = Queue.new
1.upto(10) { |i| q << i }
q << nil
sum = 0
t = Thread.new do
  loop do
    v = q.pop
    break if v.nil?
    sum += v
  end
end
t.join
puts "threads sum: #{sum}"

# Ractor (Ruby 3+) provides true parallelism with isolated actors
if defined?(Ractor)
  r = Ractor.new do
    total = 0
    while (v = Ractor.receive)
      break if v.nil?
      total += v
    end
    total
  end
  1.upto(10) { |i| r.send(i) }
  r.send(nil)
  puts "ractor sum: #{r.take}"
end


