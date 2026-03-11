class AddMarkdownContentToArticles < ActiveRecord::Migration[8.0]
  def change
    add_column :articles, :markdown_content, :text
  end
end
