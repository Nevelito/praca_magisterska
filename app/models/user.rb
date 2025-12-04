class User < ApplicationRecord
  require 'google/apis/calendar_v3'
  require 'googleauth'

  has_many :custom_reminders

  # ... (inne relacje, walidacje)

  def google_calendar_client
    refresh_google_token!
    service = Google::Apis::CalendarV3::CalendarService.new
    credentials = Google::Auth::UserRefreshCredentials.new(
      access_token: google_access_token,
      refresh_token: google_refresh_token,
      expires_at: token_expires_at,
      client_id: ENV.fetch("GOOGLE_CLIENT_ID"),
      client_secret: ENV.fetch("GOOGLE_CLIENT_SECRET"),
      scope: ['https://www.googleapis.com/auth/calendar.readonly']
    )

    service.authorization = credentials # Setting service credentials

    return service
  end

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

  private

  def refresh_google_token!
    return if token_expires_at.present? && token_expires_at > 5.minutes.from_now

    if google_refresh_token.blank?
      Rails.logger.error "Brak refresh tokenu dla użytkownika ID: #{id}. Wymagana ponowna autoryzacja."
      raise "Wymagana ponowna autoryzacja Google."
    end

    client_id = Google::Auth::ClientId.new(
      ENV.fetch("GOOGLE_CLIENT_ID"),
      ENV.fetch("GOOGLE_CLIENT_SECRET")
    )

    authenticator = Google::Auth::UserRefreshCredentials.new(
      client_id: client_id,
      refresh_token: google_refresh_token,
      scope: ['https://www.googleapis.com/auth/calendar.readonly']
    )

    authenticator.fetch_access_token!

    update!(
      google_access_token: authenticator.access_token,
      token_expires_at: authenticator.expires_at,
      google_refresh_token: authenticator.refresh_token || google_refresh_token
    )

    Rails.logger.info "Token Google odświeżony pomyślnie dla użytkownika ID: #{id}"
  rescue StandardError => e
    Rails.logger.error "Błąd odświeżania tokenu dla użytkownika ID: #{id}: #{e.message}"
    raise "Nie można odświeżyć tokenu Google: #{e.message}"
  end
end
