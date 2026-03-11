import { Controller } from "@hotwired/stimulus";
import flatpickr from "flatpickr";

export default class extends Controller {
  static targets = ["pickupDate", "returnDate"];
  static values = {
    carId: String,
  };

  connect() {
    this.initializeFlatpickr();
  }

  disconnect() {
    if (this.pickupInstance) this.pickupInstance.destroy();
    if (this.returnInstance) this.returnInstance.destroy();
  }

  async initializeFlatpickr() {
    // Инициализируем flatpickr для даты получения
    this.pickupInstance = flatpickr(this.pickupDateTarget, {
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
          // Обновляем минимальную дату возврата
          const minReturnDate = new Date(selectedDates[0]);
          minReturnDate.setDate(minReturnDate.getDate() + 1);
          this.returnInstance.set("minDate", minReturnDate);

          // Если дата возврата раньше новой минимальной, очищаем
          if (this.returnDateTarget.value) {
            const returnDate = new Date(this.returnDateTarget.value);
            if (returnDate <= selectedDates[0]) {
              this.returnInstance.clear();
            }
          }
        }
      },
    });

    // Инициализируем flatpickr для даты возврата
    this.returnInstance = flatpickr(this.returnDateTarget, {
      dateFormat: "Y-m-d",
      altInput: true,
      altFormat: "F j, Y",
      minDate: "today",
      disableMobile: true,
      locale: {
        firstDayOfWeek: 1,
      },
    });

    // Загружаем заблокированные даты
    await this.loadBlockedDates();
  }

  async loadBlockedDates() {
    try {
      const response = await fetch(`/cars/${this.carIdValue}/blocked_dates`);
      const data = await response.json();

      if (data.blocked_dates && data.blocked_dates.length > 0) {
        this.pickupInstance.set("disable", data.blocked_dates);
        this.returnInstance.set("disable", data.blocked_dates);
      }
    } catch (error) {
      console.error("Error loading blocked dates:", error);
    }
  }
}
