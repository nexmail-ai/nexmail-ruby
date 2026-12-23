# frozen_string_literal: true

require_relative "../../../nexmail"

module Nexmail
  module Esp
    module Types
      module EspAddOmnichannelPathEditorType
        extend Nexmail::Internal::Types::Enum

        CODE = "code"
        DRAG_AND_DROP = "drag_and_drop"
        HYBRID = "hybrid"
      end
    end
  end
end
