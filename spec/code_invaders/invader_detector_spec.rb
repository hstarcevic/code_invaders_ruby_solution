require "spec_helper"

RSpec.describe CodeInvaders::InvaderDetector do
  let(:matcher) { CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.8) }
  let(:detector) { CodeInvaders::InvaderDetector.new(matcher) }

  describe "#detect" do
    it "detects the invader at the correct position" do
      radar_string = "--------\n---oo---\n--oooo--\n-oooooo-\n--------"
      radar = CodeInvaders::Radar.new(radar_string)

      pattern_string = "---oo---\n--oooo--\n-oooooo-"
      pattern = CodeInvaders::Pattern.new(pattern_string)

      detections = detector.detect(radar, [pattern])

      expect(detections.length).to eq(1)
      expect(detections[0][:row]).to eq(1)
      expect(detections[0][:col]).to eq(0)
    end

    it "detects invaders despite noise" do
      radar = CodeInvaders::Radar.new("o--oo--o\no-oooo-o\nooooooo-")
      pattern = CodeInvaders::Pattern.new("---oo---\n--oooo--\n-oooooo-")

      detections = detector.detect(radar, [pattern])

      expect(detections.length).to be >= 1
    end
  end
end
