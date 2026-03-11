class RemoveOldFieldsFromArticles < ActiveRecord::Migration[8.1]
  def change
    remove_column :articles, :title, :string
    remove_column :articles, :meta_description, :string
    remove_column :articles, :markdown_content, :text
  end
end
