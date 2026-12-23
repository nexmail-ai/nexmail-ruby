# frozen_string_literal: true

require "json"
require "net/http"
require "securerandom"
require "time"

require_relative "nexmail/version"
require_relative "nexmail/internal/json/serializable"
require_relative "nexmail/internal/types/type"
require_relative "nexmail/internal/types/utils"
require_relative "nexmail/internal/types/union"
require_relative "nexmail/internal/errors/constraint_error"
require_relative "nexmail/internal/errors/type_error"
require_relative "nexmail/internal/http/base_request"
require_relative "nexmail/internal/json/request"
require_relative "nexmail/internal/http/raw_client"
require_relative "nexmail/internal/multipart/multipart_encoder"
require_relative "nexmail/internal/multipart/multipart_form_data_part"
require_relative "nexmail/internal/multipart/multipart_form_data"
require_relative "nexmail/internal/multipart/multipart_request"
require_relative "nexmail/internal/types/model/field"
require_relative "nexmail/internal/types/model"
require_relative "nexmail/internal/types/array"
require_relative "nexmail/internal/types/boolean"
require_relative "nexmail/internal/types/enum"
require_relative "nexmail/internal/types/hash"
require_relative "nexmail/internal/types/unknown"
require_relative "nexmail/errors/api_error"
require_relative "nexmail/errors/response_error"
require_relative "nexmail/errors/client_error"
require_relative "nexmail/errors/redirect_error"
require_relative "nexmail/errors/server_error"
require_relative "nexmail/errors/timeout_error"
require_relative "nexmail/internal/iterators/item_iterator"
require_relative "nexmail/internal/iterators/cursor_item_iterator"
require_relative "nexmail/internal/iterators/offset_item_iterator"
require_relative "nexmail/internal/iterators/cursor_page_iterator"
require_relative "nexmail/internal/iterators/offset_page_iterator"
require_relative "nexmail/errors/connection_error"
require_relative "nexmail/client"
require_relative "nexmail/brands/client"
require_relative "nexmail/brands/types/list_brands_request"
require_relative "nexmail/brands/types/create_brand"
require_relative "nexmail/brands/types/get_brands_request"
require_relative "nexmail/brands/types/update_brands_request"
require_relative "nexmail/brands/types/extraction_status_brands_request"
require_relative "nexmail/brands/types/trigger_extraction"
require_relative "nexmail/knowledge/client"
require_relative "nexmail/knowledge/types/list_knowledge_request"
require_relative "nexmail/knowledge/types/knowledge_entry_create"
require_relative "nexmail/knowledge/types/get_knowledge_request"
require_relative "nexmail/knowledge/types/delete_knowledge_request"
require_relative "nexmail/knowledge/types/knowledge_entry_update"
require_relative "nexmail/products/client"
require_relative "nexmail/products/types/list_products_request"
require_relative "nexmail/products/types/upsert_products_request"
require_relative "nexmail/products/types/get_products_request"
require_relative "nexmail/products/types/delete_products_request"
require_relative "nexmail/products/types/bulk_product_upsert"
require_relative "nexmail/templates/client"
require_relative "nexmail/templates/types/list_templates_request"
require_relative "nexmail/templates/types/generate_template"
require_relative "nexmail/templates/types/get_templates_request"
require_relative "nexmail/templates/types/delete_templates_request"
require_relative "nexmail/templates/types/run_preflight_templates_request"
require_relative "nexmail/templates/types/edit_template"
require_relative "nexmail/tickets/client"
require_relative "nexmail/tickets/types/list_tickets_request"
require_relative "nexmail/tickets/types/create_ticket"
require_relative "nexmail/tickets/types/get_tickets_request"
require_relative "nexmail/tickets/types/ticket_update"
require_relative "nexmail/tickets/types/ticket_revision"
require_relative "nexmail/tickets/types/ticket_direction"
require_relative "nexmail/tickets/types/approve_tickets_request"
require_relative "nexmail/tickets/types/ticket_cancel"
require_relative "nexmail/media/client"
require_relative "nexmail/media/types/list_media_request"
require_relative "nexmail/media/types/import_media"
require_relative "nexmail/esp/client"
require_relative "nexmail/esp/types/integrations_esp_request"
require_relative "nexmail/esp/types/audiences_esp_request"
require_relative "nexmail/esp/types/exports_esp_request"
require_relative "nexmail/esp/types/esp_export_template"
require_relative "nexmail/esp/types/esp_create_campaign"
require_relative "nexmail/esp/types/senders_esp_request"
require_relative "nexmail/esp/types/omnichannel_drafts_esp_request"
require_relative "nexmail/esp/types/esp_add_omnichannel_path"
require_relative "nexmail/webhooks/client"
require_relative "nexmail/webhooks/types/create_webhook"
require_relative "nexmail/webhooks/types/get_webhooks_request"
require_relative "nexmail/webhooks/types/delete_webhooks_request"
require_relative "nexmail/webhooks/types/update_webhook"
require_relative "nexmail/webhooks/types/rotate_secret_webhooks_request"
require_relative "nexmail/webhooks/types/list_deliveries_webhooks_request"
require_relative "nexmail/webhooks/types/send_test_delivery"
require_relative "nexmail/users/client"
require_relative "nexmail/users/types/users_batch_input"
require_relative "nexmail/users/types/get_users_request"
require_relative "nexmail/users/types/user_input"
require_relative "nexmail/users/types/delete_users_request"
require_relative "nexmail/profiles/client"
require_relative "nexmail/profiles/types/find_by_email_profiles_request"
require_relative "nexmail/profiles/types/profile_input"
require_relative "nexmail/profiles/types/get_profiles_request"
require_relative "nexmail/profiles/types/delete_profiles_request"
require_relative "nexmail/profiles/types/unsubscribe_profiles_request"
require_relative "nexmail/profiles/types/suppress_profiles_request"
require_relative "nexmail/profiles/types/profile_properties_input"
require_relative "nexmail/privacy_requests/client"
require_relative "nexmail/privacy_requests/types/get_privacy_requests_request"
require_relative "nexmail/lists/client"
require_relative "nexmail/lists/types/list_lists_request"
require_relative "nexmail/lists/types/create_list"
require_relative "nexmail/lists/types/subscribe"
require_relative "nexmail/lists/types/bulk_subscribe"
require_relative "nexmail/lists/types/members_lists_request"
require_relative "nexmail/lists/types/unsubscribe"
require_relative "nexmail/events/client"
require_relative "nexmail/events/types/event"
require_relative "nexmail/sending_domains/client"
require_relative "nexmail/sending_domains/types/get_sending_domain_sending_domains_request"
require_relative "nexmail/sending_domains/types/setup_sending_domain"
require_relative "nexmail/sending_domains/types/verify_sending_domain_sending_domains_request"
require_relative "nexmail/sending_domains/types/get_click_tracking_domain_sending_domains_request"
require_relative "nexmail/sending_domains/types/setup_click_tracking_domain"
require_relative "nexmail/sending_domains/types/remove_click_tracking_domain_sending_domains_request"
require_relative "nexmail/sending_domains/types/recheck_click_tracking_domain_sending_domains_request"
require_relative "nexmail/messages/client"
require_relative "nexmail/messages/types/send_messages_request"
require_relative "nexmail/messages/types/send_message_batch"
require_relative "nexmail/messages/types/estimate_messages_request"
require_relative "nexmail/messages/types/get_messages_request"
require_relative "nexmail/messages/types/get_send_messages_request"
require_relative "nexmail/environment"

module Nexmail
  module Knowledge
    module Types
      autoload :ListKnowledgeRequestStatus, ::File.join(__dir__, "nexmail/knowledge/types/list_knowledge_request_status")
      autoload :ListKnowledgeRequestType, ::File.join(__dir__, "nexmail/knowledge/types/list_knowledge_request_type")
      autoload :KnowledgeEntryCreateType, ::File.join(__dir__, "nexmail/knowledge/types/knowledge_entry_create_type")
      autoload :KnowledgeEntryUpdateType, ::File.join(__dir__, "nexmail/knowledge/types/knowledge_entry_update_type")
    end
  end

  module Templates
    module Types
      autoload :GenerateTemplateCreativeMode, ::File.join(__dir__, "nexmail/templates/types/generate_template_creative_mode")
      autoload :GenerateTemplateOnUnresolved, ::File.join(__dir__, "nexmail/templates/types/generate_template_on_unresolved")
      autoload :EditTemplateOnUnresolved, ::File.join(__dir__, "nexmail/templates/types/edit_template_on_unresolved")
    end
  end

  module Tickets
    module Types
      autoload :CreateTicketType, ::File.join(__dir__, "nexmail/tickets/types/create_ticket_type")
      autoload :CreateTicketSectionCategory, ::File.join(__dir__, "nexmail/tickets/types/create_ticket_section_category")
    end
  end

  module Esp
    module Types
      autoload :EspExportTemplateMode, ::File.join(__dir__, "nexmail/esp/types/esp_export_template_mode")
      autoload :EspExportTemplateEditorType, ::File.join(__dir__, "nexmail/esp/types/esp_export_template_editor_type")
      autoload :EspExportTemplateComplianceFooter, ::File.join(__dir__, "nexmail/esp/types/esp_export_template_compliance_footer")
      autoload :EspCreateCampaignSendTimeOption, ::File.join(__dir__, "nexmail/esp/types/esp_create_campaign_send_time_option")
      autoload :EspCreateCampaignEditorType, ::File.join(__dir__, "nexmail/esp/types/esp_create_campaign_editor_type")
      autoload :EspCreateCampaignComplianceFooter, ::File.join(__dir__, "nexmail/esp/types/esp_create_campaign_compliance_footer")
      autoload :EspCreateCampaignCampaignFormat, ::File.join(__dir__, "nexmail/esp/types/esp_create_campaign_campaign_format")
      autoload :EspAddOmnichannelPathEditorType, ::File.join(__dir__, "nexmail/esp/types/esp_add_omnichannel_path_editor_type")
      autoload :EspAddOmnichannelPathComplianceFooter, ::File.join(__dir__, "nexmail/esp/types/esp_add_omnichannel_path_compliance_footer")
      autoload :EspAddOmnichannelPathMode, ::File.join(__dir__, "nexmail/esp/types/esp_add_omnichannel_path_mode")
    end
  end

  module Webhooks
    module Types
      autoload :CreateWebhookEnabledEventsItem, ::File.join(__dir__, "nexmail/webhooks/types/create_webhook_enabled_events_item")
      autoload :UpdateWebhookEnabledEventsItem, ::File.join(__dir__, "nexmail/webhooks/types/update_webhook_enabled_events_item")
      autoload :UpdateWebhookStatus, ::File.join(__dir__, "nexmail/webhooks/types/update_webhook_status")
      autoload :SendTestDeliveryEventType, ::File.join(__dir__, "nexmail/webhooks/types/send_test_delivery_event_type")
    end
  end

  module Types
    autoload :CampaignAudiencePath, ::File.join(__dir__, "nexmail/types/campaign_audience_path")
    autoload :OmnichannelDraftPath, ::File.join(__dir__, "nexmail/types/omnichannel_draft_path")
    autoload :OmnichannelDraft, ::File.join(__dir__, "nexmail/types/omnichannel_draft")
    autoload :OmnichannelDraftListResponse, ::File.join(__dir__, "nexmail/types/omnichannel_draft_list_response")
    autoload :AddOmnichannelPathResponse, ::File.join(__dir__, "nexmail/types/add_omnichannel_path_response")
    autoload :BrandSender, ::File.join(__dir__, "nexmail/types/brand_sender")
    autoload :BrandSenderListResponse, ::File.join(__dir__, "nexmail/types/brand_sender_list_response")
    autoload :BrandSummaryExtractionStatus, ::File.join(__dir__, "nexmail/types/brand_summary_extraction_status")
    autoload :BrandSummary, ::File.join(__dir__, "nexmail/types/brand_summary")
    autoload :BrandList, ::File.join(__dir__, "nexmail/types/brand_list")
    autoload :BrandPlan, ::File.join(__dir__, "nexmail/types/brand_plan")
    autoload :BrandProfileInput, ::File.join(__dir__, "nexmail/types/brand_profile_input")
    autoload :BrandColor, ::File.join(__dir__, "nexmail/types/brand_color")
    autoload :BrandFont, ::File.join(__dir__, "nexmail/types/brand_font")
    autoload :BrandNavLink, ::File.join(__dir__, "nexmail/types/brand_nav_link")
    autoload :BrandExtractionStatus, ::File.join(__dir__, "nexmail/types/brand_extraction_status")
    autoload :Brand, ::File.join(__dir__, "nexmail/types/brand")
    autoload :CreateBrandResponse, ::File.join(__dir__, "nexmail/types/create_brand_response")
    autoload :BrandResponse, ::File.join(__dir__, "nexmail/types/brand_response")
    autoload :BrandExtraction, ::File.join(__dir__, "nexmail/types/brand_extraction")
    autoload :KnowledgeEntryType, ::File.join(__dir__, "nexmail/types/knowledge_entry_type")
    autoload :KnowledgeEntryStatus, ::File.join(__dir__, "nexmail/types/knowledge_entry_status")
    autoload :KnowledgeEntry, ::File.join(__dir__, "nexmail/types/knowledge_entry")
    autoload :KnowledgeEntryList, ::File.join(__dir__, "nexmail/types/knowledge_entry_list")
    autoload :KnowledgeEntryResponse, ::File.join(__dir__, "nexmail/types/knowledge_entry_response")
    autoload :DeletedKnowledgeEntryResponse, ::File.join(__dir__, "nexmail/types/deleted_knowledge_entry_response")
    autoload :ProductImage, ::File.join(__dir__, "nexmail/types/product_image")
    autoload :ProductVariant, ::File.join(__dir__, "nexmail/types/product_variant")
    autoload :Product, ::File.join(__dir__, "nexmail/types/product")
    autoload :ProductList, ::File.join(__dir__, "nexmail/types/product_list")
    autoload :ProductResponse, ::File.join(__dir__, "nexmail/types/product_response")
    autoload :ProductVariantInput, ::File.join(__dir__, "nexmail/types/product_variant_input")
    autoload :ProductInput, ::File.join(__dir__, "nexmail/types/product_input")
    autoload :BulkProductResultStatus, ::File.join(__dir__, "nexmail/types/bulk_product_result_status")
    autoload :BulkProductResult, ::File.join(__dir__, "nexmail/types/bulk_product_result")
    autoload :BulkProductUpsertResponse, ::File.join(__dir__, "nexmail/types/bulk_product_upsert_response")
    autoload :DeletedProductResponse, ::File.join(__dir__, "nexmail/types/deleted_product_response")
    autoload :TemplateSummary, ::File.join(__dir__, "nexmail/types/template_summary")
    autoload :TemplateList, ::File.join(__dir__, "nexmail/types/template_list")
    autoload :TemplateWarningCode, ::File.join(__dir__, "nexmail/types/template_warning_code")
    autoload :TemplateWarning, ::File.join(__dir__, "nexmail/types/template_warning")
    autoload :TemplateStatus, ::File.join(__dir__, "nexmail/types/template_status")
    autoload :TemplateErrorCode, ::File.join(__dir__, "nexmail/types/template_error_code")
    autoload :Template, ::File.join(__dir__, "nexmail/types/template")
    autoload :TemplateResponse, ::File.join(__dir__, "nexmail/types/template_response")
    autoload :PreflightSummary, ::File.join(__dir__, "nexmail/types/preflight_summary")
    autoload :PreflightFindingSeverity, ::File.join(__dir__, "nexmail/types/preflight_finding_severity")
    autoload :PreflightFinding, ::File.join(__dir__, "nexmail/types/preflight_finding")
    autoload :PreflightResultStatus, ::File.join(__dir__, "nexmail/types/preflight_result_status")
    autoload :PreflightResult, ::File.join(__dir__, "nexmail/types/preflight_result")
    autoload :PreflightResponse, ::File.join(__dir__, "nexmail/types/preflight_response")
    autoload :GenerationStartedStatus, ::File.join(__dir__, "nexmail/types/generation_started_status")
    autoload :GenerationStarted, ::File.join(__dir__, "nexmail/types/generation_started")
    autoload :GenerationStartedResponse, ::File.join(__dir__, "nexmail/types/generation_started_response")
    autoload :DeletedTemplateResponse, ::File.join(__dir__, "nexmail/types/deleted_template_response")
    autoload :TicketAbTestRequestAxis, ::File.join(__dir__, "nexmail/types/ticket_ab_test_request_axis")
    autoload :TicketAbTestRequest, ::File.join(__dir__, "nexmail/types/ticket_ab_test_request")
    autoload :TicketCreatedType, ::File.join(__dir__, "nexmail/types/ticket_created_type")
    autoload :TicketCreatedStatus, ::File.join(__dir__, "nexmail/types/ticket_created_status")
    autoload :TicketCreated, ::File.join(__dir__, "nexmail/types/ticket_created")
    autoload :TicketCreatedResponse, ::File.join(__dir__, "nexmail/types/ticket_created_response")
    autoload :TicketAbTestVariantB, ::File.join(__dir__, "nexmail/types/ticket_ab_test_variant_b")
    autoload :TicketAbTestWinner, ::File.join(__dir__, "nexmail/types/ticket_ab_test_winner")
    autoload :TicketAbTestResultArm, ::File.join(__dir__, "nexmail/types/ticket_ab_test_result_arm")
    autoload :TicketAbTestResultStatus, ::File.join(__dir__, "nexmail/types/ticket_ab_test_result_status")
    autoload :TicketAbTestResultDecidedBy, ::File.join(__dir__, "nexmail/types/ticket_ab_test_result_decided_by")
    autoload :TicketAbTestResult, ::File.join(__dir__, "nexmail/types/ticket_ab_test_result")
    autoload :TicketAbTestAxis, ::File.join(__dir__, "nexmail/types/ticket_ab_test_axis")
    autoload :TicketAbTest, ::File.join(__dir__, "nexmail/types/ticket_ab_test")
    autoload :TicketVariant, ::File.join(__dir__, "nexmail/types/ticket_variant")
    autoload :TicketType, ::File.join(__dir__, "nexmail/types/ticket_type")
    autoload :TicketStatus, ::File.join(__dir__, "nexmail/types/ticket_status")
    autoload :TicketSectionCategory, ::File.join(__dir__, "nexmail/types/ticket_section_category")
    autoload :Ticket, ::File.join(__dir__, "nexmail/types/ticket")
    autoload :TicketList, ::File.join(__dir__, "nexmail/types/ticket_list")
    autoload :TicketResponse, ::File.join(__dir__, "nexmail/types/ticket_response")
    autoload :MediaAsset, ::File.join(__dir__, "nexmail/types/media_asset")
    autoload :MediaList, ::File.join(__dir__, "nexmail/types/media_list")
    autoload :MediaResponse, ::File.join(__dir__, "nexmail/types/media_response")
    autoload :EspProvider, ::File.join(__dir__, "nexmail/types/esp_provider")
    autoload :EspIntegrations, ::File.join(__dir__, "nexmail/types/esp_integrations")
    autoload :EspIntegrationsResponse, ::File.join(__dir__, "nexmail/types/esp_integrations_response")
    autoload :EspAudience, ::File.join(__dir__, "nexmail/types/esp_audience")
    autoload :EspAudiences, ::File.join(__dir__, "nexmail/types/esp_audiences")
    autoload :EspAudiencesResponse, ::File.join(__dir__, "nexmail/types/esp_audiences_response")
    autoload :EspExportRecord, ::File.join(__dir__, "nexmail/types/esp_export_record")
    autoload :EspExportList, ::File.join(__dir__, "nexmail/types/esp_export_list")
    autoload :EspExportResult, ::File.join(__dir__, "nexmail/types/esp_export_result")
    autoload :EspExportResponse, ::File.join(__dir__, "nexmail/types/esp_export_response")
    autoload :EspCampaignResult, ::File.join(__dir__, "nexmail/types/esp_campaign_result")
    autoload :EspCampaignResponse, ::File.join(__dir__, "nexmail/types/esp_campaign_response")
    autoload :EspSendersResponse, ::File.join(__dir__, "nexmail/types/esp_senders_response")
    autoload :EspOmnichannelDraftsResponse, ::File.join(__dir__, "nexmail/types/esp_omnichannel_drafts_response")
    autoload :EspAddOmnichannelPathResponse, ::File.join(__dir__, "nexmail/types/esp_add_omnichannel_path_response")
    autoload :WebhookEventEnvelopeType, ::File.join(__dir__, "nexmail/types/webhook_event_envelope_type")
    autoload :WebhookEventEnvelope, ::File.join(__dir__, "nexmail/types/webhook_event_envelope")
    autoload :WebhookTicketEventDataType, ::File.join(__dir__, "nexmail/types/webhook_ticket_event_data_type")
    autoload :WebhookTicketEventDataStatus, ::File.join(__dir__, "nexmail/types/webhook_ticket_event_data_status")
    autoload :WebhookTicketEventDataPreviousStatus, ::File.join(__dir__, "nexmail/types/webhook_ticket_event_data_previous_status")
    autoload :WebhookTicketEventData, ::File.join(__dir__, "nexmail/types/webhook_ticket_event_data")
    autoload :WebhookTicketEventType, ::File.join(__dir__, "nexmail/types/webhook_ticket_event_type")
    autoload :WebhookTicketEvent, ::File.join(__dir__, "nexmail/types/webhook_ticket_event")
    autoload :WebhookEndpointEnabledEventsItem, ::File.join(__dir__, "nexmail/types/webhook_endpoint_enabled_events_item")
    autoload :WebhookEndpointStatus, ::File.join(__dir__, "nexmail/types/webhook_endpoint_status")
    autoload :WebhookEndpoint, ::File.join(__dir__, "nexmail/types/webhook_endpoint")
    autoload :WebhookEndpointList, ::File.join(__dir__, "nexmail/types/webhook_endpoint_list")
    autoload :WebhookEndpointWithSecretEnabledEventsItem, ::File.join(__dir__, "nexmail/types/webhook_endpoint_with_secret_enabled_events_item")
    autoload :WebhookEndpointWithSecretStatus, ::File.join(__dir__, "nexmail/types/webhook_endpoint_with_secret_status")
    autoload :WebhookEndpointWithSecret, ::File.join(__dir__, "nexmail/types/webhook_endpoint_with_secret")
    autoload :WebhookEndpointWithSecretResponse, ::File.join(__dir__, "nexmail/types/webhook_endpoint_with_secret_response")
    autoload :WebhookEndpointResponse, ::File.join(__dir__, "nexmail/types/webhook_endpoint_response")
    autoload :DeletedWebhookResponse, ::File.join(__dir__, "nexmail/types/deleted_webhook_response")
    autoload :WebhookDeliveryStatus, ::File.join(__dir__, "nexmail/types/webhook_delivery_status")
    autoload :WebhookDelivery, ::File.join(__dir__, "nexmail/types/webhook_delivery")
    autoload :WebhookDeliveryList, ::File.join(__dir__, "nexmail/types/webhook_delivery_list")
    autoload :SendTestDeliveryResponse, ::File.join(__dir__, "nexmail/types/send_test_delivery_response")
    autoload :UserBatchItem, ::File.join(__dir__, "nexmail/types/user_batch_item")
    autoload :UserProblem, ::File.join(__dir__, "nexmail/types/user_problem")
    autoload :UserBatchResult, ::File.join(__dir__, "nexmail/types/user_batch_result")
    autoload :UsersBatchResult, ::File.join(__dir__, "nexmail/types/users_batch_result")
    autoload :UsersBatchResponse, ::File.join(__dir__, "nexmail/types/users_batch_response")
    autoload :SavedUser, ::File.join(__dir__, "nexmail/types/saved_user")
    autoload :SavedUserResponse, ::File.join(__dir__, "nexmail/types/saved_user_response")
    autoload :UserDevicePlatform, ::File.join(__dir__, "nexmail/types/user_device_platform")
    autoload :UserDevicePermission, ::File.join(__dir__, "nexmail/types/user_device_permission")
    autoload :UserDevice, ::File.join(__dir__, "nexmail/types/user_device")
    autoload :User, ::File.join(__dir__, "nexmail/types/user")
    autoload :UserResponse, ::File.join(__dir__, "nexmail/types/user_response")
    autoload :PrivacyRequestStatus, ::File.join(__dir__, "nexmail/types/privacy_request_status")
    autoload :PrivacyRequest, ::File.join(__dir__, "nexmail/types/privacy_request")
    autoload :PrivacyRequestResponse, ::File.join(__dir__, "nexmail/types/privacy_request_response")
    autoload :ProfileConsentState, ::File.join(__dir__, "nexmail/types/profile_consent_state")
    autoload :SuppressionReason, ::File.join(__dir__, "nexmail/types/suppression_reason")
    autoload :SuppressionScope, ::File.join(__dir__, "nexmail/types/suppression_scope")
    autoload :ProfileSuppression, ::File.join(__dir__, "nexmail/types/profile_suppression")
    autoload :MemberStatus, ::File.join(__dir__, "nexmail/types/member_status")
    autoload :ProfileListMembership, ::File.join(__dir__, "nexmail/types/profile_list_membership")
    autoload :ProfileDetail, ::File.join(__dir__, "nexmail/types/profile_detail")
    autoload :Profiles, ::File.join(__dir__, "nexmail/types/profiles")
    autoload :ProfilesResponse, ::File.join(__dir__, "nexmail/types/profiles_response")
    autoload :ProfileDetailResponse, ::File.join(__dir__, "nexmail/types/profile_detail_response")
    autoload :ProfileConsentChange, ::File.join(__dir__, "nexmail/types/profile_consent_change")
    autoload :ProfileUnsubscribeStatus, ::File.join(__dir__, "nexmail/types/profile_unsubscribe_status")
    autoload :ProfileUnsubscribeResult, ::File.join(__dir__, "nexmail/types/profile_unsubscribe_result")
    autoload :ProfileUnsubscribeResponse, ::File.join(__dir__, "nexmail/types/profile_unsubscribe_response")
    autoload :SuppressStatus, ::File.join(__dir__, "nexmail/types/suppress_status")
    autoload :ProfileSuppressResult, ::File.join(__dir__, "nexmail/types/profile_suppress_result")
    autoload :ProfileSuppressResponse, ::File.join(__dir__, "nexmail/types/profile_suppress_response")
    autoload :ProfileResult, ::File.join(__dir__, "nexmail/types/profile_result")
    autoload :ProfileResponse, ::File.join(__dir__, "nexmail/types/profile_response")
    autoload :ProfilePropertiesResult, ::File.join(__dir__, "nexmail/types/profile_properties_result")
    autoload :ProfilePropertiesResponse, ::File.join(__dir__, "nexmail/types/profile_properties_response")
    autoload :SubscriberList, ::File.join(__dir__, "nexmail/types/subscriber_list")
    autoload :CreateListResult, ::File.join(__dir__, "nexmail/types/create_list_result")
    autoload :CreateListResponse, ::File.join(__dir__, "nexmail/types/create_list_response")
    autoload :Lists, ::File.join(__dir__, "nexmail/types/lists")
    autoload :ListsResponse, ::File.join(__dir__, "nexmail/types/lists_response")
    autoload :Consent, ::File.join(__dir__, "nexmail/types/consent")
    autoload :SubscribeStatus, ::File.join(__dir__, "nexmail/types/subscribe_status")
    autoload :SubscribeResult, ::File.join(__dir__, "nexmail/types/subscribe_result")
    autoload :SubscribeResponse, ::File.join(__dir__, "nexmail/types/subscribe_response")
    autoload :BulkSubscribeProfile, ::File.join(__dir__, "nexmail/types/bulk_subscribe_profile")
    autoload :BulkSubscribeStatus, ::File.join(__dir__, "nexmail/types/bulk_subscribe_status")
    autoload :BulkSubscribeError, ::File.join(__dir__, "nexmail/types/bulk_subscribe_error")
    autoload :BulkSubscribeResultItem, ::File.join(__dir__, "nexmail/types/bulk_subscribe_result_item")
    autoload :BulkSubscribeResult, ::File.join(__dir__, "nexmail/types/bulk_subscribe_result")
    autoload :BulkSubscribeResponse, ::File.join(__dir__, "nexmail/types/bulk_subscribe_response")
    autoload :ListMember, ::File.join(__dir__, "nexmail/types/list_member")
    autoload :ListMembers, ::File.join(__dir__, "nexmail/types/list_members")
    autoload :ListMembersResponse, ::File.join(__dir__, "nexmail/types/list_members_response")
    autoload :UnsubscribeStatus, ::File.join(__dir__, "nexmail/types/unsubscribe_status")
    autoload :UnsubscribeResult, ::File.join(__dir__, "nexmail/types/unsubscribe_result")
    autoload :UnsubscribeResponse, ::File.join(__dir__, "nexmail/types/unsubscribe_response")
    autoload :EventProfile, ::File.join(__dir__, "nexmail/types/event_profile")
    autoload :EventResult, ::File.join(__dir__, "nexmail/types/event_result")
    autoload :EventResponse, ::File.join(__dir__, "nexmail/types/event_response")
    autoload :OnsiteSubscribe, ::File.join(__dir__, "nexmail/types/onsite_subscribe")
    autoload :SendingDNSRecordType, ::File.join(__dir__, "nexmail/types/sending_dns_record_type")
    autoload :SendingDNSRecordPurpose, ::File.join(__dir__, "nexmail/types/sending_dns_record_purpose")
    autoload :SendingDNSRecordStatus, ::File.join(__dir__, "nexmail/types/sending_dns_record_status")
    autoload :SendingDNSRecord, ::File.join(__dir__, "nexmail/types/sending_dns_record")
    autoload :SendingDmarcStatus, ::File.join(__dir__, "nexmail/types/sending_dmarc_status")
    autoload :SendingDmarc, ::File.join(__dir__, "nexmail/types/sending_dmarc")
    autoload :SendingDomainStatus, ::File.join(__dir__, "nexmail/types/sending_domain_status")
    autoload :SendingDomainSendingState, ::File.join(__dir__, "nexmail/types/sending_domain_sending_state")
    autoload :SendingDomain, ::File.join(__dir__, "nexmail/types/sending_domain")
    autoload :SendingDomainState, ::File.join(__dir__, "nexmail/types/sending_domain_state")
    autoload :SendingDomainResponse, ::File.join(__dir__, "nexmail/types/sending_domain_response")
    autoload :ClickTrackingRecordType, ::File.join(__dir__, "nexmail/types/click_tracking_record_type")
    autoload :ClickTrackingRecord, ::File.join(__dir__, "nexmail/types/click_tracking_record")
    autoload :ClickTrackingProgress, ::File.join(__dir__, "nexmail/types/click_tracking_progress")
    autoload :ClickTrackingDomainStatus, ::File.join(__dir__, "nexmail/types/click_tracking_domain_status")
    autoload :ClickTrackingDomainProblem, ::File.join(__dir__, "nexmail/types/click_tracking_domain_problem")
    autoload :ClickTrackingDomain, ::File.join(__dir__, "nexmail/types/click_tracking_domain")
    autoload :ClickTrackingState, ::File.join(__dir__, "nexmail/types/click_tracking_state")
    autoload :ClickTrackingStateResponse, ::File.join(__dir__, "nexmail/types/click_tracking_state_response")
    autoload :ClickTrackingDomainResult, ::File.join(__dir__, "nexmail/types/click_tracking_domain_result")
    autoload :ClickTrackingDomainResponse, ::File.join(__dir__, "nexmail/types/click_tracking_domain_response")
    autoload :OnsiteTraits, ::File.join(__dir__, "nexmail/types/onsite_traits")
    autoload :OnsiteMessageType, ::File.join(__dir__, "nexmail/types/onsite_message_type")
    autoload :OnsiteMessageVia, ::File.join(__dir__, "nexmail/types/onsite_message_via")
    autoload :OnsiteMessage, ::File.join(__dir__, "nexmail/types/onsite_message")
    autoload :OnsiteBatch, ::File.join(__dir__, "nexmail/types/onsite_batch")
    autoload :OnsiteRejectedMessage, ::File.join(__dir__, "nexmail/types/onsite_rejected_message")
    autoload :OnsiteIngestResultDropped, ::File.join(__dir__, "nexmail/types/onsite_ingest_result_dropped")
    autoload :OnsiteIngestResult, ::File.join(__dir__, "nexmail/types/onsite_ingest_result")
    autoload :OnsiteIngestResponse, ::File.join(__dir__, "nexmail/types/onsite_ingest_response")
    autoload :MessageTo, ::File.join(__dir__, "nexmail/types/message_to")
    autoload :MessagePushBadgeOne, ::File.join(__dir__, "nexmail/types/message_push_badge_one")
    autoload :MessagePushBadge, ::File.join(__dir__, "nexmail/types/message_push_badge")
    autoload :MessagePush, ::File.join(__dir__, "nexmail/types/message_push")
    autoload :MessageEmail, ::File.join(__dir__, "nexmail/types/message_email")
    autoload :SendMessageTo, ::File.join(__dir__, "nexmail/types/send_message_to")
    autoload :SendMessageDeliver, ::File.join(__dir__, "nexmail/types/send_message_deliver")
    autoload :SendMessage, ::File.join(__dir__, "nexmail/types/send_message")
    autoload :MessageError, ::File.join(__dir__, "nexmail/types/message_error")
    autoload :AcceptedMessageChannel, ::File.join(__dir__, "nexmail/types/accepted_message_channel")
    autoload :AcceptedMessageStatus, ::File.join(__dir__, "nexmail/types/accepted_message_status")
    autoload :AcceptedMessage, ::File.join(__dir__, "nexmail/types/accepted_message")
    autoload :AcceptedSend, ::File.join(__dir__, "nexmail/types/accepted_send")
    autoload :AcceptedSendResponse, ::File.join(__dir__, "nexmail/types/accepted_send_response")
    autoload :AcceptedSends, ::File.join(__dir__, "nexmail/types/accepted_sends")
    autoload :AcceptedSendsResponse, ::File.join(__dir__, "nexmail/types/accepted_sends_response")
    autoload :PushEstimate, ::File.join(__dir__, "nexmail/types/push_estimate")
    autoload :EmailEstimate, ::File.join(__dir__, "nexmail/types/email_estimate")
    autoload :EstimateChannels, ::File.join(__dir__, "nexmail/types/estimate_channels")
    autoload :SendEstimate, ::File.join(__dir__, "nexmail/types/send_estimate")
    autoload :SendEstimateResponse, ::File.join(__dir__, "nexmail/types/send_estimate_response")
    autoload :MessageDevicePlatform, ::File.join(__dir__, "nexmail/types/message_device_platform")
    autoload :MessageDeviceStatus, ::File.join(__dir__, "nexmail/types/message_device_status")
    autoload :MessageDevice, ::File.join(__dir__, "nexmail/types/message_device")
    autoload :MessageChannel, ::File.join(__dir__, "nexmail/types/message_channel")
    autoload :MessageStatus, ::File.join(__dir__, "nexmail/types/message_status")
    autoload :Message, ::File.join(__dir__, "nexmail/types/message")
    autoload :MessageResponse, ::File.join(__dir__, "nexmail/types/message_response")
    autoload :PushTotals, ::File.join(__dir__, "nexmail/types/push_totals")
    autoload :EmailTotals, ::File.join(__dir__, "nexmail/types/email_totals")
    autoload :SendChannels, ::File.join(__dir__, "nexmail/types/send_channels")
    autoload :SendTotals, ::File.join(__dir__, "nexmail/types/send_totals")
    autoload :SendTotalsResponse, ::File.join(__dir__, "nexmail/types/send_totals_response")
  end
end
