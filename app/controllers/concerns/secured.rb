# app/controllers/concerns/secured.rb
require "net/http"

module Secured
  extend ActiveSupport::Concern

  included do
    before_action :authorize_request
    attr_reader :current_user
  end

  private

  def authorize_request
    token = request.headers["Authorization"]&.split&.last
    return render json: { error: "Missing token" }, status: :unauthorized unless token

    payload = decode_token(token)
    @current_user = find_or_create_user_from_payload(payload)
  rescue JWT::DecodeError => e
    render json: { error: "Invalid token: #{e.message}" }, status: :unauthorized
  rescue => e
    render json: { error: e.message }, status: :unauthorized
  end

  def decode_token(token)
    jwks_hash = fetch_jwks
    decoded_token, = JWT.decode(
      token,
      nil,
      true,
      {
        algorithms: [ "RS256" ],
        jwks: jwks_hash,
        verify_aud: true,
        iss: "https://#{ENV['AUTH0_DOMAIN']}/",
        verify_iss: true
      }
    )
    decoded_token
  end

  def fetch_jwks
    Rails.cache.fetch("jwks_keys", expires_in: 10.minutes) do
      uri = URI("https://#{ENV['AUTH0_DOMAIN']}/.well-known/jwks.json")
      response = Net::HTTP.get(uri)
      JSON.parse(response)
    end
  end

  def find_or_create_user_from_payload(payload)
    User.find_by!(auth0_id: payload["sub"])
  end
end
