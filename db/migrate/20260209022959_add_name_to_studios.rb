class AddNameToStudios < ActiveRecord::Migration[8.1]
  def change
    add_column :studios, :name, :string
  end
end
