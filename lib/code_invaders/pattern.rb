module CodeInvaders
  class Pattern
    attr_reader :rows, :height, :width

    def initialize(pattern_string)
      @rows = pattern_string.split("\n").map(&:rstrip)
      @height = @rows.length
      @width = @rows.map(&:length).max || 0
      normalize_rows!
    end

    def char_at(row, col)
      return nil if row < 0 || row >= height || col < 0 || col >= width
      @rows[row][col] || '-'
    end

    def signal_at?(row, col)
      char = char_at(row, col)
      char && char != '-'
    end

    private

    def normalize_rows!
      @rows.map! { |row| row.ljust(width, '-') }
    end
  end
end
