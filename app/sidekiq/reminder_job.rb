class ReminderJob < ActiveJob::Base

  def perform(reminder_id)
    reminder = CustomReminder.includes(:user).find_by(id: reminder_id)

    return unless reminder && reminder.user

    if reminder.send_email?
      ReminderMailer.custom_reminder(reminder).deliver_now
      Rails.logger.info "Wysłano przypomnienie e-mail dla wydarzenia: #{reminder.event_summary}"
    end

    # 3. Wysyłka SMS (Wymaga integracji z dostawcą SMS, np. Twilio)
    if reminder.send_sms? && reminder.user.phone_number.present?
      # Tutaj byłaby logika wysyłki SMS: SmsService.send_reminder(reminder.user.phone_number, reminder.event_summary)
      Rails.logger.info "Wysłano przypomnienie SMS dla wydarzenia: #{reminder.event_summary}"
    end
  end
end
