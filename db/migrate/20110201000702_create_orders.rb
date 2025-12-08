class CreateOrders < ActiveRecord::Migration
  def change
    create_table :orders do |t|
      t.integer :number
      t.boolean :urgent, default: false
      t.datetime :entered
      t.datetime :due
      t.references :type, index: true
      t.string :notes
      t.references :contact, index: true, foreign_key: true

      t.timestamps null: false
    end
  end
end
