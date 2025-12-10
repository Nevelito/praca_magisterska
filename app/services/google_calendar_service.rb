require "google/apis/calendar_v3"

class GoogleCalendarService
  def initialize(user)
    @user = user
    @service = Google::Apis::CalendarV3::CalendarService.new
    @service.client_options.application_name = "Praca magisterska"

    authorize!
  end

  def list_events(calendar_id = "primary", max_results = 10)
    events = @service.list_events(
      calendar_id,
      max_results: max_results,
      single_events: true,
      order_by: "startTime",
      time_min: Time.now.iso8601 # Pobierz tylko przyszłe wydarzenia
    )
    events.items # Zwraca listę wydarzeń
  rescue Google::Apis::AuthorizationError
    puts "Błąd autoryzacji. Token wygasł i nie udało się go odświeżyć."
    nil
  end

  def get_event(event_id, calendar_id = "primary")
    @service.get_event(calendar_id, event_id)
  rescue Google::Apis::ClientError => e
    Rails.logger.error "Błąd pobierania wydarzenia #{event_id}: #{e.message}"
    nil
  end

  private

  def authorize!
    authorizer = Google::Auth::UserRefreshCredentials.new(
      client_id: ENV["GOOGLE_CLIENT_ID"],
      client_secret: ENV["GOOGLE_CLIENT_SECRET"],
      scope: [ "https://www.googleapis.com/auth/calendar.readonly" ],
      access_token: @user.google_access_token,
      refresh_token: @user.google_refresh_token,
      expires_at: @user.token_expires_at
    )

    if authorizer.expired? && @user.google_refresh_token
      authorizer.fetch_access_token!
      @user.update(
        google_access_token: authorizer.access_token,
        token_expires_at: authorizer.expires_at,
        )
    end

    @service.authorization = authorizer
  end
end
