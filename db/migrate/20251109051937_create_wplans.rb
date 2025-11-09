class CreateWplans < ActiveRecord::Migration[8.0]
  def change
    create_table :wplans do |t|
       t.integer :year, null: false
       t.integer :week_number, null: false
       t.references :goal_one, foreign_key: { to_table: :goals }
       t.references :goal_two, foreign_key: { to_table: :goals }
       t.references :goal_three, foreign_key: { to_table: :goals }

      t.timestamps
    end
  end
end
