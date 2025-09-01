# How to run:
# ruby ruby/03_errors_io/01_exceptions.rb
#
# Covers: begin/rescue/ensure, custom exception, raising.
#
# Expected output (abbreviated):
# error: InvalidInput: must be positive
# ensure always runs

# Custom exception type inheriting from StandardError
class InvalidInput < StandardError; end

# Raise an exception on invalid input; ensure runs whether or not an error occurred
def reciprocal(n)
  raise InvalidInput, 'must be positive' if n <= 0
  1.0 / n
ensure
  # ensure always runs
end

# Handle exceptions with begin/rescue/ensure
begin
  reciprocal(0)
rescue InvalidInput => e
  puts "error: #{e.class}: #{e.message}"
ensure
  puts 'ensure always runs'
end


