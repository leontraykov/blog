class Admin::ArticlesController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_article, only: [ :show, :edit, :update, :destroy, :remove_image, :reorder_images ]

  def index
    @articles = Article.order(created_at: :desc).all
  end

  def show
  end

  def new
    @article = Article.new
  end

  def edit
  end

  def create
    @article = Article.new(article_params)

    if @article.save
      redirect_to admin_article_path(@article), notice: "Статья успешно создана!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @article.update(article_params)
      redirect_to admin_article_path(@article), notice: "Статья обновлена!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    redirect_to admin_articles_path, notice: "Статья удалена!"
  end

  def remove_image
    @image = @article.images.find(params[:image_id])
    @image.purge
    redirect_back(fallback_location: edit_admin_article_path(@article), notice: "Изображение удалено!")
  end

  def reorder_images
    ActiveRecord::Base.transaction do
      Array(params[:attachment_ids]).each_with_index do |id, index|
        @article.images_attachments.where(id: id).update_all(position: index)
      end
      @article.touch
    end

    head :ok
  end

  private

  def set_article
    @article = Article.find_by!(slug: params[:id])
  end

  def article_params
    params.require(:article).permit(
      :slug,
      :published,
      :title_en, :title_es, :title_ru, :title_de, :title_fr,
      :markdown_content_en, :markdown_content_es, :markdown_content_ru, :markdown_content_de, :markdown_content_fr,
      :meta_description_en, :meta_description_es, :meta_description_ru, :meta_description_de, :meta_description_fr,
      images: []
    )
  end
end
