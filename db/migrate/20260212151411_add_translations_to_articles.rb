class AddTranslationsToArticles < ActiveRecord::Migration[8.1]
  def change
    # Копируем существующие на _en
    add_column :articles, :title_en, :string
    add_column :articles, :title_es, :string
    add_column :articles, :title_ru, :string
    add_column :articles, :title_de, :string

    add_column :articles, :meta_description_en, :string
    add_column :articles, :meta_description_es, :string
    add_column :articles, :meta_description_ru, :string
    add_column :articles, :meta_description_de, :string

    add_column :articles, :markdown_content_en, :text
    add_column :articles, :markdown_content_es, :text
    add_column :articles, :markdown_content_ru, :text
    add_column :articles, :markdown_content_de, :text

    reversible do |dir|
      dir.up do
        execute <<-SQL
          UPDATE articles
          SET title_en = title,
              meta_description_en = meta_description,
              markdown_content_en = markdown_content
        SQL
      end
    end
  end
end
