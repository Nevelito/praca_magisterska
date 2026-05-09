class SmsService
  class << self
    def send(to:, body:)
      client.messages.create(
        from: ENV.fetch("TWILIO_FROM"),
        to: to,
        body: body
      )
    rescue Twilio::REST::TwilioError => e
      Rails.logger.error("[SMS ERROR] #{e.message}")
      raise
    end

    private

    def client
      @client ||= Twilio::REST::Client.new(
        ENV.fetch("TWILIO_ACCOUNT_SID"),
        ENV.fetch("TWILIO_AUTH_TOKEN")
      )
    end
  end
end
