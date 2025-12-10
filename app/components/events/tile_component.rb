module Events
  class TileComponent < ViewComponent::Base
    def initialize(event:)
      @event = event
      @start_time = @event.start.date_time ? @event.start.date_time : @event.start.date.to_time
      @end_time   = @event.end.date_time ? @event.end.date_time : @event.end.date.to_time
      @location  = @event.location.present? ? @event.location : "Brak podanego miejsca"
      @description = @event.description.present? ? @event.description : "Brak podanego opisu"
    end
  end
end
