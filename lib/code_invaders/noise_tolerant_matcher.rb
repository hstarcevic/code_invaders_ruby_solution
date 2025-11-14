module CodeInvaders
  # Pattern matcher that tolerates noise (false positives and false negatives)
  # Single Responsibility: Implementing noise-tolerant pattern matching logic
  # Liskov Substitution: Can be used anywhere a PatternMatcher is expected
  class NoiseTolerantMatcher < PatternMatcher
    DEFAULT_THRESHOLD = 0.75

    def initialize(threshold: DEFAULT_THRESHOLD)
      @threshold = threshold
    end

    # Match pattern against radar region with noise tolerance
    # Algorithm:
    # - Compare signal positions (non-'-' characters) in pattern vs radar
    # - Calculate match percentage based on matching signal positions
    # - Tolerate noise by allowing some mismatches
    def match(pattern, radar_region)
      return 0.0 if radar_region.empty? || pattern.height == 0

      matches = 0
      total_signals = 0

      pattern.height.times do |row|
        pattern.width.times do |col|
          pattern_char = pattern.char_at(row, col)

          # Only count positions where pattern has a signal
          next if pattern_char == '-'

          total_signals += 1

          radar_char = radar_region[row]&.[](col) || '-'

          # Match if both have signals (regardless of exact character)
          matches += 1 if radar_char != '-'
        end
      end

      return 0.0 if total_signals == 0

      matches.to_f / total_signals
    end

    def match_threshold
      @threshold
    end
  end
end
