module CodeInvaders
  # Interface for pattern matching strategies
  # Interface Segregation: Defines a minimal interface for pattern matchers
  # Open/Closed: Open for extension through new matcher implementations
  class PatternMatcher
    # Returns a match score between 0.0 (no match) and 1.0 (perfect match)
    # Must be implemented by subclasses
    def match(pattern, radar_region)
      raise NotImplementedError, "Subclasses must implement match method"
    end

    # Determines if a match score is good enough to be considered a detection
    def match_threshold
      raise NotImplementedError, "Subclasses must implement match_threshold"
    end
  end
end
