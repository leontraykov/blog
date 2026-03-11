module MarkdownHelper
  def render_markdown(text, compact: false)
    return "" if text.blank?

    content = text.to_s.encode("UTF-8", invalid: :replace, undef: :replace, replace: "?")

    raw_html = Commonmarker.to_html(content, options: {
      parse: { smart: true },
      render: { unsafe: true },
      extension: {
        table: true,
        strikethrough: true,
        autolink: true,
        tagfilter: false
      }
    })

    # --- Обрабатываем HTML ---
    doc = Nokogiri::HTML::DocumentFragment.parse(raw_html)

    # Все ссылки → в новой вкладке, без Turbo
    doc.css("a").each do |a|
      a["target"] = "_blank"
      a["data-turbo"] = "false"
      a["rel"] = "noopener noreferrer"
    end

    # Все картинки → ленивые, безопасные
    doc.css("img").each do |img|
      img["loading"] = "lazy"
      img["decoding"] = "async"
      img["referrerpolicy"] = "no-referrer"
    end

    # Добавляем классы к таблицам
    doc.css("table").each do |table|
      table["class"] = "markdown-table"
    end

    processed_html = doc.to_html
    css_class = compact ? "markdown-compact" : "markdown-content"

    content_tag(:div, class: css_class) do
      sanitize(
        processed_html,
        tags: %w[
          h1 h2 h3 h4 h5 h6
          p br hr
          strong em b i u s strike del
          ul ol li
          a img
          blockquote
          code pre
          table thead tbody tr th td
          div span
        ],
        attributes: %w[
          href title target rel class id src alt width height data-turbo
          loading decoding referrerpolicy
        ]
      ).html_safe
    end
  end
end
