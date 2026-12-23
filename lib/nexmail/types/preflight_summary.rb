# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class PreflightSummary < Internal::Types::Model
      field :blockers, -> { Float }, optional: false, nullable: false

      field :warnings, -> { Float }, optional: false, nullable: false

      field :infos, -> { Float }, optional: false, nullable: false
    end
  end
end
