require "fastlane/action"
require_relative "../helper/automatio_helper"

module Fastlane
  module Actions
    module SharedValues
      AUTOMATIO_TASK_ID = :AUTOMATIO_TASK_ID
      AUTOMATIO_TASK_RESULT = :AUTOMATIO_TASK_RESULT
    end

    class AutomatioTaskAction < Action
      def self.run(params)
        task = Helper::AutomatioHelper.call do
          Helper::AutomatioHelper.client(params[:api_key]).run_task(params[:goal], max_wait: params[:timeout])
        end
        lane_context[SharedValues::AUTOMATIO_TASK_ID] = task.id
        unless task.status == "completed"
          UI.user_error!("The Automatio task #{task.id} is #{task.status}. Open your Automatio chats to see why.")
        end

        lane_context[SharedValues::AUTOMATIO_TASK_RESULT] = task.result
        UI.success("Automatio task done, #{task.credits_spent} credits.")
        task.result
      end

      def self.description
        "Give a task to an Automatio AI agent and get its written result"
      end

      def self.authors
        ["Automatio"]
      end

      def self.available_options
        [
          Helper::AutomatioHelper.api_key_item,
          FastlaneCore::ConfigItem.new(key: :goal, description: "What the agent should do, in plain words", optional: false),
          FastlaneCore::ConfigItem.new(key: :timeout, description: "Seconds to wait for the result", type: Integer, default_value: 600)
        ]
      end

      def self.output
        [
          ["AUTOMATIO_TASK_ID", "Id of the task"],
          ["AUTOMATIO_TASK_RESULT", "What the agent wrote"]
        ]
      end

      def self.return_value
        "The written result"
      end

      def self.example_code
        ['notes = automatio_task(goal: "Write short release notes for users from these commits: #{changelog_from_git_commits}")']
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
