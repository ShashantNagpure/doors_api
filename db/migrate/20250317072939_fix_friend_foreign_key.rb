class FixFriendForeignKey < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :friends, :friends  # Remove incorrect foreign key
    remove_column :friends, :friend_id     # Remove incorrect column

    add_reference :friends, :friend, null: false, foreign_key: { to_table: :users }
  end
end
