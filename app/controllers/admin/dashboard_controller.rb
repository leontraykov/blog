class Admin::DashboardController < ApplicationController
  before_action :authenticate_admin!

  def index
    @articles_count = Article.count
    @published_articles_count = Article.published.count
  end
end
