require "spec_helper"

RSpec.describe CodeInvaders::ResultFormatter do
  describe ".format" do
    it "returns a message when no invaders detected" do
      radar = CodeInvaders::Radar.new("--------\n--------")
      detections = []

      result = CodeInvaders::ResultFormatter.format(detections, radar)

      expect(result).to include("No invaders detected")
    end

    it "formats detection results" do
      radar = CodeInvaders::Radar.new("---oo---\n--oooo--\n-oooooo-")
      pattern = CodeInvaders::Pattern.new("---oo---\n--oooo--\n-oooooo-")
      detections = [{
        pattern_index: 0,
        row: 0,
        col: 0,
        score: 0.95,
        pattern: pattern
      }]

      result = CodeInvaders::ResultFormatter.format(detections, radar)

      expect(result).to include("Total detections: 1")
      expect(result).to include("Position: Row 0, Column 0")
      expect(result).to include("Confidence: 95.0%")
    end
  end
end
