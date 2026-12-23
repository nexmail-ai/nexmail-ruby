# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Esp
    module Types
      module EspAddOmnichannelPathMode
        extend Nexmail::Internal::Types::Enum

        UPDATE = "update"
        CREATE_NEW = "create_new"
      end
    end
  end
end
