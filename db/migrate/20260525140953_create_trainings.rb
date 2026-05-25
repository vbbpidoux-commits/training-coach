class CreateTrainings < ActiveRecord::Migration[8.1]
  def change
    create_table :trainings do |t|
      t.string :name
      t.integer :time
      t.integer :calories
      t.string :training_level
      t.string :type
      t.string :body_zone
      t.boolean :completed
      t.references :chat, null: false, foreign_key: true

      t.timestamps
    end
  end
end
