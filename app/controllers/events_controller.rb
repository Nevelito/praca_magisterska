class EventsController < ApplicationController
  before_action :authenticate_user!

  def index
    calendar_service = ::GoogleCalendarService.new(current_user)

    @all_events = calendar_service.list_events

    if @all_events.nil?
      flash.now[:alert] = t("controllers.events.alerts.try_login_again")
      @this_week_events = []
      @next_week_events = []
      @rest_events = []
      return
    end

    now = Time.current

    this_week_start = now.beginning_of_week
    this_week_end   = now.end_of_week

    next_week_start = (now + 1.week).beginning_of_week
    next_week_end   = (now + 1.week).end_of_week

    @this_week_events = weekly_events(this_week_start, this_week_end)
    @next_week_events = weekly_events(next_week_start, next_week_end)

    this_week_ids = @this_week_events.map(&:id)
    next_week_ids = @next_week_events.map(&:id)

    @rest_events = @all_events.reject do |event|
      this_week_ids.include?(event.id) || next_week_ids.include?(event.id)
    end

    @rest_events.sort_by! { |event| event.start.date_time || event.start.date.to_time }
  end

  private

  def weekly_events(week_start, week_end)
    weekly_events = @all_events.select do |event|
      start_time = event.start.date_time || event.start.date.to_time
      start_time >= week_start && start_time <= week_end
    end

    weekly_events
  end
end
