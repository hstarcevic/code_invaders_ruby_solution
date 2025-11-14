module CodeInvaders
  # Formats detection results for display
  # Single Responsibility: Formatting and presenting detection results
  class ResultFormatter
    def self.format(detections, radar)
      return "No invaders detected." if detections.empty?

      output = []
      output << "=" * 80
      output << "INVADER DETECTION REPORT"
      output << "=" * 80
      output << ""
      output << "Total detections: #{detections.length}"
      output << ""

      # Group by pattern
      grouped = detections.group_by { |d| d[:pattern_index] }

      grouped.each do |pattern_idx, group|
        output << "-" * 80
        output << "Invader Type ##{pattern_idx + 1}: #{group.length} detection(s)"
        output << "-" * 80

        group.each_with_index do |detection, idx|
          output << ""
          output << "  Detection ##{idx + 1}:"
          output << "    Position: Row #{detection[:row]}, Column #{detection[:col]}"
          output << "    Confidence: #{(detection[:score] * 100).round(1)}%"
        end

        output << ""
      end

      output << "=" * 80
      output << ""
      output << format_radar_with_highlights(radar, detections)

      output.join("\n")
    end

    private

    def self.format_radar_with_highlights(radar, detections)
      output = []
      output << "RADAR VISUALIZATION (invaders highlighted with uppercase)"
      output << "-" * 80

      # Create a copy of radar rows for highlighting
      highlighted_rows = radar.rows.map(&:dup)

      # Highlight detected regions
      detections.each do |detection|
        pattern = detection[:pattern]
        start_row = detection[:row]
        start_col = detection[:col]

        pattern.height.times do |row_offset|
          row_idx = start_row + row_offset
          next if row_idx >= highlighted_rows.length

          pattern.width.times do |col_offset|
            col_idx = start_col + col_offset
            next if col_idx >= highlighted_rows[row_idx].length

            char = highlighted_rows[row_idx][col_idx]
            # Highlight non-noise characters by making them uppercase
            highlighted_rows[row_idx][col_idx] = char.upcase if char != '-'
          end
        end
      end

      output.concat(highlighted_rows)
      output.join("\n")
    end
  end
end
