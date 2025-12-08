class Contact < ActiveRecord::Base
  belongs_to :business
  has_many :orders, dependent: :destroy

  validates :name, presence: { message: "can't be blank" }

  accepts_nested_attributes_for :orders
end
