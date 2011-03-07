class Order < ActiveRecord::Base
  belongs_to :contact, :include => :business
  belongs_to :type
  
  validates_presence_of :number
  
  before_validation :generate_number
  
  has_attached_file :image, 
                    :url => "#{ActionController::Base.relative_url_root.to_s}/system/:attachment/:id/:style/:basename.:extension", 
                    :path => ":rails_root/public/system/:attachment/:id/:style/:basename.:extension", 
                    :styles => { :medium => "300x300", :small => "100x100" }
  has_attached_file :design, 
                    :url => "#{ActionController::Base.relative_url_root.to_s}/system/:attachment/:id/:style/:basename.:extension", 
                    :path => ":rails_root/public/system/:attachment/:id/:style/:basename.:extension"
  
  def generate_number
    number.nil? ? self.number = [*6000..7000].sample : nil #Random.new.rand(6000..7000) : nil
  end
end
