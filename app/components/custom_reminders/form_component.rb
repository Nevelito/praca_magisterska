module CustomReminders
  class FormComponent < ViewComponent::Base
    def initialize(reminder:, user:, event_summary:, event_start_time:)
      @reminder = reminder
      @user = user
      @event_summary = event_summary
      @event_start_time = event_start_time
    end
  end
end
