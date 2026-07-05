import { LightningElement, api } from 'lwc';

export default class ApiDecoratorExample extends LightningElement {

    @api itemName = "Hello Karan";

    @api handleChangeValue(){
        this.itemName = "Salesforce demo new"
    }
}