require "spec_helper"

RSpec.describe CodeInvaders::NoiseTolerantMatcher do
  let(:matcher) { CodeInvaders::NoiseTolerantMatcher.new }

  describe "#match" do
    it "returns 1.0 for a perfect match" do
      pattern = CodeInvaders::Pattern.new("---oo---\n--oooo--")
      radar_region = ["---oo---", "--oooo--"]

      expect(matcher.match(pattern, radar_region)).to eq(1.0)
    end

    it "tolerates false positives (extra noise in radar)" do
      pattern = CodeInvaders::Pattern.new("---oo---")
      radar_region = ["o--oo--o"]  # Extra noise shouldn't affect score

      expect(matcher.match(pattern, radar_region)).to eq(1.0)
    end
  end
end
