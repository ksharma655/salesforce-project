import { LightningElement, track } from 'lwc';

export default class SavingsTab extends LightningElement {
    // Dropdown options for loan types
    loanOptions = [
        { label: 'Loan', value: 'Loan' },
        { label: 'Cash', value: 'Cash' },
        { label: 'Lease', value: 'Lease' }
    ];

    // Default selected option
    @track selectedOption = 'Loan';

    // Mocked data for calculations
    electricBillWithoutSolar = 339;
    electricBillWithSolar = 117;
    electricBillSavings = 222;

    electricityCostWithoutSolar = 0.447;
    electricityCostWithSolar = 0.363;

    totalSavings = 20496;

    connectedCallback(){
        console.log("In connected callback");
    }

    // Handle dropdown value change
    handleOptionChange(event) {
        this.selectedOption = event.detail.value;

        // Update savings dynamically for demo purposes
        if (this.selectedOption === 'Cash') {
            this.electricBillSavings = 250; // Adjusted value
        } else if (this.selectedOption === 'Lease') {
            this.electricBillSavings = 200;
        } else {
            this.electricBillSavings = 222; // Default value
        }
    }
}