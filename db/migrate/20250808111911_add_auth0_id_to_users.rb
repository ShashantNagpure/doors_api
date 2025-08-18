class AddAuth0IdToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :auth0_id, :string
    add_index :users, :auth0_id
  end
end
