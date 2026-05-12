class Book < ApplicationRecord
  before_update :check_reserved

  enum status: { not_reserved: 0, reserved: 1 }

  def initialize
    # self.status = Book.not_reserved!
  end

  private

  def check_reserved
    if reserved?
      errors.add(:base, "Cannot add more than 5 books for this author")
      throw(:abort)
    end
  end
end
