class JwtService
  SECRET = Rails.application.secret_key_base
  EXPIRATION = 24.hours.from_now

  def self.encode(payload)
    payload = payload.merge(exp: EXPIRATION.to_i)
    JWT.encode(payload, SECRET, "HS256")
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET, true, algorithm: "HS256")
    HashWithIndifferentAccess.new(decoded.first)
  rescue JWT::DecodeError, JWT::ExpiredSignature
    nil
  end
end
