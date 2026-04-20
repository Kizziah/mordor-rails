class SaveSlot < ApplicationRecord
  belongs_to :user

  validates :slot, presence: true, inclusion: { in: 0..3 }
  validates :slot, uniqueness: { scope: :user_id }
  validates :name, presence: true
end
