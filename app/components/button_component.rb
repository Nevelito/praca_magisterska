class ButtonComponent < ViewComponent::Base
  def initialize(text:, path:, data: {}, options: {})
    @text = text
    @path = path
    @data = data
    @delete = options[:delete]
    @link = options.key?(:link) ? options[:link] : true
    @method = options[:method].present? ? options[:method] : nil
  end
end
