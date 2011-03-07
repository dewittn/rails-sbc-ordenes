class AddUploadFields < ActiveRecord::Migration
  def self.up
    add_column :orders, :image_file_name, :string
    add_column :orders, :image_content_type, :string
    add_column :orders, :image_file_size, :integer
    add_column :orders, :design_file_name, :string
    add_column :orders, :design_content_type, :string
    add_column :orders, :design_file_size, :integer
  end

  def self.down
    remove_column :order, :design_file_name
    remove_column :order, :design_content_type
    remove_column :order, :design_file_size
    remove_column :order, :image_file_name
    remove_column :order, :image_content_type
    remove_column :order, :image_file_size
  end
end
