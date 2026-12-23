# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module SuppressionScope
      extend Nexmail::Internal::Types::Enum

      GLOBAL = "global"
      CLIENT = "client"
    end
  end
end
