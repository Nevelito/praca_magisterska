class AddEventDetailsToCustomReminders < ActiveRecord::Migration[8.0]
  def change
    add_column :custom_reminders, :event_summary, :string
    add_column :custom_reminders, :event_start_time, :datetime
    add_column :custom_reminders, :event_location, :string
  end
end
