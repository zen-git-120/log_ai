class CreateRecordPurposes < ActiveRecord::Migration[8.1]
  def change
    create_table :record_purposes do |t|
      t.references :record, null: false, foreign_key: true, index: false
      t.references :purpose, null: false, foreign_key: true

      t.timestamps
    end

    add_index :record_purposes, [ :record_id, :purpose_id ], unique: true
  end
end
