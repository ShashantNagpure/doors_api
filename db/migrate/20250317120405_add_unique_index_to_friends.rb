class AddUniqueIndexToFriends < ActiveRecord::Migration[8.0]
  def change
    add_index :friends, [ :user_id, :friend_id ], unique: true
  end
end
