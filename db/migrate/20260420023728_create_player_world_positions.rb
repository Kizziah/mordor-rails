class CreatePlayerWorldPositions < ActiveRecord::Migration[8.0]
  def change
    create_table :player_world_positions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :world
      t.integer :x
      t.integer :y
      t.string :guild_name
      t.boolean :is_online

      t.timestamps
    end
  end
end
