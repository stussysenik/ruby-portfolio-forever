class CreateProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :profiles do |t|
      t.string :name
      t.string :tagline
      t.text :short_bio
      t.text :long_bio
      t.string :location
      t.string :email
      t.boolean :available
      t.string :edition

      t.timestamps
    end
  end
end
