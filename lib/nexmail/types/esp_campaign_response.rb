# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspCampaignResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::EspCampaignResult }, optional: false, nullable: false
    end
  end
end
