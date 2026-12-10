class CreateRecordAis < ActiveRecord::Migration[8.1]
  def change
    create_table :record_ais do |t|
      t.references :record, null: false, foreign_key: true, index: false
      t.references :ai, null: false, foreign_key: true

      t.timestamps
    end

    add_index :record_ais, [ :record_id, :ai_id ], unique: true
  end
end
