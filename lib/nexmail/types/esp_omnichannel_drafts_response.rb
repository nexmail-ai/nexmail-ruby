# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspOmnichannelDraftsResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::OmnichannelDraftListResponse }, optional: false, nullable: false
    end
  end
end
