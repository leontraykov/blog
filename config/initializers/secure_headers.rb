SecureHeaders::Configuration.default do |config|
  config.hsts = "max-age=31536000; includeSubDomains; preload"
  config.x_frame_options = "SAMEORIGIN"
  config.x_content_type_options = "nosniff"
  config.referrer_policy = "strict-origin-when-cross-origin"
  config.csp = {
    default_src: %w['self'],
    script_src: %w[
      'self'
      'unsafe-inline'
      https://cdn.jsdelivr.net
      https://www.google.com
      https://www.gstatic.com
      https://www.googletagmanager.com
      https://www.google-analytics.com
      https://www.recaptcha.net
      https://pagead2.googlesyndication.com
      https://partner.googleadservices.com
      https://adservice.google.com
    ],
    style_src: %w[
      'self'
      'unsafe-inline'
      https://fonts.googleapis.com
      https://cdn.jsdelivr.net
    ],
    img_src: %w[
      'self'
      data:
      blob:
      https://www.google.com
      https://*.google.com
      https://www.google-analytics.com
      https://www.googletagmanager.com
      https://maps.googleapis.com
      https://maps.gstatic.com
      https://upload.wikimedia.org
      https://pagead2.googlesyndication.com
      https://googleads.g.doubleclick.net
      https://www.googleadservices.com
      https://www.recaptcha.net
      https://www.gstatic.com
    ],
    font_src: %w['self' data: https://fonts.gstatic.com https://cdn.jsdelivr.net],
    frame_src: %w[
      'self'
      https://www.google.com
      https://recaptcha.google.com
      https://www.recaptcha.net
      https://maps.google.com
      https://googleads.g.doubleclick.net
      https://tpc.googlesyndication.com
      https://www.googleadservices.com
    ],
    connect_src: %w[
      'self'
      https://www.google-analytics.com
      https://analytics.google.com
      https://region1.google-analytics.com
      https://www.google.com
      https://www.recaptcha.net
      https://pagead2.googlesyndication.com
      https://googleads.g.doubleclick.net
    ],
    object_src: %w['none'],
    base_uri: %w['self'],
    form_action: %w['self'],
    frame_ancestors: %w['self']
  }
end
