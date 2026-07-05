import getFiles from '@salesforce/apex/demoImageProduct.getFiles';
import { LightningElement } from 'lwc';

export default class DemoImageProduct extends LightningElement {
    imageUrl;

    connectedCallback() {
        getFiles()
        .then(result => {
            this.imageUrl = '/sfc/servlet.shepherd/version/download/'  + result.Id;
            console.log('image is-->'+this.imageUrl);
        })
        .catch(error => {
            console.log('Error getting the image', error);
        });
    }
}