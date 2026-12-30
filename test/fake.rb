# Stands in for automatio.ai in CI: replaces the client's network calls with the API's answers.
require "automatio"

module FakeApi
  private

  def call(verb, path, _body = nil, **)
    raise ::Automatio::Error, "no key" if headers.empty?

    case path
    when "/agent" then { "jobId" => "j1" }
    when "/agent/j1" then { "status" => "completed", "result" => "It is for examples.", "creditsSpent" => 3 }
    when "/tools/web_read_url" then { "success" => true, "data" => { "url" => "https://example.com", "content" => "# Example" } }
    when "/tools/web_screenshot" then { "success" => true, "data" => { "screenshotUrl" => "https://example.com/s.png" } }
    else raise "unexpected #{verb} #{path}"
    end
  end
end

Automatio::Client.prepend(FakeApi)
