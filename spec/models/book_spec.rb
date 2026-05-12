require 'rails_helper'

RSpec.describe Book, type: :model do
  context 'fail reserve' do
    it 'Reserve a book already reserved' do
      book = Book.new
      book.reserved!
      expect(book.not_reserved?).to eq true
    end
  end

  context 'successfully reserve' do
    it 'Book not reserved' do
      expect(book.reserved?).to eq true
    end
  end
end
