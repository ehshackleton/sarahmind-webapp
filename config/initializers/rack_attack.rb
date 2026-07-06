class Rack::Attack
  throttle("contact/ip", limit: 5, period: 1.hour) do |req|
    req.ip if req.path == "/contacto" && req.post?
  end
end
