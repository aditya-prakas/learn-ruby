# How to run:
# bundle exec rspec ruby/05_testing/02_rspec_basics_spec.rb --format doc --color
#
# Covers: RSpec describe/it/expect.

# RSpec example group and expectations-based assertions
RSpec.describe 'Math' do
  it 'adds numbers' do
    expect(2 + 3).to eq(5)
  end

  it 'raises errors' do
    expect { 1 / 0 }.to raise_error(ZeroDivisionError)
  end
end


