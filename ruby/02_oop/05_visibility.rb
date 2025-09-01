# How to run:
# ruby ruby/02_oop/05_visibility.rb
#
# Covers: public/private/protected methods.
#
# Expected output (abbreviated):
# public
# same secret? true

class Vault
  def public_api
    puts 'public'
  end

  def same_secret?(other)
    secret == other.secret # allowed via protected
  end

  protected

  def secret
    123
  end

  private

  def internal
    :internal
  end
end

# Protected allows calling on another instance of the same class; private cannot be called with an explicit receiver
v1 = Vault.new
v2 = Vault.new
v1.public_api
puts "same secret? #{v1.same_secret?(v2)}"


