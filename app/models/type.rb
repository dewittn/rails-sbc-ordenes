class Type < ActiveRecord::Base
  # 'Type' is reserved for STI in Rails, disable it
  self.inheritance_column = :_type_disabled

  has_many :orders

  validates :name, presence: { message: "can't be blank" }
end
