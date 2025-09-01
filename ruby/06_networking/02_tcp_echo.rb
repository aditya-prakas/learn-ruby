# How to run:
# In one terminal: ruby ruby/06_networking/02_tcp_echo.rb server
# In another:      ruby ruby/06_networking/02_tcp_echo.rb client
#
# Covers: basic TCP server/client echo using sockets.

# TCP sockets for client/server communication
require 'socket'

mode = ARGV.first

if mode == 'server'
  server = TCPServer.new('127.0.0.1', 4000)
  puts 'server listening on 127.0.0.1:4000'
  loop do
    socket = server.accept
    Thread.new(socket) do |s|
      while (line = s.gets)
        s.puts "echo: #{line.strip}"
      end
      s.close
    end
  end
elsif mode == 'client'
  socket = TCPSocket.new('127.0.0.1', 4000)
  %w[hello world].each do |msg|
    socket.puts msg
    puts socket.gets
  end
  socket.close
else
  puts 'usage: ruby ruby/06_networking/02_tcp_echo.rb [server|client]'
end


