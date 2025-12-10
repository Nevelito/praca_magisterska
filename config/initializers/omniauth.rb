Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
           ENV.fetch("GOOGLE_CLIENT_ID"),
           ENV.fetch("GOOGLE_CLIENT_SECRET"),
           scope: "email, profile, https://www.googleapis.com/auth/calendar.readonly",
           access_type: "offline",
           prompt: "consent"
end
OmniAuth.config.allowed_request_methods = %i[get]
