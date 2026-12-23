# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TemplateResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Template }, optional: false, nullable: false
    end
  end
end
