import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = [
    "pickupDate",
    "returnDate",
    "rentalDays",
    "dailyRate",
    "totalPrice",
  ];
  static values = {
    dailyRate: Number,
  };

  connect() {
    this.updateTotal();
  }

  updateTotal() {
    const pickupDate = this.pickupDateTarget.value;
    const returnDate = this.returnDateTarget.value;

    if (!pickupDate || !returnDate) {
      this.rentalDaysTarget.textContent = "0";
      this.totalPriceTarget.textContent = "$0";
      return;
    }

    const pickup = new Date(pickupDate);
    const returnDt = new Date(returnDate);

    // Calculate days difference
    const timeDiff = returnDt - pickup;
    const days = Math.ceil(timeDiff / (1000 * 60 * 60 * 24));

    if (days < 1) {
      this.rentalDaysTarget.textContent = "0";
      this.totalPriceTarget.textContent = "$0";
      return;
    }

    const total = days * this.dailyRateValue;

    this.rentalDaysTarget.textContent = days;
    this.dailyRateTarget.textContent = `$${this.dailyRateValue.toLocaleString()}`;
    this.totalPriceTarget.textContent = `$${total.toLocaleString()}`;
  }
}
