module CodeInvaders
  class PatternMatcher
    def match(pattern, radar_region)
      raise NotImplementedError, "Subclasses must implement match method"
    end

    def match_threshold
      raise NotImplementedError, "Subclasses must implement match_threshold"
    end
  end
end
