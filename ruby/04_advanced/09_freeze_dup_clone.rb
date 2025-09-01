# How to run:
# ruby ruby/04_advanced/09_freeze_dup_clone.rb
#
# Covers: freeze, dup vs clone.
#
# Expected output (abbreviated):
# frozen? true
# dup frozen? false
# clone frozen? true

# freeze makes an object immutable (raises on mutation)
s = 'abc'.freeze
puts "frozen? #{s.frozen?}"

# dup copies without preserving frozen state and singleton methods
sd = s.dup
puts "dup frozen? #{sd.frozen?}"

# clone preserves frozen state and singleton methods
sc = s.clone
puts "clone frozen? #{sc.frozen?}"


