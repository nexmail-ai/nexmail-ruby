# frozen_string_literal: true

module Nexmail
  module Internal
    module Types
      module Unknown
        include Nexmail::Internal::Types::Type

        def coerce(value)
          value
        end
      end
    end
  end
end
