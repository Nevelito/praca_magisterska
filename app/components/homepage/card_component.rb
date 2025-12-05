module Homepage
  class CardComponent < ViewComponent::Base
    def initialize(title:, description:)
      @title = title
      @description = description
    end
  end
end
