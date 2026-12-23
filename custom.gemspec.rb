# frozen_string_literal: true

def add_custom_gemspec_data(spec)
  spec.authors = ["NexMail, Inc."]
  spec.summary = "The nexmail API for Ruby"
  spec.description = "Send email and app push, and manage brands, people, products and designs, through the nexmail API."
  spec.homepage = "https://nexmail.ai"
  spec.license = "MIT"
  spec.metadata["source_code_uri"] = "https://github.com/nexmail-ai/nexmail-ruby"
end
