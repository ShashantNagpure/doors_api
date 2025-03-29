class RemoveIndexFromFriends < ActiveRecord::Migration[8.0]
  def change
    remove_index :friends, name: "index_friends_on_user_id_and_friend_id"
  end
end
