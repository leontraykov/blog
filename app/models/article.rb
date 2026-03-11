# app/models/article.rb
class Article < ApplicationRecord
  include Translatable

  translates :title, :meta_description, :markdown_content

  has_many_attached :images do |attachable|
    attachable.variant :normal, resize_to_limit: [ 540, 720 ]
    attachable.variant :thumb, resize_to_fill: [ 150, 100 ]
  end

  validates :title_en, presence: true, length: { maximum: 200 }
  validates :markdown_content_en, presence: true, length: { minimum: 100 }
  validates :slug, presence: true, uniqueness: true, format: { with: /\A[a-z0-9-]+\z/ }
  validates :meta_description_en, length: { maximum: 160 }, allow_blank: true

  scope :published, -> { where(published: true).where("published_at <= ?", Time.current) }
  scope :recent, -> { order(created_at: :desc) }

  before_validation :generate_slug, if: :title_en_changed?
  before_save :set_published_at, if: :published_changed?

  def published?
    published && published_at.present? && published_at <= Time.current
  end

  def increment_views!
    increment!(:views_count)
  end

  def reading_time
    content = markdown_content || ""
    words = content.split.size
    (words / 200.0).ceil
  end

  def plain_text_content
    return "" if markdown_content.blank?
    content = markdown_content.to_s.encode("UTF-8", invalid: :replace, undef: :replace, replace: "?")
    html = Commonmarker.to_html(content)
    ActionView::Base.full_sanitizer.sanitize(html)
  end

  def formatted_preview(length: 300)
    return "" if markdown_content.blank?
    content = markdown_content.to_s.encode("UTF-8", invalid: :replace, undef: :replace, replace: "?")
    html = Commonmarker.to_html(content)
    sanitized = ActionController::Base.helpers.sanitize(
      html,
      tags: %w[strong em b i p br ul ol li],
      attributes: []
    )
    ActionController::Base.helpers.truncate(sanitized, length: length, separator: " ", escape: false)
  end

  def to_param
    slug
  end

  def ordered_images
    return images_attachments.none unless images.attached?
    images_attachments.order(:position).includes(:blob)
  end

  def first_image
    return nil unless images.attached?
    images_attachments.order(:position).first
  end

  private

  def generate_slug
    return if slug.present? && !title_en_changed?
    base_slug = title_en.parameterize
    self.slug = base_slug
    counter = 1
    while Article.where.not(id: id).exists?(slug: slug)
      self.slug = "#{base_slug}-#{counter}"
      counter += 1
    end
  end

  def set_published_at
    if published && published_at.blank?
      self.published_at = Time.current
    elsif !published
      self.published_at = nil
    end
  end
end
