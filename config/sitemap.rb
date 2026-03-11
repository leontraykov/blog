require "rubygems"
require "sitemap_generator"

SitemapGenerator::Sitemap.default_host = ENV["APPLICATION_HOST"] || "https://example.com"
SitemapGenerator::Sitemap.create_index = :auto
SitemapGenerator::Sitemap.compress = true
SitemapGenerator::Sitemap.public_path = Rails.root.join("storage")

SitemapGenerator::Sitemap.create do
  I18n.available_locales.each do |locale|
    alternates = I18n.available_locales.map do |loc|
      { href: "#{SitemapGenerator::Sitemap.default_host}#{root_path(locale: loc)}", lang: loc.to_s }
    end
    add root_path(locale: locale), changefreq: "daily", priority: 1.0, alternates: alternates
  end

  I18n.available_locales.each do |locale|
    alternates = I18n.available_locales.map do |loc|
      { href: "#{SitemapGenerator::Sitemap.default_host}#{blog_path(locale: loc)}", lang: loc.to_s }
    end
    add blog_path(locale: locale), changefreq: "daily", priority: 0.9, alternates: alternates
  end

  Article.published.find_each do |article|
    I18n.available_locales.each do |locale|
      alternates = I18n.available_locales.map do |loc|
        { href: "#{SitemapGenerator::Sitemap.default_host}#{article_path(article, locale: loc)}", lang: loc.to_s }
      end
      add article_path(article, locale: locale), lastmod: article.updated_at, changefreq: "weekly", priority: 0.8, alternates: alternates
    end
  end
end
