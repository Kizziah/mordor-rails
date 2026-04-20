class CreateDungeonParticipants < ActiveRecord::Migration[8.0]
  def change
    create_table :dungeon_participants do |t|
      t.references :dungeon_instance, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :floor

      t.timestamps
    end
  end
end
