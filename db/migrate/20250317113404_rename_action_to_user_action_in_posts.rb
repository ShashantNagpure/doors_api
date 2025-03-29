class RenameActionToUserActionInPosts < ActiveRecord::Migration[8.0]
  def change
    remove_reference :posts, :action, foreign_key: true
    add_reference :posts, :user_action, null: false, foreign_key: { to_table: :user_actions }
  end
end
