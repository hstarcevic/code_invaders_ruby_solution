require "spec_helper"

RSpec.describe CodeInvaders::Pattern do
  describe "#initialize" do
    it "parses a pattern string and calculates dimensions" do
      pattern_string = "---oo---\n--oooo--\n-oooooo-"
      pattern = CodeInvaders::Pattern.new(pattern_string)

      expect(pattern.rows).to eq(["---oo---", "--oooo--", "-oooooo-"])
      expect(pattern.height).to eq(3)
      expect(pattern.width).to eq(8)
    end
  end

  describe "#signal_at?" do
    it "detects signals vs noise" do
      pattern = CodeInvaders::Pattern.new("---oo---")

      expect(pattern.signal_at?(0, 3)).to be true
      expect(pattern.signal_at?(0, 0)).to be false
    end
  end
end
