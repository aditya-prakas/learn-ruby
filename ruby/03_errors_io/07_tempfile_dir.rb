# How to run:
# ruby ruby/03_errors_io/07_tempfile_dir.rb
#
# Covers: Tempfile and Dir.mktmpdir.
#
# Expected output (abbreviated):
# tempfile exists? false
# tmpdir exists? false

# Tempfile manages lifecycle of temp files; Dir.mktmpdir creates temp dirs
require 'tempfile'
require 'tmpdir'

# Create a temp file, write to it, then unlink it with close!
tf = Tempfile.new('demo')
path = tf.path
tf.write('hello')
tf.close!
puts "tempfile exists? #{File.exist?(path)}"

# Create a temp directory, write a file, then remove the directory
dir = Dir.mktmpdir
File.write(File.join(dir, 'x.txt'), 'x')
Dir.rmdir(dir) rescue nil
puts "tmpdir exists? #{Dir.exist?(dir)}"


