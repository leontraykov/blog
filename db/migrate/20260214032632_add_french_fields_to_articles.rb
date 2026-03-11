class AddFrenchFieldsToArticles < ActiveRecord::Migration[8.1]
  def change
    add_column :articles, :title_fr, :string
    add_column :articles, :meta_description_fr, :string
    add_column :articles, :markdown_content_fr, :text
  end
end
