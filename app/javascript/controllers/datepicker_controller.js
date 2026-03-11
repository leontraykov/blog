import { Controller } from "@hotwired/stimulus";
import flatpickr from "flatpickr";

export default class extends Controller {
  static targets = ["dateField"];
  static values = {
    tourId: String,
  };

  connect() {
    this.initializeFlatpickr();
  }

  disconnect() {
    if (this.flatpickrInstance) {
      this.flatpickrInstance.destroy();
    }
  }

  async initializeFlatpickr() {
    // Инициализируем flatpickr с базовыми настройками
    this.flatpickrInstance = flatpickr(this.dateFieldTarget, {
      dateFormat: "Y-m-d", // Формат для отправки на сервер
      altInput: true, // Показываем красивый формат пользователю
      altFormat: "F j, Y", // "October 10, 2025"
      minDate: "today",
      disableMobile: true, // ВАЖНО: отключаем нативный picker на мобильных
      disable: [], // Сначала все даты доступны
      locale: {
        firstDayOfWeek: 1, // Неделя начинается с понедельника
      },
    });

    // Загружаем доступные даты
    await this.loadAvailableDates();
  }

  async loadAvailableDates() {
    try {
      const response = await fetch(
        `/tours/${this.tourIdValue}/available_dates`,
      );
      const data = await response.json();

      if (data.available_dates && data.available_dates.length > 0) {
        // Включаем только доступные даты
        this.flatpickrInstance.set("enable", data.available_dates);
      } else {
        // Если нет доступных дат, показываем сообщение
        this.showNoAvailabilityWarning();
      }
    } catch (error) {
      console.error("Error loading available dates:", error);
    }
  }

  showNoAvailabilityWarning() {
    const warning = document.createElement("div");
    warning.className =
      "mt-2 text-sm text-red-600 bg-red-50 border border-red-200 rounded-lg p-3";
    warning.textContent = "No available dates for this tour at the moment.";
    this.dateFieldTarget.parentElement.appendChild(warning);
    this.dateFieldTarget.disabled = true;
  }
}
