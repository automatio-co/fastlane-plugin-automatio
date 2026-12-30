require "fastlane/plugin/automatio/version"

module Fastlane
  module Automatio
    # The actions of the plugin.
    def self.all_classes
      Dir[File.expand_path("**/{actions,helper}/*.rb", File.dirname(__FILE__))]
    end
  end
end

Fastlane::Automatio.all_classes.each { |current| require current }
