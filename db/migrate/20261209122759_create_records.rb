class CreateRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :records do |t|
      t.references :user, null: false, foreign_key: true, index: false
      t.date :used_on, null: false
      t.text :body, null: false

      t.timestamps
    end

    add_index :records, [ :user_id, :used_on ]
  end
end
