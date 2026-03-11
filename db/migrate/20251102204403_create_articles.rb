class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :content, null: false
      t.string :meta_description
      t.boolean :published, default: false, null: false
      t.datetime :published_at
      t.integer :views_count, default: 0, null: false

      t.timestamps
    end

    add_index :articles, :slug, unique: true
    add_index :articles, :published
  end
end
