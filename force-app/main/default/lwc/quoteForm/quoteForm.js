import { LightningElement, track } from 'lwc';

export default class QuoteForm extends LightningElement {
    @track moduleType = '';
    @track monitoring = '';
    @track storageQty = 0;
    @track evCharger = '';
    @track evOutlet = 0;
    @track critterGuard = false;

    moduleOptions = [
        { label: '365W U365-BLK-QC', value: '365W U365-BLK-QC' },
        { label: '370W U370-BLK-QC', value: '370W U370-BLK-QC' },
    ];
    monitoringOptions = [
        { label: 'PV56 Monitoring Kit', value: 'PV56 Monitoring Kit' },
        { label: 'PV72 Monitoring Kit', value: 'PV72 Monitoring Kit' },
    ];

    handleInputChange(event) {
        const field = event.target.label.toLowerCase().replace(' ', '');
        this[field] = event.target.type === 'checkbox' ? event.target.checked : event.target.value;
    }

    closeModal() {
        const closeEvent = new CustomEvent('closemodal');
        this.dispatchEvent(closeEvent);
    }

    saveQuote() {
        const newQuote = {
            moduleType: this.moduleType,
            monitoring: this.monitoring,
            storageQty: this.storageQty,
            evCharger: this.evCharger,
            evOutlet: this.evOutlet,
            critterGuard: this.critterGuard,
        };
        const saveEvent = new CustomEvent('savequote', { detail: newQuote });
        this.dispatchEvent(saveEvent);
    }
}