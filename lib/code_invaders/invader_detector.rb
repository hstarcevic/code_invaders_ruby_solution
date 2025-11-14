module CodeInvaders
  # Detects invader patterns in radar samples
  # Single Responsibility: Coordinating the detection process
  # Dependency Inversion: Depends on PatternMatcher abstraction, not concrete implementations
  class InvaderDetector
    def initialize(pattern_matcher)
      @pattern_matcher = pattern_matcher
    end

    # Scan radar for all occurrences of the given patterns
    # Returns an array of detection results
    def detect(radar, patterns)
      detections = []

      patterns.each_with_index do |pattern, pattern_idx|
        detections.concat(scan_for_pattern(radar, pattern, pattern_idx))
      end

      detections
    end

    private

    def scan_for_pattern(radar, pattern, pattern_idx)
      detections = []

      # Scan every possible position in the radar
      (0..radar.height - 1).each do |row|
        (0..radar.width - pattern.width).each do |col|
          # Extract region from radar that matches pattern dimensions
          region = radar.extract_region(row, col, pattern.height, pattern.width)

          # Calculate match score
          score = @pattern_matcher.match(pattern, region)

          # Record detection if score meets threshold
          if score >= @pattern_matcher.match_threshold
            detections << {
              pattern_index: pattern_idx,
              row: row,
              col: col,
              score: score,
              pattern: pattern
            }
          end
        end
      end

      # Remove overlapping detections, keeping the highest scoring ones
      remove_overlaps(detections)
    end

    # Remove overlapping detections for the same pattern
    # Keep the detection with the highest score
    def remove_overlaps(detections)
      return detections if detections.empty?

      sorted = detections.sort_by { |d| -d[:score] }
      filtered = []

      sorted.each do |detection|
        overlaps = filtered.any? do |existing|
          overlaps?(detection, existing)
        end

        filtered << detection unless overlaps
      end

      filtered
    end

    # Check if two detections overlap significantly
    def overlaps?(det1, det2)
      return false if det1[:pattern_index] != det2[:pattern_index]

      row_overlap = (det1[:row] - det2[:row]).abs < det1[:pattern].height
      col_overlap = (det1[:col] - det2[:col]).abs < det1[:pattern].width

      row_overlap && col_overlap
    end
  end
end
