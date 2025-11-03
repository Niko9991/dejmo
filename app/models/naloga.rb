class Naloga < ApplicationRecord
  belongs_to :goal, counter_cache: true
  scope :completed, -> { where(status: "completed") }
end
