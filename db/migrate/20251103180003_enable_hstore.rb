class EnableHstore < ActiveRecord::Migration[7.2]
  def change
    enable_extension "hstore"
  end
end
