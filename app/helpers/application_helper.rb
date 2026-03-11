module ApplicationHelper
  def admin?
    defined?(authenticated?) && authenticated?
  end
end
