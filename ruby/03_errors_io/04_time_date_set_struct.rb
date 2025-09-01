# How to run:
# ruby ruby/03_errors_io/04_time_date_set_struct.rb
#
# Covers: Time/Date, Set, Struct/OpenStruct.
#
# Expected output (abbreviated):
# year: 2025
# set has 2? true
# person: Person(Ada, 42)
# ostruct city: Paris

# Load standard libraries for working with dates, sets, and open structs
require 'date'
require 'set'
require 'ostruct'

# Time provides current timestamp and components
now = Time.now
puts "year: #{now.year}"

# Date is immutable and timezone-free
d = Date.new(2025, 1, 2)

# Set automatically de-duplicates values and supports membership tests
s = Set.new([1, 2, 2, 3])
puts "set has 2? #{s.include?(2)}"

# Struct defines a lightweight class with attribute accessors
Person = Struct.new(:name, :age) do
  def to_s = "Person(#{name}, #{age})"
end
puts "person: #{Person.new('Ada', 42)}"

# OpenStruct allows dynamic attributes on a simple data container
conf = OpenStruct.new(city: 'Paris', tz: 'CET')
puts "ostruct city: #{conf.city}"


