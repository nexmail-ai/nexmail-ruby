# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module TemplateWarningCode
      extend Nexmail::Internal::Types::Enum

      PRODUCT_UNRESOLVED = "product_unresolved"
    end
  end
end
