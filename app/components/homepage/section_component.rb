module Homepage
  class SectionComponent < ViewComponent::Base
    def initialize(title:, options: {})
      @title = title
      @view = options[:view] ? options[:view] : nil
    end
  end
end
