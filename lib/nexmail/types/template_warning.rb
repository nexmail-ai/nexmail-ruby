# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TemplateWarning < Internal::Types::Model
      field :code, -> { Nexmail::Types::TemplateWarningCode }, optional: false, nullable: false

      field :detail, -> { String }, optional: false, nullable: false
    end
  end
end
