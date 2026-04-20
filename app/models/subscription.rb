class Subscription < ApplicationRecord
  belongs_to :user

  TIER_FREE = "free"
  TIER_PREMIUM = "premium"

  STATUS_ACTIVE = "active"
  STATUS_CANCELED = "canceled"
  STATUS_PAST_DUE = "past_due"

  validates :tier, inclusion: { in: [ TIER_FREE, TIER_PREMIUM ] }
  validates :status, inclusion: { in: [ STATUS_ACTIVE, STATUS_CANCELED, STATUS_PAST_DUE ] }

  def is_premium?
    tier == TIER_PREMIUM && status == STATUS_ACTIVE
  end
end
