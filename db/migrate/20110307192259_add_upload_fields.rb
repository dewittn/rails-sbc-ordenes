class AddUploadFields < ActiveRecord::Migration
  def change
    add_attachment :orders, :image
    add_attachment :orders, :design
  end
end
