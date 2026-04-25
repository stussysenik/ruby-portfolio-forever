class CreateWorks < ActiveRecord::Migration[8.1]
  def change
    create_table :works do |t|
      t.string :title
      t.integer :year
      t.integer :month
      t.string :category
      t.text :description
      t.string :link
      t.string :featured
      t.string :tools
      t.boolean :published

      t.timestamps
    end
  end
end
