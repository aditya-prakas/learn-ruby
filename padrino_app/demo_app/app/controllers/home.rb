require 'json'

DemoApp::App.controllers :home do
  # GET /
  get :index, map: '/' do
    @message = 'Hello from Padrino!'
    render 'home/index'
  end

  # GET /api/ping
  get :ping, map: '/api/ping' do
    content_type :json
    JSON.generate({ status: 'ok', framework: 'padrino' })
  end
end


