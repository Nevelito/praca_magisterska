class User < ApplicationRecord
  # ... (inne relacje, walidacje)
  has_many :custom_reminders, dependent: :destroy

  def self.find_or_create_from_omniauth(auth)
    user = find_or_initialize_by(uid: auth.uid)
    if user.new_record?
      user.email = auth.info.email
      user.name = auth.info.name
    end
    user.google_access_token = auth.credentials.token
    user.token_expires_at = Time.at(auth.credentials.expires_at)
    if auth.credentials.refresh_token.present?
      user.google_refresh_token = auth.credentials.refresh_token
    end

    user.save!
    user
  end
end
