# How to run:
# ruby ruby/04_advanced/07_open_classes_monkey_patch.rb
#
# Covers: reopening core classes (monkey patch). Use responsibly.
#
# Expected output (abbreviated):
# titlecase: Hello World From Ruby

# Reopen String to add a new method (monkey patch); affects all String instances
class String
  def titlecase
    split.map { |w| w[0].upcase + w[1..] }.join(' ')
  end
end

puts "titlecase: #{'hello world from ruby'.titlecase}"


