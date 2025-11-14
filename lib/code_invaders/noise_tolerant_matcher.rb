module CodeInvaders
  class NoiseTolerantMatcher < PatternMatcher
    DEFAULT_THRESHOLD = 0.75

    def initialize(threshold: DEFAULT_THRESHOLD)
      @threshold = threshold
    end

    def match(pattern, radar_region)
      return 0.0 if radar_region.empty? || pattern.height == 0

      matches = 0
      total_signals = 0

      pattern.height.times do |row|
        pattern.width.times do |col|
          pattern_char = pattern.char_at(row, col)

          next if pattern_char == '-'

          total_signals += 1

          radar_char = radar_region[row]&.[](col) || '-'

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
