class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.integer :status, null: false
      t.timestamps
    end
  end
end
