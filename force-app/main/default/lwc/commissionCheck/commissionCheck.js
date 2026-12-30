import { LightningElement } from 'lwc';

export default class CommissionCheck extends LightningElement {
    premium = 40000;
    rate = 12;
    paid = 4500;
    get result() {
        const {premium, rate, paid} = this;
        if (![premium, rate, paid].every(Number.isFinite) ||
            premium < 0 || paid < 0 || rate < 0 || rate > 100) {
            return 'Enter valid amounts and a rate from 0 to 100.';
        }
        const expected = Math.round(Math.round(premium * 100) *
            Math.round(rate * 100) / 10000);
        const cents = Math.round(paid * 100) - expected;
        const status = cents === 0 ? 'Matched' : cents < 0 ? 'Underpaid' : 'Overpaid';
        return status + ' | Expected USD ' + (expected / 100).toFixed(2);
    }
    update(event) {
        const field = event.target;
        const value = field.value !== '' && field.validity.valid
            ? Number(field.value) : NaN;
        if (field.name === 'premium') this.premium = value;
        if (field.name === 'rate') this.rate = value;
        if (field.name === 'paid') this.paid = value;
    }
}
