# How to run:
# ruby ruby/02_oop/02_attrs_initialize_tostring.rb
#
# Covers: attr_reader/attr_writer/attr_accessor, initialize defaults, string representations.
#
# Expected output (abbreviated):
# User<name=Ada, age=42>
# age after birthday: 43

class User
  # attr_reader creates a getter; attr_accessor creates getter and setter
  attr_reader :name
  attr_accessor :age

  # Keyword arguments with a default value for age
  def initialize(name:, age: 0)
    @name = name
    @age = age
  end

  # Bang method (conventionally mutating) increments state
  def birthday!
    @age += 1
  end

  # inspect returns a developer-oriented string representation
  def inspect
    "User<name=#{@name}, age=#{@age}>"
  end
end

# Instantiate and exercise the API
u = User.new(name: 'Ada', age: 42)
puts u.inspect
u.birthday!
puts "age after birthday: #{u.age}"


