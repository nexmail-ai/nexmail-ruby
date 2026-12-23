# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketAbTestResultArm < Internal::Types::Model
      field :template_id, -> { String }, optional: true, nullable: true, api_name: "templateId"

      field :position, -> { Float }, optional: false, nullable: false

      field :letter, -> { String }, optional: false, nullable: false

      field :recipients, -> { Float }, optional: true, nullable: true

      field :unique_opens, -> { Float }, optional: true, nullable: true, api_name: "uniqueOpens"

      field :unique_clicks, -> { Float }, optional: true, nullable: true, api_name: "uniqueClicks"

      field :orders, -> { Float }, optional: true, nullable: true

      field :revenue, -> { Float }, optional: true, nullable: true

      field :stats_synced_at, -> { String }, optional: true, nullable: true, api_name: "statsSyncedAt"
    end
  end
end
