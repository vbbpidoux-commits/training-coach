class UpdateUserIdToProfile < ActiveRecord::Migration[8.1]
  def change
    remove_column :profiles, :user_id
    add_reference :profiles, :user, foreign_key: true
  end
end
