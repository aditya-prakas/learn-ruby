# How to run:
# ruby ruby/03_errors_io/03_cli_args_env_json_yaml.rb foo=1 bar=2
#
# Covers: ARGV parsing, ENV access, JSON/YAML load/dump.
#
# Expected output (abbreviated):
# args: {"foo"=>"1", "bar"=>"2"}
# env RUBY_VERSION: <your version>
# json: {"a":1}
# yaml: ---
# yaml: a: 1

require 'json'
require 'yaml'

# Parse CLI args of the form key=value into a Hash
pairs = ARGV.map { |s| s.split('=') }.to_h
puts "args: #{pairs.inspect}"

# ENV exposes environment variables; RUBY_VERSION is a constant fallback
puts "env RUBY_VERSION: #{ENV['RUBY_VERSION'] || RUBY_VERSION}"

# JSON.generate serializes Ruby objects (symbol keys become strings)
json = JSON.generate({ a: 1 })
puts "json: #{json}"

# YAML.dump returns a multi-line string; print each line with a prefix
yaml = YAML.dump({ 'a' => 1 })
yaml.each_line { |l| print 'yaml: ', l }


