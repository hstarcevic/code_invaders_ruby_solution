require "spec_helper"

RSpec.describe CodeInvaders::Radar do
  describe "#extract_region" do
    let(:radar) { CodeInvaders::Radar.new("----o--oo\n--o-o----\n--o------") }

    it "extracts a region from the radar" do
      region = radar.extract_region(0, 4, 2, 3)
      expect(region).to eq(["o--", "o--"])
    end

    it "handles regions that extend beyond the radar" do
      region = radar.extract_region(2, 8, 2, 3)
      expect(region).to eq(["---", "---"])
    end
  end
end
