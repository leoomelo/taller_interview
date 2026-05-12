require 'rails_helper'

RSpec.describe "/books", type: :request do
  let(:valid_attributes) {
    skip("Add a hash of attributes valid for your model")
  }

  let(:invalid_attributes) {
    skip("Add a hash of attributes invalid for your model")
  }

  describe "POST /books/:id/reserve" do
    context "with valid parameters" do
      it "reserves a book" do
        book = Book.create!
        post "/books/#{book.id}/reserve", params: { book: valid_attributes }
        reload!
        expect(book.reserved?).to eq true
      end
    end
  end
end
