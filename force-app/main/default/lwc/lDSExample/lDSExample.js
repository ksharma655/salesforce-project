import { LightningElement } from 'lwc';
import NAME_FIELD from '@salesforce/schema/Account.Name';
import RATING_FIELD from '@salesforce/schema/Account.Rating';
export default class LDSExample extends LightningElement {

    fields = [NAME_FIELD, RATING_FIELD];
}