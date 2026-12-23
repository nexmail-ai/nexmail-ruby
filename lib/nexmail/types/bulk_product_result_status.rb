# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module BulkProductResultStatus
      extend Nexmail::Internal::Types::Enum

      UPSERTED = "upserted"
      FAILED = "failed"
    end
  end
end
