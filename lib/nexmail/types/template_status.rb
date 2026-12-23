# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TemplateStatus
      extend Nexmail::Internal::Types::Enum

      GENERATING = "generating"
      READY = "ready"
      NEEDS_INPUT = "needs_input"
      FAILED = "failed"
    end
  end
end
