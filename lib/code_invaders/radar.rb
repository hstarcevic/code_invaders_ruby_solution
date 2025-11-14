module CodeInvaders
class Radar
    attr_reader :rows, :height, :width

    def initialize(radar_string)
      @rows = radar_string.split("\n").map(&:rstrip)
      @height = @rows.length
      @width = @rows.map(&:length).max || 0
      normalize_rows!
    end

    def char_at(row, col)
      return nil if row < 0 || row >= height || col < 0 || col >= width
      @rows[row][col] || '-'
    end

    def extract_region(start_row, start_col, pattern_height, pattern_width)
      region = []
      pattern_height.times do |row_offset|
        row_idx = start_row + row_offset

        if row_idx < 0 || row_idx >= height
          region << ('-' * pattern_width)
          next
        end

        col_range_start = [start_col, 0].max
        col_range_end = [start_col + pattern_width - 1, width - 1].min

        if col_range_start <= col_range_end
          extracted = @rows[row_idx][col_range_start..col_range_end] || ''

          if extracted.length < pattern_width
            padding_needed = pattern_width - extracted.length
            extracted = if start_col < 0
              ('-' * padding_needed.abs) + extracted
            else
              extracted + ('-' * padding_needed)
            end
          end
          region << extracted
        else
          region << ('-' * pattern_width)
        end
      end
      region
    end

    private

    def normalize_rows!
      @rows.map! { |row| row.ljust(width, '-') }
    end
  end
end
