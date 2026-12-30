# fastlane-plugin-automatio

Use [Automatio](https://automatio.ai) from your lanes: give an AI agent a task and get its written result, read a web page as Markdown, or take a picture of a page.

```sh
fastlane add_plugin automatio
```

```ruby
lane :release_notes do
  notes = automatio_task(goal: "Write short release notes for users from these commits:\n#{changelog_from_git_commits}")
  text = automatio_read_page(url: "https://example.com/changelog")
  link = automatio_screenshot(url: "https://example.com", device: "mobile")
end
```

| Action | What it does |
|---|---|
| `automatio_task` | Starts a task, waits, returns the written result. Also in `lane_context[SharedValues::AUTOMATIO_TASK_RESULT]` |
| `automatio_read_page` | The main text of a page as Markdown |
| `automatio_screenshot` | A link to a picture of a page (the link expires) |

## Key

Make a key at https://automatio.ai/integrations?tab=api-keys and set `AUTOMATIO_API_KEY` in your CI's secrets. Automatio is a paid service with a free start: 1,000 credits, no card. Calls cost credits. What you put in `goal` or `url` is sent to automatio.ai. An AI can be wrong: read what it wrote before you publish it. Privacy: https://automatio.ai/privacy
