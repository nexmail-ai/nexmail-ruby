# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingRecord < Internal::Types::Model
      field :type, -> { Nexmail::Types::ClickTrackingRecordType }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :relative_name, -> { String }, optional: false, nullable: false, api_name: "relativeName"

      field :value, -> { String }, optional: false, nullable: false
    end
  end
end
