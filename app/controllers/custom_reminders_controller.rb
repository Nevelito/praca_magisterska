class CustomRemindersController < ApplicationController
  before_action :authenticate_user!

  def index
    @reminders = current_user.custom_reminders.where("event_start_time >= ?", Time.current).order(event_start_time: :asc)
  end

  def new
    google_id = params[:event_google_id]

    unless google_id.present?
      redirect_to events_path, alert: t("controllers.custom_reminders.alerts.no_event_set") and return
    end

    google_event = GoogleCalendarService.new(current_user).get_event(google_id)

    unless google_event
      redirect_to events_path, alert: t("controllers.custom_reminders.alerts.no_event_found") and return
    end

    @reminder = current_user.custom_reminders.new(event_google_id: google_id)
    @event_summary = google_event.summary
    @event_start_time = google_event.start.date_time || google_event.start.date.to_time
    @event_location = google_event.location

    @reminder.reminder_time_offset = current_user.default_reminder_time || 15
  end

  def create
    @reminder = current_user.custom_reminders.build(custom_reminder_params)
    target_time = @reminder.event_start_time - @reminder.reminder_time_offset.minutes
    if target_time < Time.current
      @reminder.errors.add(:reminder_time_offset, t("controllers.custom_reminders.errors.time_passed"))
      handle_validation_error and return
    end

    if @reminder.save
      ReminderJob.set(wait_until: target_time).perform_later(@reminder.id)
      redirect_to custom_reminders_path, notice: t("controllers.custom_reminders.notice.correct_create"), status: :see_other
    else
      handle_validation_error
    end
  end

  # DELETE /reminders/:id
  def destroy
    @reminder = current_user.custom_reminders.find(params[:id])
    if @reminder.destroy
      redirect_to custom_reminders_path, notice: t("controllers.custom_reminders.notice.correct_delete")
    else
      redirect_to custom_reminders_path, alert: t("controllers.custom_reminders.alerts.cannot_delete_reminder")
    end
  end

  private

  def handle_validation_error
    @event_summary = @reminder.event_summary
    @event_start_time = @reminder.event_start_time

    render :new, status: :unprocessable_entity
  end

  def custom_reminder_params
    params.require(:custom_reminder).permit(
      :event_google_id,
      :event_summary,
      :event_start_time,
      :reminder_time_offset,
      :send_sms,
      :send_email
    )
  end
end
