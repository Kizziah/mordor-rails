class DungeonInstance < ApplicationRecord
  has_many :dungeon_participants, dependent: :destroy
  has_many :users, through: :dungeon_participants

  MAX_PARTIES = 4

  STATUS_OPEN = "open"
  STATUS_FULL = "full"
  STATUS_CLOSED = "closed"

  validates :status, inclusion: { in: [ STATUS_OPEN, STATUS_FULL, STATUS_CLOSED ] }

  scope :open, -> { where(status: STATUS_OPEN) }
end
