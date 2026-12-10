class CreateAis < ActiveRecord::Migration[8.1]
  def change
    create_table :ais do |t|
      t.string :name, null: false

      t.timestamps
    end

    add_index :ais, :name, unique: true
  end
end
