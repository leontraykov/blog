class SitemapsController < ApplicationController
  allow_unauthenticated_access

  def show
    sitemap_path = Rails.root.join("storage", "sitemap.xml.gz")

    if File.exist?(sitemap_path)
      send_file sitemap_path,
                type: "application/gzip",
                disposition: "attachment",
                filename: "sitemap.xml.gz"
    else
      head :not_found
    end
  end
end
