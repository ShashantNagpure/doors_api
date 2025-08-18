require "jwt"
require "net/http"

module Auth0Authentication
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_request
  end

  def authenticate_request
    token = request.headers["Authorization"]&.split(" ")&.last

    if token.nil?
      return render json: { error: "Missing token" }, status: :unauthorized
    end

    begin
      decoded_token = decode_jwt(token)
      @current_user_email = decoded_token["email"]
    rescue => e
      render json: { error: "Unauthorized", message: e.message }, status: :unauthorized
    end
  end

  private

  def decode_jwt(token)
    jwks_uri = URI("https://#{ENV['AUTH0_DOMAIN']}/.well-known/jwks.json")
    jwks = JSON.parse(Net::HTTP.get(jwks_uri))
    jwk_set = JWT::JWK::Set.new(jwks["keys"])

    JWT.decode(token, nil, true,
      algorithms: [ "RS256" ],
      jwks: jwk_set,
      aud: ENV["AUTH0_AUDIENCE"],
      iss: "https://#{ENV['AUTH0_DOMAIN']}/"
    ).first
  end
end
