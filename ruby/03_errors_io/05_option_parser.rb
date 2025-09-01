# How to run:
# ruby ruby/03_errors_io/05_option_parser.rb --name Ada --age 42
#
# Covers: OptionParser for CLI flags.
#
# Expected output (abbreviated):
# opts: {:name=>"Ada", :age=>42}

require 'optparse'

# Parse CLI flags into a Hash using OptionParser
opts = { name: nil, age: nil }
OptionParser.new do |o|
  o.on('--name NAME') { |v| opts[:name] = v }
  o.on('--age N', Integer) { |v| opts[:age] = v }
end.parse!

puts "opts: #{opts.inspect}"


