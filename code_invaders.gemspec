Gem::Specification.new do |spec|
  spec.name          = "code_invaders"
  spec.version       = "1.0.0"
  spec.authors       = ["Code Invaders Team"]
  spec.email         = ["team@codeinvaders.example"]

  spec.summary       = "Detect space invaders in ASCII radar samples"
  spec.description   = "A Ruby gem that analyzes radar samples to identify space invader patterns using advanced pattern matching"
  spec.homepage      = "https://github.com/example/code_invaders"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.4.0"

  spec.files         = Dir["lib/**/*.rb", "README.md", "LICENSE.txt"]
  spec.bindir        = "bin"
  spec.executables   = ["code_invaders"]
  spec.require_paths = ["lib"]

  spec.add_development_dependency "rspec", "~> 3.13"
end
