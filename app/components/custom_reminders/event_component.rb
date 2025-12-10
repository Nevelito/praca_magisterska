module CustomReminders
  class EventComponent < ViewComponent::Base
    def initialize(event_summary:, event_start_time:)
      @event_summary = event_summary
      @event_start_time = event_start_time
    end
  end
end
