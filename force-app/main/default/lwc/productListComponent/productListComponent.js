import { LightningElement, track } from 'lwc';
import getProductsAndFiles from '@salesforce/apex/MyProductController.getProductsAndFiles';

export default class ProductListComponent extends LightningElement {

    /*-- For getting files---*/
    @track fileList = [];
    connectedCallback(){
        getProductsAndFiles()
        .then(data => {
            // Add 'liked' property to each file object
            this.fileList = data.map(file => {
                return {...file, liked: false};
            });
            console.log('Fields are-->', JSON.stringify(this.fileList));
        }).catch(error =>{
            console.log(error);
        });
    }

    handleLikeClick(event) {
        const fileId = event.target.dataset.fileId;
        // Update 'liked' property of the file that was clicked
        this.fileList = this.fileList.map(file => {
            console.log('like id is-->',JSON.stringify(this.fileList));
            if (file.product.Id === fileId) {
                return {...file, liked: true};
            }
            return file;
        });
    }
}