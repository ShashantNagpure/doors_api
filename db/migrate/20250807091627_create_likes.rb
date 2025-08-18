class CreateLikes < ActiveRecord::Migration[8.0]
  def change
    create_table :likes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :post, null: false, foreign_key: true
      t.datetime :deleted_at, index: true

      t.timestamps
    end

    add_index :likes, [ :user_id, :post_id ], unique: true, where: "deleted_at IS NULL"
  end
end
