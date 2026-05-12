class User < ApplicationRecord
  attr_accessor :email
  has_many :books

  validates :email, uniqueness: true
end
