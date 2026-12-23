# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TemplateErrorCode
      extend Nexmail::Internal::Types::Enum

      CLARIFICATION_REQUIRED = "clarification_required"
      GENERATION_FAILED = "generation_failed"
    end
  end
end
