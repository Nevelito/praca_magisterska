module CustomReminders
  class TileComponent < ViewComponent::Base
    def initialize(reminder:)
      @reminder = reminder
    end
  end
end
