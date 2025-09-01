# How to run:
# ruby ruby/03_errors_io/06_csv_encoding.rb
#
# Covers: CSV read/write; encoding basics.
#
# Expected output (abbreviated):
# csv rows: 2
# encoding: UTF-8

# CSV standard library for reading/writing comma-separated values
require 'csv'

# Write a CSV with headers and a Unicode value
path = File.join(Dir.pwd, 'demo.csv')
CSV.open(path, 'w', write_headers: true, headers: %w[id name]) do |csv|
  csv << [1, 'Ada']
  csv << [2, 'Γιώργος']
end

# Read back with headers; demonstrate string encoding
rows = CSV.read(path, headers: true)
puts "csv rows: #{rows.size}"
puts "encoding: #{rows[1]['name'].encoding}"

# Cleanup the generated file
File.delete(path) if File.exist?(path)


