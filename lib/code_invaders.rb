require_relative "code_invaders/version"
require_relative "code_invaders/pattern"
require_relative "code_invaders/radar"
require_relative "code_invaders/pattern_matcher"
require_relative "code_invaders/invader_detector"
require_relative "code_invaders/noise_tolerant_matcher"
require_relative "code_invaders/result_formatter"

module CodeInvaders
  class Error < StandardError; end
end
