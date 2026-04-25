class CreateSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :skills do |t|
      t.string :name
      t.string :category
      t.float :proficiency
      t.integer :years_used
      t.string :icon

      t.timestamps
    end
  end
end
