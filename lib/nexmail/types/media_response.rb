# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MediaResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::MediaAsset }, optional: false, nullable: false
    end
  end
end
