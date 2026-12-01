class User < ApplicationRecord

  has_one_attached :avatar do |attachable|
    attachable.variant :thumb, resize_to_fill: [150, 150]
  end

	has_many :articles

	normalizes :email, with: ->(email) { email.strip.downcase }

  validates :password_confirmation,
          presence: true,
          if: -> { password.present? }

	validates :password,
          presence: true,
          length: { minimum: 8 },
          format: {
            with: /[A-Z]/,
            message: "must contain at least one uppercase letter"
          },
          allow_nil: true

	validates :password,
          format: {
            with: /[a-z]/,
            message: "must contain at least one lowercase letter"
          },
          allow_nil: true

	validates :password,
          format: {
            with: /[0-9]/,
            message: "must contain at least one number"
          },
          allow_nil: true

	validates :password,
          format: {
            with: /[[:punct:]]/,
            message: "must contain at least one special character"
          },
          allow_nil: true


	validates :username, presence: true, 
						uniqueness: { case_sensitive: false }, 
						length: { minimum: 3, maximum: 25 }
	
	validates :email, presence: true, 
						uniqueness: { case_sensitive: false }, 
						length: { maximum: 105 },
						format: { with: URI::MailTo::EMAIL_REGEXP }

  validate :acceptable_avatar

	has_secure_password

  private
    def acceptable_avatar
    return unless avatar.attached?

    unless avatar.blob.byte_size <= 5.megabytes
      errors.add(:avatar, "is too big (max 5MB)")
    end

    acceptable_types = ["image/jpeg", "image/png", "image/webp"]
    unless acceptable_types.include?(avatar.content_type)
      errors.add(:avatar, "must be a JPEG, PNG, or WebP")
    end

  end


end