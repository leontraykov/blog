module SeoHelper
  def og_description(text, limit: 200)
    return "" if text.blank?

    clean_text = if text.respond_to?(:to_plain_text)
      text.to_plain_text
    else
      text.to_s
          .gsub(/\*\*(.+?)\*\*/, '\1')
          .gsub(/[*_](.+?)[*_]/, '\1')
          .gsub(/\[(.+?)\]\(.+?\)/, '\1')
          .gsub(/#+\s+/, "")
          .gsub(/`{1,3}(.+?)`{1,3}/, '\1')
          .gsub(/^\s*[-*+>]\s+/m, "")
          .gsub(/<[^>]+>/, "")
    end

    clean_text.squish.truncate(limit)
  end

  def og_image_url(image = nil)
    if image.present?
      if image.is_a?(ActiveStorage::Attachment)
        rails_blob_url(image, only_path: false)
      elsif image.respond_to?(:attached?) && image.attached?
        rails_blob_url(image, only_path: false)
      else
        asset_url("default-og.webp")
      end
    else
      asset_url("default-og.webp")
    end
  end

  def article_og_image(article)
    if article.respond_to?(:featured_image) && article.featured_image.attached?
      return rails_blob_url(article.featured_image, only_path: false)
    end

    if article.respond_to?(:images) && article.images.attached?
      return rails_blob_url(article.images.first, only_path: false)
    end

    if article.markdown_content.respond_to?(:body) && article.markdown_content.body.attachments.any?
      first_image = article.markdown_content.body.attachments.find { |a| a.blob.content_type.start_with?("image/") }
      return rails_blob_url(first_image, only_path: false) if first_image
    end

    asset_url("default-og.webp")
  rescue StandardError => e
    Rails.logger.error "Failed to get article OG image: #{e.message}"
    asset_url("default-og.webp")
  end

  def article_structured_data(article)
    plain_text = article.markdown_content.to_s.gsub(/<[^>]+>/, "").gsub(/[*_#`\[\]]/, "")
    word_count = plain_text.split.size

    data = {
      "@context" => "https://schema.org",
      "@type" => "BlogPosting",
      "headline" => article.title,
      "description" => og_description(article.markdown_content, limit: 200),
      "image" => article_og_image(article),
      "datePublished" => article.created_at.iso8601,
      "dateModified" => article.updated_at.iso8601,
      "author" => { "@type" => "Organization", "name" => "Blog" },
      "publisher" => {
        "@type" => "Organization",
        "name" => "Blog",
        "logo" => { "@type" => "ImageObject", "url" => asset_url("default-og.webp") }
      },
      "mainEntityOfPage" => { "@type" => "WebPage", "@id" => article_url(article) },
      "wordCount" => word_count,
      "articleBody" => plain_text.squish.truncate(500)
    }

    content_tag :script, data.to_json.html_safe, type: "application/ld+json"
  end

  def breadcrumbs_structured_data(items)
    data = {
      "@context" => "https://schema.org",
      "@type" => "BreadcrumbList",
      "itemListElement" => items.map.with_index(1) do |item, index|
        { "@type" => "ListItem", "position" => index, "name" => item[:name], "item" => item[:url] }
      end
    }

    content_tag :script, data.to_json.html_safe, type: "application/ld+json"
  end

  LOCALE_MAP = { en: "en_US", es: "es_ES", ru: "ru_RU", de: "de_DE", fr: "fr_FR" }.freeze

  def og_locale
    LOCALE_MAP[I18n.locale] || "en_US"
  end
end
