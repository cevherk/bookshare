class AddShareableToBooks < ActiveRecord::Migration[6.0]
  def change
    add_column :books, :shareable, :boolean
  end
end
