module BookingMailerHelper
  def status_color(status)
    case status.to_s
    when "confirmed"
      "#28a745"
    when "cancelled"
      "#dc3545"
    else
      "#ffc107"
    end
  end
end
