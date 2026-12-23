# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Esp
    module Types
      module EspCreateCampaignCampaignFormat
        extend Nexmail::Internal::Types::Enum

        SINGLE = "single"
        OMNICHANNEL = "omnichannel"
      end
    end
  end
end
