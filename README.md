# nexmail for Ruby

Generated from the [nexmail API](https://api.nexmail.ai/public/docs). Every method is in [reference.md](reference.md).

```sh
gem install nexmail
```

```ruby
require "nexmail"

nexmail = Nexmail::Client.new # reads NEXMAIL_API_KEY

nexmail.messages.send_( # Ruby already uses "send"
  client_id: "your-brand-id",
  idempotency_key: "receipt-1042",
  to: { email: "ana@example.com" },
  email: { subject: "Your receipt", html: "<p>Thank you!</p>" }
)

nexmail.brands.list.each { |brand| puts brand.name }
```

## Webhooks

A delivery is refused when it is more than five minutes old. The same one can arrive twice, so skip an `id` you have seen.

```ruby
require "nexmail/webhook"

# Raises Nexmail::Webhook::SignatureError if nexmail did not send it.
event = Nexmail::Webhook.verify(request.raw_post, request.headers["NexMail-Signature"], ENV["NEXMAIL_WEBHOOK_SECRET"])
```

## Retries

Reads are retried twice on a timeout, 408, 429 or 5xx. **POSTs are never retried for you**, so a
message cannot go out twice. To repeat one safely, send the same idempotency key again.
