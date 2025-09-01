Padrino Concepts and Quickstart

What is Padrino?
Padrino is a Ruby web framework built on top of Sinatra that adds structure, generators, helpers, and conventions for building larger apps while keeping Sinatra's simplicity.

Install
```bash
cd /Users/aditya.prakash/Documents/Labs/Ruby/RampUp
bundle install
```

Generate a new Padrino app
```bash
cd /Users/aditya.prakash/Documents/Labs/Ruby/RampUp/padrino_app
bundle exec padrino g project demo_app --root=. --script=none --test=minitest
```

Run the app
```bash
bundle exec padrino start -p 4567
# visit http://localhost:4567
```

Key Concepts
- Routing: Controllers define routes similar to Sinatra.
- Views: ERB/Haml templates with helpers.
- Models: Typically use ActiveRecord/Sequel; Padrino has generators.
- Helpers: HTML helpers, form helpers.
- Environments: development/test/production configs.

Minimal Controller example (inside a Padrino app)
```ruby
DemoApp.controllers :home do
  get :index do
    'Hello from Padrino!'
  end
end
```

Where things live (typical Padrino app)
- `app/app.rb` bootstraps the application
- `app/controllers` contains controllers
- `app/views` contains views
- `config/database.rb` database config
- `config/boot.rb` loads dependencies

Recommended Exercises
1. Create a simple CRUD for a `Post` model using Sequel or ActiveRecord.
2. Add a layout and partials; use a helper for formatting dates.
3. Add a JSON API endpoint and test it with `curl`.
4. Write a minimal integration test using Rack::Test.

Troubleshooting
- Ensure Ruby version >= 3.1
- If generator fails, try `gem install padrino` then re-run.


