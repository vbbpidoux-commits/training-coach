class CreateProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :profiles do |t|
      t.integer :user_id
      t.integer :age
      t.float :weight
      t.integer :height
      t.string :coach_profile
      t.string :goal
      t.string :user_level
      t.string :sexe

      t.timestamps
    end
  end
end
