class Admin < ApplicationRecord
    has_secure_password
    
    validates :username, presence: true, uniqueness: true
    validates :password, presence: true, length: { minimum: 6 }, if: :password_required?
    validates :name, :email, presence: true
    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

    private

    def password_required?
    password_digest.blank? || !password.nil?
  end
end
