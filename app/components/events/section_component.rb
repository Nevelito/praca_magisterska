module Events
  class SectionComponent < ViewComponent::Base
    def initialize(title:, time_range: "", events:)
      @title = title
      @time_range = time_range
      @events = events
    end
  end
end
