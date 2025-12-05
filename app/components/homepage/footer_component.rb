module Homepage
  class FooterComponent < ViewComponent::Base
    def initialize(full_name:)
      @full_name = full_name
    end
  end
end
