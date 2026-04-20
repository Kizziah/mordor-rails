class DungeonParticipant < ApplicationRecord
  belongs_to :dungeon_instance
  belongs_to :user

  validates :user_id, uniqueness: { scope: :dungeon_instance_id }
end
