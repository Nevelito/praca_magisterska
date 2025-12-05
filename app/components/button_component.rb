class ButtonComponent < ViewComponent::Base
  def initialize(text:, path:, options: {})
    @text = text
    @path = path
    @delete = options[:delete]
    @link = options[:link].present? ? options[:link] : true
  end
end
