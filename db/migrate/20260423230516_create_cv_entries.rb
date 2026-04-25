class CreateCvEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :cv_entries do |t|
      t.string :entry_type
      t.string :title
      t.string :organization
      t.string :location
      t.string :start_date
      t.string :end_date
      t.text :description
      t.text :highlights
      t.string :tools
      t.string :collaborators
      t.string :url
      t.integer :sort_order

      t.timestamps
    end
  end
end
