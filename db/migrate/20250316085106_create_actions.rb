class CreateActions < ActiveRecord::Migration[7.0]
  def change
    create_table :actions do |t|
      t.string :name, null: true
      t.string :description, null: false, unique: true
      t.integer :score, null: false
      t.integer :category, default: 0, null: false

      t.timestamps
    end
  end
end
