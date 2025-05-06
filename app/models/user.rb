class User < ApplicationRecord

  has_many :projects, dependent: :restrict_with_exception

  # has_many :tasks, dependent: :restrict_with_exception

  has_secure_password



end
