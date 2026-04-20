class CreateTradeOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :trade_offers do |t|
      t.references :sender, null: false, foreign_key: { to_table: :users }
      t.references :receiver, null: false, foreign_key: { to_table: :users }
      t.integer :sender_gold
      t.integer :receiver_gold
      t.jsonb :sender_items
      t.jsonb :receiver_items
      t.string :status
      t.string :message

      t.timestamps
    end
  end
end
