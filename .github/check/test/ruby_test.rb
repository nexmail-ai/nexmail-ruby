require "nexmail"; require "json"; require "net/http"
def check(ok, what) = ok || abort("FAILED: #{what}")
mock = URI(ENV.fetch("MOCK"))
# The SDK allows plain HTTP to localhost only, so give the mock a localhost address in here.
door = TCPServer.new("127.0.0.1", 0); base = "http://127.0.0.1:#{door.addr[1]}"
Thread.new { loop { a = door.accept; b = TCPSocket.new(mock.host, mock.port); [[a, b], [b, a]].each { |x, y| Thread.new { IO.copy_stream(x, y) rescue nil; y.close_write rescue nil } } } }
nx = Nexmail::Client.new(base_url: base, token: "nxm_test"); o = { additional_headers: { "X-Run" => "ruby" } }
ids = nx.brands.list(limit: 50, request_options: o).map(&:id); check(ids.size == 120 && ids.uniq.size == 120, "paging #{ids.size}")
check(nx.brands.list(request_options: o).to_a.size == 120, "default paging")
msg = { to: { email: "a@example.com" }, email: { subject: "Hi", text: "Hello" } }
check(nx.messages.send_(client_id: "ok", idempotency_key: "k1", request_options: o, **msg).data.id == "s1", "send")
status = ->(&f) { begin; f.call; nil; rescue Nexmail::Errors::ResponseError => e; e.code; end }
check(status.call { nx.messages.send_(client_id: "down", request_options: o, **msg) } == 503, "error")
check(nx.brands.get(client_id: "flaky", request_options: o).data.id == "b0", "retry")
check(status.call { nx.brands.get(client_id: "none", request_options: o) } == 404, "404")
log = JSON.parse(Net::HTTP.get(URI("#{base}/_log?run=ruby"))); at = ->(p) { log.select { |l| l["path"].end_with?(p) } }
check(at["/down/messages"].size == 1, "POST was repeated"); check(at["/flaky"].size == 2, "GET not retried once")
sent = at["/ok/messages"][0]; check(sent["key"] == "k1" && JSON.parse(sent["body"], symbolize_names: true) == msg, "body #{sent["body"]}")
check(status.call { nx.users.get(client_id: "ok", user_id: "a/b ?c", request_options: o) } == 404, "user")
last = JSON.parse(Net::HTTP.get(URI("#{base}/_log?run=ruby"))).last; check(last["path"].end_with?("/ok/users/a%2Fb%20%3Fc"), "ID not escaped: #{last["path"]}")
require "nexmail/webhook"; w = JSON.parse(Net::HTTP.get(URI("#{base}/_webhook")))
check(Nexmail::Webhook.verify(w["body"], w["good"], "whsec_test")["data"]["to"] == "Zoë ☕", "webhook")
[[w["body"] + " ", w["good"], "whsec_test"], [w["body"], w["old"], "whsec_test"], [w["body"], w["good"], "whsec_no"], [w["body"], nil, "whsec_test"], [w["body"], w["good"], ""]].each do |c|
  Nexmail::Webhook.verify(*c); abort "accepted a bad webhook"
rescue Nexmail::Webhook::SignatureError
end
check(status.call { Nexmail::Client.new(token: "nxm_invalid").brands.list.to_a } == 401, "the real API")
puts "ruby ok"
