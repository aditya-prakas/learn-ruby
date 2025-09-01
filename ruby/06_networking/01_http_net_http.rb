# How to run:
# ruby ruby/06_networking/01_http_net_http.rb
#
# Covers: Net::HTTP GET request to example.com.
#
# Expected output (abbreviated):
# status: 200

# Use Net::HTTP to perform a basic GET request
require 'net/http'
require 'uri'

# Build the URI and fetch the response; res.code is a string status code
uri = URI.parse('http://example.com')
res = Net::HTTP.get_response(uri)
puts "status: #{res.code}"


