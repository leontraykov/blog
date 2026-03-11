class ArticlesController < ApplicationController
  allow_unauthenticated_access
  before_action :set_article, only: [ :show ]

  def index
    @articles = Article.published.recent
    @featured_article = @articles.first
    @other_articles = @articles.offset(1)

    @page_title = t("meta.blog_title")
    @page_description = t("meta.blog_description")

    @og_type = "website"
    @og_url = blog_url
    @og_title = @page_title
    @og_description = @page_description
    @og_image_url = helpers.og_image_url
    @og_image_alt = @page_title
  end

  def show
    @article.increment_views!

    @page_title = @article.title
    @page_description = @article.meta_description.presence || @article.markdown_content.to_s.truncate(160)

    @og_type = "article"
    @og_url = article_url(@article.slug)
    @og_title = @article.title
    @og_description = @page_description

    if @article.images.attached?
      @og_image_url = helpers.og_image_url(@article.images.first)
    else
      @og_image_url = helpers.og_image_url
    end
    @og_image_alt = @article.title

    @related_articles = Article.published.recent.where.not(id: @article.id).limit(3)
  end

  private

  def set_article
    @article = Article.published.find_by!(slug: params[:slug])
  rescue ActiveRecord::RecordNotFound
    redirect_to blog_path, alert: t("articles.not_found")
  end
end
