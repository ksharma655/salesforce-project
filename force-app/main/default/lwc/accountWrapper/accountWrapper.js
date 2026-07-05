import { LightningElement,wire } from 'lwc';
import getWrapedAccount from '@salesforce/apex/AccountWrapperController.getWrapedAccount';

export default class AccountWrapper extends LightningElement {

    accountList = [];

    columns = [
        {label: 'Account Name', fieldName: 'accName' ,type: 'text'},
        {label: 'Number of Contact', fieldName: 'numberOfContacts', type: 'Number'}
    ];

    @wire(getWrapedAccount)
    wiredAccount({error,data}){
        if(data) {
            this.accountList = data.map(item => ({
                accId: item.acc.Id,
                accName: item.acc.Name,
                numberOfContacts: item.numberOfContacts,
                isSelected: item.isSelected
            }));
            console.log('Account list is--->>'+this.accountList);
        } else if(error){
            console.error('Error Fetching wrapper data',error);
        }
    }

    handleRowSelection(event){
        const selectedRow = event.deteil.selectedRows;
        console.log('selected account is',selectedRow);
    }
}