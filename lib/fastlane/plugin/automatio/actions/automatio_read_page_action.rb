require "fastlane/action"
require_relative "../helper/automatio_helper"

module Fastlane
  module Actions
    class AutomatioReadPageAction < Action
      def self.run(params)
        Helper::AutomatioHelper.call do
          Helper::AutomatioHelper.client(params[:api_key]).read_page(params[:url]).content
        end
      end

      def self.description
        "Read a web page as Markdown with Automatio"
      end

      def self.authors
        ["Automatio"]
      end

      def self.available_options
        [
          Helper::AutomatioHelper.api_key_item,
          FastlaneCore::ConfigItem.new(key: :url, description: "Address of the page", optional: false)
        ]
      end

      def self.return_value
        "The main text of the page as Markdown"
      end

      def self.example_code
        ['text = automatio_read_page(url: "https://example.com/changelog")']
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
