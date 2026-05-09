class ReminderJob < ActiveJob::Base
  def perform(reminder_id)
    reminder = CustomReminder.includes(:user).find_by(id: reminder_id)

    return unless reminder && reminder.user

    if reminder.send_email?
      ReminderMailer.custom_reminder(reminder).deliver_now
      Rails.logger.info "Wysłano przypomnienie e-mail dla wydarzenia: #{reminder.event_summary}"
    end

    if reminder.send_sms? && reminder.user.phone_number.present?
      SmsService.send(
        to: "+48#{reminder.user.phone_number}",
        body: "Przypomnienie: #{reminder.event_summary}, #{reminder.event_start_time.strftime('%d.%m %H:%M')}. Wiecej informacji znajdziesz w wydarzeniu w Google Calendar."
      )
    end
  end
end
