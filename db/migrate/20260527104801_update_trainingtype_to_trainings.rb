class UpdateTrainingtypeToTrainings < ActiveRecord::Migration[8.1]
  def change
    remove_column :trainings, :type
    add_column :trainings, :training_type, :string
  end
end
