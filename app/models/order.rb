class Order < ActiveRecord::Base
  belongs_to :contact
  belongs_to :type
  has_one :business, through: :contact

  validates :number, presence: true

  before_validation :generate_number, on: :create

  # Paperclip attachments
  has_attached_file :image,
    styles: { medium: "300x300", small: "100x100" },
    url: "/system/:attachment/:id/:style/:basename.:extension",
    path: ":rails_root/public/system/:attachment/:id/:style/:basename.:extension"

  has_attached_file :design,
    url: "/system/:attachment/:id/:style/:basename.:extension",
    path: ":rails_root/public/system/:attachment/:id/:style/:basename.:extension"

  # Paperclip validations (required in Rails 4+)
  validates_attachment_content_type :image, content_type: /\Aimage\/.*\z/, allow_blank: true
  validates_attachment_content_type :design, content_type: /.*/, allow_blank: true

  private

  def generate_number
    self.number ||= rand(6000..7000)
  end
end
