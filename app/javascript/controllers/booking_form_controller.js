import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = [
    "adultsField",
    "childrenField",
    "adultsDisplay",
    "childrenDisplay",
    "adultsTotal",
    "childrenTotal",
    "totalPrice",
    "submitButton",
  ];
  static values = {
    adultPrice: Number,
    childPrice: Number,
  };

  connect() {
    this.updateTotal();
  }

  updateTotal() {
    const adults = parseInt(this.adultsFieldTarget.value) || 0;
    const children = parseInt(this.childrenFieldTarget.value) || 0;

    const adultsTotal = adults * this.adultPriceValue;
    const childrenTotal = children * this.childPriceValue;
    const total = adultsTotal + childrenTotal;

    this.adultsDisplayTarget.textContent = adults;
    this.childrenDisplayTarget.textContent = children;
    this.adultsTotalTarget.textContent = `$${adultsTotal.toLocaleString()}`;
    this.childrenTotalTarget.textContent = `$${childrenTotal.toLocaleString()}`;
    this.totalPriceTarget.textContent = `$${total.toLocaleString()}`;
  }
}
