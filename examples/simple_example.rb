#!/usr/bin/env ruby

# Simple example of using Code Invaders gem programmatically

require_relative "../lib/code_invaders"

# Create a simple radar sample
radar_string = <<~RADAR
  --------o--oo----o--ooo--ooo--
  ------o-o-----oooooooo-oooooo-
  ------o--------oo-ooo-oo-oo-oo
  -----------o--oooooo--o-oo-o--
  ----------o---o-ooo-ooo----o--
  ----o--o-----o-o---o-ooooo-o--
RADAR

radar = CodeInvaders::Radar.new(radar_string)

# Define an invader pattern
invader_pattern = <<~PATTERN
  ---oo---
  --oooo--
  -oooooo-
  oo-oo-oo
  oooooooo
  --o--o--
PATTERN

pattern = CodeInvaders::Pattern.new(invader_pattern)

# Create a noise-tolerant matcher (75% threshold)
matcher = CodeInvaders::NoiseTolerantMatcher.new(threshold: 0.75)

# Create the detector
detector = CodeInvaders::InvaderDetector.new(matcher)

# Detect invaders
puts "Scanning radar..."
detections = detector.detect(radar, [pattern])

# Display results
if detections.empty?
  puts "No invaders detected."
else
  puts "Found #{detections.length} invader(s)!"
  detections.each_with_index do |detection, idx|
    puts "\nInvader ##{idx + 1}:"
    puts "  Position: Row #{detection[:row]}, Column #{detection[:col]}"
    puts "  Confidence: #{(detection[:score] * 100).round(1)}%"
  end
end

# Display formatted results
puts "\n" + "=" * 60
result = CodeInvaders::ResultFormatter.format(detections, radar)
puts result
