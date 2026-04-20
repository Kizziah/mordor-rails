class CreateDungeonInstances < ActiveRecord::Migration[8.0]
  def change
    create_table :dungeon_instances do |t|
      t.string :world
      t.integer :entrance_x
      t.integer :entrance_y
      t.string :status
      t.jsonb :floor_states

      t.timestamps
    end
  end
end
