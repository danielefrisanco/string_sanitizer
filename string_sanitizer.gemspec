# frozen_string_literal: true

require_relative "lib/string_sanitizer/version"

Gem::Specification.new do |spec|
  spec.name          = "string_sanitizer"
  spec.version       = StringSanitizer::VERSION
  spec.authors       = ["Daniele Frisanco"]
  spec.email         = ["daniele.frisanco@gmail.com"]

  spec.summary       = "A collection of simple utilities for cleaning and sanitizing string data."
  spec.description   = "Provides methods like stripping extra spaces, creating URL slugs, and title-casing strings."
  spec.homepage      = "https://github.com/danielefrisanco/string_sanitizer"
  spec.license       = "MIT"

  spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  # Specify which files should be added to the gem when it's built
  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject do |f|
      (f == __FILE__) || f.match(%r{^(test|spec|features)/})
    end
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Define development dependencies (used for building/testing the gem)
  spec.add_development_dependency "bundler"
  spec.add_development_dependency "rake"
  spec.add_development_dependency "rspec"
end