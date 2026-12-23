# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module BrandSummaryExtractionStatus
      extend Nexmail::Internal::Types::Enum

      NOT_STARTED = "not_started"
      PENDING = "pending"
      IN_PROGRESS = "in_progress"
      COMPLETED = "completed"
      FAILED = "failed"
    end
  end
end
