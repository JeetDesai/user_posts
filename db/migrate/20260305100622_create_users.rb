class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :full_name, null: false, limit: 100
      t.string :email, null: false, limit: 100

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end
