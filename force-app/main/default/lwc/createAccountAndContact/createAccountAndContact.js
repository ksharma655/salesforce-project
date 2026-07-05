import { LightningElement, track } from 'lwc';
import createAccountWithContact from '@salesforce/apex/AccountContactController.createAccountWithContact';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';

export default class CreateAccountAndContact extends NavigationMixin(LightningElement) {
    @track accountName = '';
    @track phone = '';

    // Handle input changes for Account Name and Phone
    handleInputChange(event) {
        const fieldName = event.target.label === 'Account Name' ? 'accountName' : 'phone';
        this[fieldName] = event.target.value;
        console.log(`Updated ${fieldName}: ${this[fieldName]}`);
    }

    // Handle cancel action (optional)
    handleCancel() {
        // Reset fields or close modal logic here
        this.accountName = '';
        this.phone = '';
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Action Cancelled',
                message: 'No data was saved.',
                variant: 'info',
            })
        );
    }

    // Handle save action
    handleSave() {
        // Validate required fields
        if (!this.accountName) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: 'Account Name is required.',
                    variant: 'error',
                })
            );
            return;
        }

        // Prepare Account Data
        const accountData = {
            Name: this.accountName,
            Phone: this.phone,
        };
        console.log('Serialized Account Data:', JSON.stringify(accountData));
        console.log('Account Data:', accountData);
        // Call Apex method
        createAccountWithContact({ accountData: JSON.stringify(accountData) })
            .then((accountId) => {
                // Show success toast
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Success',
                        message: 'Account and Contact created successfully',
                        variant: 'success',
                    })
                );

                // Redirect to newly created Account record
                this[NavigationMixin.Navigate]({
                    type: 'standard__recordPage',
                    attributes: {
                        recordId: accountId,
                        actionName: 'view',
                    },
                });

                // Clear input fields
                this.accountName = '';
                this.phone = '';
            })
            .catch((error) => {
                // Show error toast
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error',
                        message: error.body.message || 'An error occurred.',
                        variant: 'error',
                    })
                );
            });
    }
}