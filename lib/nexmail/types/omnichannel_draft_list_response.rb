# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OmnichannelDraftListResponse < Internal::Types::Model
      field :drafts, -> { Internal::Types::Array[Nexmail::Types::OmnichannelDraft] }, optional: false, nullable: false
    end
  end
end
