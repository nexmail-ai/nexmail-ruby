# frozen_string_literal: true

module Nexmail
  module Esp
    module Types
      class EspExportTemplate < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"

        field :esp_provider, -> { String }, optional: true, nullable: false, api_name: "espProvider"

        field :mode, -> { Nexmail::Esp::Types::EspExportTemplateMode }, optional: true, nullable: false

        field :editor_type, -> { Nexmail::Esp::Types::EspExportTemplateEditorType }, optional: true, nullable: false, api_name: "editorType"

        field :force_export, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "forceExport"

        field :compliance_footer, -> { Nexmail::Esp::Types::EspExportTemplateComplianceFooter }, optional: true, nullable: false, api_name: "complianceFooter"
      end
    end
  end
end
