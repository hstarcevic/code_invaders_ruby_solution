module CodeInvaders
  # Represents an invader pattern with its dimensions and structure
  # Single Responsibility: Managing pattern data and providing access to pattern properties
  class Pattern
    attr_reader :rows, :height, :width

    def initialize(pattern_string)
      @rows = pattern_string.split("\n").map(&:rstrip)
      @height = @rows.length
      @width = @rows.map(&:length).max || 0
      normalize_rows!
    end

    # Get character at specific position
    def char_at(row, col)
      return nil if row < 0 || row >= height || col < 0 || col >= width
      @rows[row][col] || '-'
    end

    # Check if position contains a non-noise character
    def signal_at?(row, col)
      char = char_at(row, col)
      char && char != '-'
    end

    private

    # Ensure all rows have the same width by padding with '-'
    def normalize_rows!
      @rows.map! { |row| row.ljust(width, '-') }
    end
  end
end
