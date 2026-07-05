import { LightningElement, track } from 'lwc';

export default class CalandarComponent extends LightningElement {
  @track selectedMonth;
  @track months;
  @track calendarRows;

  connectedCallback() {
    this.months = [
      { label: 'January', value: '0' },
      { label: 'February', value: '1' },
      { label: 'March', value: '2' },
      { label: 'April', value: '3' },
      { label: 'May', value: '4' },
      { label: 'June', value: '5' },
      { label: 'July', value: '6' },
      { label: 'August', value: '7' },
      { label: 'September', value: '8' },
      { label: 'October', value: '9' },
      { label: 'November', value: '10' },
      { label: 'December', value: '11' }
    ];

    const today = new Date();
    this.selectedMonth = String(today.getMonth());
    this.updateCalendarRows(today);
  }

  handleMonthChange(event) {
    this.selectedMonth = event.detail.value;
    const today = new Date();
    today.setMonth(parseInt(this.selectedMonth, 10));
    this.updateCalendarRows(today);
  }

  handleNextMonth() {
    const today = new Date();
    today.setMonth(today.getMonth() + 1);
    this.selectedMonth = String(today.getMonth());
    this.updateCalendarRows(today);
  }

  handlePreviousMonth() {
    const today = new Date();
    today.setMonth(today.getMonth() - 1);
    this.selectedMonth = String(today.getMonth());
    this.updateCalendarRows(today);
  }

  updateCalendarRows(date) {
    const firstDayOfMonth = new Date(date.getFullYear(), date.getMonth(), 1);
    const firstDayOfWeek = firstDayOfMonth.getDay();
    const lastDayOfMonth = new Date(
      date.getFullYear(),
      date.getMonth() + 1,
      0
    ).getDate();

    let currentDay = 1 - firstDayOfWeek;
    const calendarRows = [];

    while (currentDay <= lastDayOfMonth) {
      const week = { key: currentDay, days: [] };
      for (let i = 0; i < 7; i++) {
        const day = {
          key: currentDay,
          dayNumber: currentDay > 0 && currentDay <= lastDayOfMonth ? currentDay : ''
        };
        week.days.push(day);
        currentDay++;
      }
      calendarRows.push(week);
    }

    this.calendarRows = calendarRows;
  }
}