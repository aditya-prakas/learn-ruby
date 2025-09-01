Ruby + Padrino RampUp

NOTE: THIS WHOLE REPOSITORY IS WRITTEN BY GPT-5

A curated, hands-on learning project to take you from zero Ruby knowledge to medium/advanced level, plus an introduction to Padrino. Topics are split into folders, each file focuses on a single concept with runnable examples and expected outputs in comments.

Prerequisites
- Ruby 3.1+ (use `ruby -v` to check)
- Bundler (`gem install bundler`) for dependencies used in some examples

Install dependencies (optional but recommended)
Some examples (tests, Padrino notes) use gems. Install them with:

```bash
cd /Users/aditya.prakash/Documents/Labs/Ruby/RampUp
bundle install
```

Project layout
- `ruby/01_basics`: language basics (syntax, types, control flow, loops, methods, collections)
- `ruby/02_oop`: classes, inheritance, modules/mixins, visibility, metaprogramming basics
- `ruby/03_errors_io`: exceptions, file I/O, CLI args & env, JSON/YAML
- `ruby/04_advanced`: blocks/procs/lambdas, enumerators/fibers, threads/ractors, pattern matching, method lookup
- `ruby/05_testing`: MiniTest and RSpec basics
- `ruby/06_networking`: HTTP with stdlib, TCP server/client
- `padrino_concepts`: Padrino overview and notes + minimal runnable demo instructions
- `padrino_app`: placeholder for you to generate a fresh Padrino app (instructions inside concepts README)

How to run files
Each `.rb` file contains a comment at the top titled “How to run” with the exact command. In general:

```bash
ruby ruby/01_basics/01_hello.rb
```

Some files require gems from the `Gemfile` (e.g., RSpec, Padrino demo). If so, run via Bundler:

```bash
bundle exec ruby <path-to-file>
```

For RSpec examples:

```bash
bundle exec rspec ruby/05_testing/02_rspec_basics_spec.rb --format doc --color
```

Suggested learning path
1. Read & run files in `ruby/01_basics` in numeric order
2. Move to `ruby/02_oop`
3. `ruby/03_errors_io`
4. `ruby/04_advanced`
5. `ruby/05_testing` and `ruby/06_networking`
6. Read `padrino_concepts/README.md` and follow along to scaffold and run a Padrino app locally

Take notes by modifying files and rerunning to see changes. All examples print their outputs; compare with the expected output comments.

Troubleshooting
- If `bundle install` fails, ensure you’re using Ruby 3.1+ and have a working compiler toolchain (Xcode CLT on macOS).
- If a script references a gem you don’t want to install, comment out that section and run the rest; most files only use Ruby’s standard library.

Happy hacking!

