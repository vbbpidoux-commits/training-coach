class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable

  has_one :profile
  has_many :chats
  has_many :trainings, through: :chats
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  def avatar=(value)
    if value.is_a?(ActionDispatch::Http::UploadedFile)
      result = Cloudinary::Uploader.upload(value.path)
      super(result["secure_url"])
    else
      super
    end
  end
end
