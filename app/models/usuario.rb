class Usuario < ApplicationRecord
  belongs_to :organizacao, optional: true

  has_secure_password

  enum :role, { user: 0, admin: 1, super_admin: 2 }

  validates :full_name, presence: true
  validates :email, presence: true, uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, allow_nil: true
end
