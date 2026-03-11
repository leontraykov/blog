import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = [
    "checkinDate",
    "checkoutDate",
    "guestsField",
    "nights",
    "nightlyRate",
    "guestsDisplay",
    "totalPrice",
  ];
  static values = {
    nightlyRate: Number,
  };

  connect() {
    this.updateTotal();
  }

  updateTotal() {
    const checkinDate = this.checkinDateTarget.value;
    const checkoutDate = this.checkoutDateTarget.value;
    const guests = parseInt(this.guestsFieldTarget.value) || 1;

    // Update guests display
    this.guestsDisplayTarget.textContent = guests;

    if (!checkinDate || !checkoutDate) {
      this.nightsTarget.textContent = "0";
      this.totalPriceTarget.textContent = "$0";
      return;
    }

    const checkin = new Date(checkinDate);
    const checkout = new Date(checkoutDate);

    // Calculate nights difference
    const timeDiff = checkout - checkin;
    const nights = Math.ceil(timeDiff / (1000 * 60 * 60 * 24));

    if (nights < 1) {
      this.nightsTarget.textContent = "0";
      this.totalPriceTarget.textContent = "$0";
      return;
    }

    const total = nights * this.nightlyRateValue;

    this.nightsTarget.textContent = nights;
    this.nightlyRateTarget.textContent = `$${this.nightlyRateValue.toLocaleString()}`;
    this.totalPriceTarget.textContent = `$${total.toLocaleString()}`;
  }
}
