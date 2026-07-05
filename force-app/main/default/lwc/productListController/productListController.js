import { LightningElement, track } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
//import {ProductRecordViewForm} from '@salesforce/ProductRecordViewForm';
import getProductsAndFiles from '@salesforce/apex/productControllerClass.getProductsAndFiles';

export default class productListController extends NavigationMixin (LightningElement) {

    /*-- For getting files---*/
    @track fileList = [];
    connectedCallback(){
        getProductsAndFiles()
        .then(data => {
            this.fileList = data
            this.fileList.forEach(file => {
                console.log("My Family >> ", file.product.Family);
                //alert("My Family >> ", file.product.Family);
            });
            console.log('Fields are-->', JSON.stringify(this.fileList));
        }).catch(error =>{
            console.log(error);
        });
        console.log('Hello');
    }
    handleImageClick(event) {
        const productId = event.target.dataset.productId;
        const title = event.target.title;
        console.log('Title : ', title);
        console.log('product id is-->',productId);
        const newUrl = '/product-details-page?recordId=' + productId;
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes: {
                recordId: productId,
                actionName: 'view',
                url: newUrl 
            }
        });
    }

    /*handleLikeClick(event) {
        const fileId = event.target.dataset.fileId;
        // Update 'liked' property of the file that was clicked
        this.fileList = this.fileList.map(file => {
            console.log('like id is-->',JSON.stringify(this.fileList));
            if (file.product.Id === fileId) {
                return {...file, liked: true};
            }
            return file;
        });
    }*/

}