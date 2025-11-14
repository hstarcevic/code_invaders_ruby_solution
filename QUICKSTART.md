# Code Invaders - Quick Start Guide

## Setup (30 seconds)

```bash
# Clone/navigate to project
cd code_invaders_ruby

# Install dependencies
bundle install

# Run tests to verify everything works
bundle exec rspec
```

Expected output: `46 examples, 0 failures`

## Running the Detector (10 seconds)

### Option 1: CLI with Sample Data
```bash
./bin/code_invaders spec/fixtures/sample_radar.txt
```

### Option 2: Using Rake
```bash
bundle exec rake run_sample
```

### Option 3: Programmatically
```bash
ruby examples/simple_example.rb
```

## Running Tests

```bash
# All tests
bundle exec rspec

# With detailed output
bundle exec rspec --format documentation

# Specific test file
bundle exec rspec spec/code_invaders/pattern_spec.rb

# Integration tests only
bundle exec rspec spec/integration_spec.rb
```

## Project Structure

```
code_invaders_ruby/
├── lib/
│   ├── code_invaders.rb                    # Main entry point
│   └── code_invaders/
│       ├── pattern.rb                      # Pattern representation
│       ├── radar.rb                        # Radar representation
│       ├── pattern_matcher.rb              # Matcher interface (abstract)
│       ├── noise_tolerant_matcher.rb       # Concrete matcher implementation
│       ├── invader_detector.rb             # Detection coordination
│       ├── result_formatter.rb             # Output formatting
│       └── version.rb                      # Version info
├── spec/
│   ├── code_invaders/                      # Unit tests
│   │   ├── pattern_spec.rb
│   │   ├── radar_spec.rb
│   │   ├── noise_tolerant_matcher_spec.rb
│   │   ├── invader_detector_spec.rb
│   │   └── result_formatter_spec.rb
│   ├── integration_spec.rb                 # Integration tests
│   ├── fixtures/
│   │   ├── invaders.txt                    # Known invader patterns
│   │   └── sample_radar.txt                # Sample radar data
│   └── spec_helper.rb                      # RSpec configuration
├── bin/
│   └── code_invaders                       # CLI executable
├── examples/
│   └── simple_example.rb                   # Usage example
├── README.md                               # Main documentation
├── ARCHITECTURE.md                         # Design & architecture details
├── QUICKSTART.md                          # This file
├── Gemfile                                 # Dependencies
├── Rakefile                                # Rake tasks
└── code_invaders.gemspec                   # Gem specification
```

## Basic Usage Example

```ruby
require_relative "lib/code_invaders"

# 1. Load radar data
radar_string = File.read("spec/fixtures/sample_radar.txt")
radar = CodeInvaders::Radar.new(radar_string)

# 2. Define invader patterns
pattern_string = <<~PATTERN
  ---oo---
  --oooo--
  -oooooo-
PATTERN
pattern = CodeInvaders::Pattern.new(pattern_string)

# 3. Create matcher (75% confidence threshold)
matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.75)

# 4. Create detector
detector = CodeInvaders::InvaderDetector.new(matcher)

# 5. Detect invaders
detections = detector.detect(radar, [pattern])

# 6. Display results
puts CodeInvaders::ResultFormatter.format(detections, radar)
```

## Key Features

### 1. Noise Tolerance
- Handles false positives (extra noise in radar)
- Handles false negatives (missing signals)
- Configurable confidence threshold

### 2. SOLID Design
- **S**: Each class has one responsibility
- **O**: Extensible through new matcher implementations
- **L**: Matchers are substitutable
- **I**: Minimal interfaces
- **D**: Depends on abstractions, not concretions

### 3. Comprehensive Testing
- 46 test cases
- Unit tests for all classes
- Integration tests for full pipeline
- Edge case coverage

### 4. Easy to Extend

Add a new matching strategy:
```ruby
class ExactMatcher < CodeInvaders::PatternMatcher
  def match(pattern, radar_region)
    # Your matching logic
  end

  def match_threshold
    1.0  # Require perfect match
  end
end

# Use it
matcher = ExactMatcher.new
detector = CodeInvaders::InvaderDetector.new(matcher)
```

## Configuration Options

### Matcher Threshold
```ruby
# Strict (require 90% match)
matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.9)

# Lenient (require 70% match)
matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.7)
```

## Expected Results

Running on the sample radar should detect:
- **~37 total invaders** across 3 pattern types
- **Invader Type #1**: Large invader (11x8) - ~3 detections
- **Invader Type #2**: Medium invader (8x6) - ~9 detections
- **Invader Type #3**: Small invader (8x2) - ~25 detections

Results include:
- Position (row, column)
- Confidence score (75-100%)
- Visual radar with detected invaders highlighted

## Troubleshooting

### Tests fail
```bash
# Ensure dependencies are installed
bundle install

# Check Ruby version
ruby --version  # Should be 3.4+

# Run with verbose output
bundle exec rspec --format documentation
```

### CLI doesn't work
```bash
# Ensure executable permissions
chmod +x bin/code_invaders

# Or use ruby directly
ruby bin/code_invaders spec/fixtures/sample_radar.txt
```

## Next Steps

1. **Read [README.md](README.md)** for detailed usage instructions
2. **Read [ARCHITECTURE.md](ARCHITECTURE.md)** for design details
3. **Explore tests** in `spec/` directory for examples
4. **Try the example** in `examples/simple_example.rb`
5. **Experiment** with different thresholds and patterns

## Development

```bash
# Run tests in watch mode (if you have guard installed)
bundle exec guard

# Run specific test
bundle exec rspec spec/code_invaders/pattern_spec.rb:15

# Run tests with coverage (if you add simplecov)
COVERAGE=true bundle exec rspec
```

## Contact & Support

- Report issues on GitHub
- Check test files for more examples
- Read inline documentation in source files

---

**Time to first detection: < 2 minutes!** 🚀
