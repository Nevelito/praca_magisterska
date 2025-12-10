class CustomReminder < ApplicationRecord
  belongs_to :user

  validates :event_google_id, presence: true
  validates :reminder_time_offset, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :event_start_time, presence: true
end
