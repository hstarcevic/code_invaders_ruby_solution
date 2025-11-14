require "spec_helper"

RSpec.describe "End-to-end integration test" do
  let(:invaders_file) { "spec/fixtures/invaders.txt" }
  let(:radar_file) { "spec/fixtures/sample_radar.txt" }

  def load_patterns(file_path)
    patterns = []
    current_pattern = []

    File.readlines(file_path, chomp: true).each do |line|
      if line.strip.empty?
        if current_pattern.any?
          patterns << CodeInvaders::Pattern.new(current_pattern.join("\n"))
          current_pattern = []
        end
      else
        current_pattern << line
      end
    end

    # Don't forget the last pattern
    if current_pattern.any?
      patterns << CodeInvaders::Pattern.new(current_pattern.join("\n"))
    end

    patterns
  end

  describe "Full detection pipeline" do
    it "successfully detects invaders in the sample radar" do
      # Load patterns
      patterns = load_patterns(invaders_file)
      expect(patterns).not_to be_empty
      expect(patterns.length).to eq(2)

      # Load radar
      radar_content = File.read(radar_file)
      radar = CodeInvaders::Radar.new(radar_content)
      expect(radar.height).to be > 0
      expect(radar.width).to be > 0

      # Create detector
      matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.75)
      detector = CodeInvaders::InvaderDetector.new(matcher)

      # Detect invaders
      detections = detector.detect(radar, patterns)

      # Verify detections
      expect(detections).not_to be_empty
      expect(detections.length).to be >= 3

      # Verify detection structure
      detections.each do |detection|
        expect(detection).to have_key(:pattern_index)
        expect(detection).to have_key(:row)
        expect(detection).to have_key(:col)
        expect(detection).to have_key(:score)
        expect(detection).to have_key(:pattern)

        expect(detection[:pattern_index]).to be >= 0
        expect(detection[:row]).to be >= 0
        expect(detection[:col]).to be >= 0
        expect(detection[:score]).to be_between(0.75, 1.0)
      end

      # Format results
      result = CodeInvaders::ResultFormatter.format(detections, radar)
      expect(result).to include("INVADER DETECTION REPORT")
      expect(result).to include("Total detections:")
      expect(result).to include("RADAR VISUALIZATION")
    end

    it "verifies each pattern type is valid" do
      patterns = load_patterns(invaders_file)

      patterns.each_with_index do |pattern, idx|
        expect(pattern.height).to be > 0, "Pattern #{idx + 1} has invalid height"
        expect(pattern.width).to be > 0, "Pattern #{idx + 1} has invalid width"

        # Verify pattern has some signals
        signal_count = 0
        pattern.height.times do |row|
          pattern.width.times do |col|
            signal_count += 1 if pattern.signal_at?(row, col)
          end
        end

        expect(signal_count).to be > 0, "Pattern #{idx + 1} has no signals"
      end
    end

    it "handles radar with different matcher thresholds" do
      patterns = load_patterns(invaders_file)
      radar = CodeInvaders::Radar.new(File.read(radar_file))

      # Test with strict threshold
      strict_matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.9)
      strict_detector = CodeInvaders::InvaderDetector.new(strict_matcher)
      strict_detections = strict_detector.detect(radar, patterns)

      # Test with lenient threshold
      lenient_matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.7)
      lenient_detector = CodeInvaders::InvaderDetector.new(lenient_matcher)
      lenient_detections = lenient_detector.detect(radar, patterns)

      # Lenient should find at least as many as strict
      expect(lenient_detections.length).to be >= strict_detections.length
    end

    it "produces valid output for CLI display" do
      patterns = load_patterns(invaders_file)
      radar = CodeInvaders::Radar.new(File.read(radar_file))
      matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.75)
      detector = CodeInvaders::InvaderDetector.new(matcher)

      detections = detector.detect(radar, patterns)
      result = CodeInvaders::ResultFormatter.format(detections, radar)

      # Verify output structure
      expect(result).to match(/={80}/)
      expect(result).to match(/Total detections: \d+/)
      expect(result).to match(/Position: Row \d+, Column \d+/)
      expect(result).to match(/Confidence: \d+\.\d+%/)
    end
  end
end
