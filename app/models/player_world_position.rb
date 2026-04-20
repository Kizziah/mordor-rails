class PlayerWorldPosition < ApplicationRecord
  belongs_to :user

  WORLDS = %w[torland alefgard mystara hyrule].freeze

  validates :world, inclusion: { in: WORLDS }
end
