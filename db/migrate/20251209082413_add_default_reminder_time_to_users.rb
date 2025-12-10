class AddDefaultReminderTimeToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :default_reminder_time, :integer, default: 15, null: false
  end
end
