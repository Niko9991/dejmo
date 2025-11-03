class CreateNalogas < ActiveRecord::Migration[8.0]
  def change
    create_table :nalogas do |t|
      t.integer :week
      t.string :description
      t.text :comment
      t.references :goal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
