import { Controller } from "@hotwired/stimulus";
import flatpickr from "flatpickr";

export default class extends Controller {
  static targets = ["checkinDate", "checkoutDate"];
  static values = {
    apartmentId: String,
    minimumNights: Number,
  };

  connect() {
    this.initializeFlatpickr();
  }

  disconnect() {
    if (this.checkinInstance) this.checkinInstance.destroy();
    if (this.checkoutInstance) this.checkoutInstance.destroy();
  }

  async initializeFlatpickr() {
    // Инициализируем flatpickr для даты заезда
    this.checkinInstance = flatpickr(this.checkinDateTarget, {
      dateFormat: "Y-m-d",
      altInput: true,
      altFormat: "F j, Y",
      minDate: "today",
      disableMobile: true,
      locale: {
        firstDayOfWeek: 1,
      },
      onChange: (selectedDates) => {
        if (selectedDates.length > 0) {
          // Обновляем минимальную дату выезда (заезд + minimum_nights)
          const minCheckoutDate = new Date(selectedDates[0]);
          minCheckoutDate.setDate(
            minCheckoutDate.getDate() + (this.minimumNightsValue || 1),
          );
          this.checkoutInstance.set("minDate", minCheckoutDate);

          // Если дата выезда раньше новой минимальной, очищаем
          if (this.checkoutDateTarget.value) {
            const checkoutDate = new Date(this.checkoutDateTarget.value);
            if (checkoutDate < minCheckoutDate) {
              this.checkoutInstance.clear();
            }
          }
        }

        // Триггерим событие change для пересчета цены
        this.checkinDateTarget.dispatchEvent(
          new Event("change", { bubbles: true }),
        );
      },
    });

    // Инициализируем flatpickr для даты выезда
    this.checkoutInstance = flatpickr(this.checkoutDateTarget, {
      dateFormat: "Y-m-d",
      altInput: true,
      altFormat: "F j, Y",
      minDate: "today",
      disableMobile: true,
      locale: {
        firstDayOfWeek: 1,
      },
      onChange: () => {
        // Триггерим событие change для пересчета цены
        this.checkoutDateTarget.dispatchEvent(
          new Event("change", { bubbles: true }),
        );
      },
    });

    // Загружаем заблокированные даты
    await this.loadBlockedDates();
  }

  async loadBlockedDates() {
    try {
      const response = await fetch(
        `/apartments/${this.apartmentIdValue}/blocked_dates`,
      );
      const data = await response.json();

      if (data.blocked_dates && data.blocked_dates.length > 0) {
        this.checkinInstance.set("disable", data.blocked_dates);
        this.checkoutInstance.set("disable", data.blocked_dates);
      }
    } catch (error) {
      console.error("Error loading blocked dates:", error);
    }
  }
}
