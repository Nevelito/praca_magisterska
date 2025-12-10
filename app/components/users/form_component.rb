module Users
  class FormComponent < ViewComponent::Base
    def initialize(user:)
      @user = user
    end
  end
end
