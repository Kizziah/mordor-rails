class CreateSaveSlots < ActiveRecord::Migration[8.0]
  def change
    create_table :save_slots do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :slot, default: 0, null: false
      t.string :name, default: 'Auto Save'
      t.jsonb :guild_state, default: {}
      t.jsonb :dungeon_state
      t.jsonb :overworld_state
      t.string :version, default: '1.0.0'

      t.timestamps
    end

    add_index :save_slots, [ :user_id, :slot ], unique: true
  end
end
