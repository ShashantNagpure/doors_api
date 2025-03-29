class CreateFriends < ActiveRecord::Migration[8.0]
  def change
    create_table :friends do |t|
      t.references :user, null: false, foreign_key: true
      t.references :friend, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end


    # Ensure that a friendship is unique (no duplicate friend pairs)
    add_index :friends, [ :user_id, :friend_id ], unique: true
  end
end
