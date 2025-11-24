class Goal < ApplicationRecord
  has_many :wplans
  has_many :nalogas, dependent: :destroy
  enum :status, active: 0, archived: 1
end
