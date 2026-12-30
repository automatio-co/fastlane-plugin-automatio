require "automatio"

module Fastlane
  module Helper
    class AutomatioHelper
      def self.client(api_key)
        ::Automatio::Client.new(api_key: api_key)
      end

      # Runs a call and turns a refusal into fastlane's own error, with what to do about it.
      def self.call
        yield
      rescue ::Automatio::Error => e
        FastlaneCore::UI.user_error!(e.message)
      end

      def self.api_key_item
        FastlaneCore::ConfigItem.new(key: :api_key,
                                     env_name: "AUTOMATIO_API_KEY",
                                     description: "Automatio API key, made at https://automatio.ai/integrations?tab=api-keys",
                                     sensitive: true,
                                     optional: false)
      end
    end
  end
end
