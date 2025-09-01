# How to run:
# ruby ruby/03_errors_io/02_file_io.rb
#
# Covers: reading/writing files safely, iteration, File and IO.
# Creates a temp file in the current directory.
#
# Expected output (abbreviated):
# wrote 3 lines
# read lines: 3

# Compose a file path in the current working directory and write lines safely
path = File.join(Dir.pwd, 'tmp_demo.txt')
File.open(path, 'w') do |f|
  f.puts 'line1'
  f.puts 'line2'
  f.puts 'line3'
end
puts 'wrote 3 lines'

# Read the file line by line, stripping newlines
lines = []
File.foreach(path) { |line| lines << line.strip }
puts "read lines: #{lines.size}"

# Cleanup: delete the file if it still exists
File.delete(path) if File.exist?(path)


