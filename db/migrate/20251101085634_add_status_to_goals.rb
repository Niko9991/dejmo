class AddStatusToGoals < ActiveRecord::Migration[8.0]
  def change
    add_column :goals, :status, :integer, default: 0
  end
end
