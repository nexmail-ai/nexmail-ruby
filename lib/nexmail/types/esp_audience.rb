# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspAudience < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { String }, optional: false, nullable: false

      field :member_count, -> { Float }, optional: true, nullable: false, api_name: "memberCount"
    end
  end
end
