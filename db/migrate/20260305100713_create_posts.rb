class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.string :content
      t.string :slug, null: false
      t.string :status, null: false, default: "draft"

      t.timestamps
    end

    add_index :posts, :slug, unique: true
    add_index :posts, :status
  end
end
