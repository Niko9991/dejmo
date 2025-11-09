class Wplan < ApplicationRecord
  belongs_to :goal_one, class_name: "Goal", optional: true
  belongs_to :goal_two, class_name: "Goal", optional: true
  belongs_to :goal_three, class_name: "Goal", optional: true

  validates :week_number, :year, presence: true
  validates :week_number, inclusion: { in: 1..53 }

  # Helper to find or create plan for a given week
  def self.for_week(date = Date.today)
    year = date.cwyear
    week = date.cweek
    find_or_create_by(year:, week_number: week)
  end

  # Return all goals for this plan
  def goals
    [ goal_one, goal_two, goal_three ].compact
  end
end
