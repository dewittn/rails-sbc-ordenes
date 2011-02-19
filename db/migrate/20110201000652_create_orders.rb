class CreateOrders < ActiveRecord::Migration
  def self.up
    create_table :orders do |t|
      t.integer     :number
      t.boolean     :urgent
      t.datetime    :due
      t.string      :notes
      t.references  :type
      t.references  :contact
      t.references  :type
      
      t.timestamps
    end
  end

  def self.down
    drop_table :orders
  end
end
