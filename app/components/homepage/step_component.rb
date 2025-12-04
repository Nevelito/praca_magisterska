module Homepage
  class StepComponent < ViewComponent::Base
    def initialize(number:, title:, description:)
      @number = number
      @title = title
      @description = description
    end
  end
end
