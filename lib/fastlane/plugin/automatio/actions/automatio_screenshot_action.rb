require "fastlane/action"
require_relative "../helper/automatio_helper"

module Fastlane
  module Actions
    class AutomatioScreenshotAction < Action
      def self.run(params)
        shot = Helper::AutomatioHelper.call do
          Helper::AutomatioHelper.client(params[:api_key]).screenshot(params[:url], device: params[:device], full_page: params[:full_page])
        end
        UI.success("Screenshot (the link expires): #{shot.screenshot_url}")
        shot.screenshot_url
      end

      def self.description
        "Take a picture of a web page with Automatio, for example your landing page after a release"
      end

      def self.authors
        ["Automatio"]
      end

      def self.available_options
        [
          Helper::AutomatioHelper.api_key_item,
          FastlaneCore::ConfigItem.new(key: :url, description: "Address of the page", optional: false),
          FastlaneCore::ConfigItem.new(key: :device, description: "desktop, tablet or mobile", default_value: "desktop",
                                       verify_block: proc { |v| UI.user_error!("device must be desktop, tablet or mobile") unless %w[desktop tablet mobile].include?(v) }),
          FastlaneCore::ConfigItem.new(key: :full_page, description: "The whole page and not only the first screen", type: Boolean, default_value: false)
        ]
      end

      def self.return_value
        "A link to the picture"
      end

      def self.example_code
        ['link = automatio_screenshot(url: "https://example.com", device: "mobile")']
      end

      def self.category
        :misc
      end

      def self.is_supported?(_platform)
        true
      end
    end
  end
end
