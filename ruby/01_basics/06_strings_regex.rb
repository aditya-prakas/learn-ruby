# How to run:
# ruby ruby/01_basics/06_strings_regex.rb
#
# Covers: interpolation, heredoc, regex match, scan, gsub, capturing groups.
#
# Expected output (abbreviated):
# name: Ada, len: 3
# lines: 2
# digits: ["1", "2", "3"]
# phone masked: (*** )***-7890

# Interpolation: embed expressions in strings with \#{...}; Strings respond to many methods
name = 'Ada'
puts "name: #{name}, len: #{name.length}"

# Heredoc for multi-line strings; <<~ strips indentation

doc = <<~TEXT
  First line
  Second line
TEXT
puts "lines: #{doc.lines.count}"

# Regex scan finds all matches of a pattern; \d matches digits

digits = 'a1b2c3'.scan(/\d/)
puts "digits: #{digits.inspect}"

# Regex with capturing groups; gsub replaces with backreferences (\1, \2, ...)
# This preserves only the last 4 digits and masks the rest

phone = '(123)456-7890'
masked = phone.gsub(/\((\d{3})\)(\d{3})-(\d{4})/, '(***)***-\3')
puts "phone masked: #{masked}"


