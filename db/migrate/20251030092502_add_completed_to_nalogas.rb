class AddCompletedToNalogas < ActiveRecord::Migration[8.0]
  def change
   add_column :nalogas, :completed, :boolean, default: false, null: false
  end
end
