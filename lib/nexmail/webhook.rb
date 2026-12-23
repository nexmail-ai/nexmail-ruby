# frozen_string_literal: true

require "json"
require "openssl"

module Nexmail
  # Checks that a webhook came from nexmail.
  module Webhook
    # The delivery was not signed by nexmail with this secret, or is too old.
    class SignatureError < StandardError; end

    # @param raw_body [String] The body exactly as it arrived, before any JSON parsing
    # @param signature [String, nil] The NexMail-Signature header
    # @param secret [String] The endpoint's signing secret (whsec_...)
    # @param tolerance [Integer] How old a delivery may be, in seconds
    # @return [Hash] The event
    def self.verify(raw_body, signature, secret, tolerance: 300)
      raise SignatureError, "The signing secret is empty" if secret.to_s.empty?

      match = /\At=(\d{1,12}),v1=([0-9a-f]{64})\z/.match(signature.to_s)
      raise SignatureError, "The NexMail-Signature header is missing or malformed" unless match

      expected = OpenSSL::HMAC.hexdigest("SHA256", secret, "#{match[1]}.".b + raw_body.b)
      raise SignatureError, "The signature does not match" unless OpenSSL.fixed_length_secure_compare(expected, match[2])
      raise SignatureError, "The delivery is too old" if (Time.now.to_i - match[1].to_i).abs > tolerance

      JSON.parse(raw_body)
    end
  end
end
