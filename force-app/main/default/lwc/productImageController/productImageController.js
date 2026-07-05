import { LightningElement, api, wire } from 'lwc';
import getProductImageData from '@salesforce/apex/ProductImageController.getProductImageData';

export default class ProductImage extends LightningElement {
    @api recordId;
    productImageData;

    @wire(getProductImageData, { productId: '$recordId' })
    wiredProductImageData({ error, data }) {
        if (data) {
            this.productImageData = data;
            console.log('images is-->'+this.productImageData);
        } else if (error) {
            console.error(error);
        }
    }
}