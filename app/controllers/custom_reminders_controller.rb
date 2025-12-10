class CustomRemindersController < ApplicationController
  before_action :authenticate_user!

  # GET /reminders
  def index
    # Pobierz wszystkie przypomnienia dla current_user, posortowane chronologicznie
    @reminders = current_user.custom_reminders
                             .where("event_start_time >= ?", Time.current) # Tylko przyszłe wydarzenia
                             .order(event_start_time: :asc)
  end

  def new
    # Upewnij się, że ID wydarzenia jest prawidłowo przekazywane, np. w params[:event_google_id]
    google_id = params[:event_google_id]

    unless google_id.present?
      # Wyrzuć błąd lub przekieruj, jeśli ID jest brakujące
      redirect_to events_path, alert: t("controllers.custom_reminders.alerts.no_event_set") and return
    end

    # 1. Pobierz pełne dane wydarzenia z Google
    google_event = GoogleCalendarService.new(current_user).get_event(google_id)

    unless google_event
      redirect_to events_path, alert: t("controllers.custom_reminders.alerts.no_event_found") and return
    end

    # 2. Inicjalizacja nowego obiektu przypomnienia
    @reminder = current_user.custom_reminders.new(
      event_google_id: google_id
    )

    # 3. Przypisanie detali wydarzenia do zmiennych instancyjnych
    # Używamy detali z obiektu pobranego z Google
    @event_summary = google_event.summary
    # Musimy obsłużyć, czy to jest wydarzenie całodzienne (date) czy z czasem (date_time)
    @event_start_time = google_event.start.date_time || google_event.start.date.to_time
    @event_location = google_event.location

    # Ustawienie domyślnego czasu przypomnienia z profilu użytkownika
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
      # 4. Planowanie zadania w tle (Sidekiq)
      # job = ReminderWorker.set(wait_until: target_time).perform_later(@reminder.id)
      # @reminder.update(latest_sidekiq_jid: job.provider_job_id)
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
