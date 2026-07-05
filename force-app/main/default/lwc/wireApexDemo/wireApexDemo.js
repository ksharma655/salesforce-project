import { LightningElement, api, wire } from 'lwc';
import getContacts from '@salesforce/apex/ContactControllerClass.getContact';
export default class WireApexDemo extends LightningElement {
    @api recordId; 

    @wire(getContacts,{accId: '$recordId'})
    contacts;
}