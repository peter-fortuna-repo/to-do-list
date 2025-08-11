class AddWeatherToEmailGroup < ActiveRecord::Migration[8.0]
  def change
    add_column :email_groups, :weather, :string, default: nil
  end
end
