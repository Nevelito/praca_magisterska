Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
     ENV.fetch("GOOGLE_CLIENT_ID"),
     ENV.fetch("GOOGLE_CLIENT_SECRET"),
     {
       scope: "email, profile, https://www.googleapis.com/auth/calendar.readonly", # data we need for sending reminders
       access_type: "offline", # for refresh token
       prompt: "consent"
     }
end
