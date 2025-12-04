class User < ApplicationRecord
  # ... (inne relacje, walidacje)

  def self.find_or_create_from_omniauth(auth)
    user = find_or_initialize_by(uid: auth.uid)
    user.email = auth.info.email
    user.name = auth.info.name
    user.google_access_token = auth.credentials.token
    user.token_expires_at = Time.at(auth.credentials.expires_at)
    user.google_refresh_token = auth.credentials.refresh_token if auth.credentials.refresh_token.present?

    user.save!
    user
  end
end
