class ReminderMailer < ApplicationMailer
  default from: "powiadomienia@newsaveel.com"

  def custom_reminder(custom_reminder)
    @reminder = custom_reminder
    @user = @reminder.user

    reminder_time = @reminder.event_start_time - @reminder.reminder_time_offset.minutes

    mail(to: @user.email,
         subject: "Przypomnienie: #{@reminder.event_summary} - #{reminder_time.strftime('%H:%M')}")
  end
end
