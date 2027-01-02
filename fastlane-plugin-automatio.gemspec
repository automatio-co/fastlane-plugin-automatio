lib = File.expand_path("lib", __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "fastlane/plugin/automatio/version"

Gem::Specification.new do |spec|
  spec.name = "fastlane-plugin-automatio"
  spec.version = Fastlane::Automatio::VERSION
  spec.authors = ["Automatio"]
  spec.email = ["support@automatio.ai"]
  spec.summary = "Give an Automatio AI agent a task from a lane, read a web page or take a screenshot of it"
  spec.homepage = "https://automatio.ai/docs/integrations/plugins"
  spec.license = "MIT"
  spec.files = Dir["lib/**/*.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]
  spec.required_ruby_version = ">= 3.1"
  spec.metadata = { "source_code_uri" => "https://github.com/automatio-co/fastlane-plugin-automatio", "rubygems_mfa_required" => "true" }
  spec.add_dependency("automatio", "~> 0.1")
end
