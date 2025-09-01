# How to run:
# bundle exec ruby ruby/05_testing/01_minitest_basics.rb
#
# Covers: Minitest::Test, assertions.

# Load Minitest and auto-run tests when the file is executed
require 'minitest/autorun'

class MathTest < Minitest::Test
  def test_add
    assert_equal 5, 2 + 3
  end

  def test_raise
    assert_raises(ZeroDivisionError) { 1 / 0 }
  end
end


