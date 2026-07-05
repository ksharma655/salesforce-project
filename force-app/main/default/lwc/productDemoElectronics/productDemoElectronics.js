import { LightningElement, track } from 'lwc';
import getProductsAndFiles from '@salesforce/apex/productControllerClass.getProductsAndFiles';

export default class ProductDemoElectronics extends LightningElement {

    /*-- For getting files---*/
    @track fileList = [];

    connectedCallback(){
        console.log('url',window.location.href);
        getProductsAndFiles()
        .then(data => {
            console.log('family is-->',data[0].product.Family);
            //this.fileList = data
            let temp = [];
            let temp2 = [];
            temp = data;
            //console.log('data is');
            temp.forEach(file => {
                //console.log("My Family >> ", file.product.Family);
                if(file.product.Family === 'Grocery'){
                    console.log('file is',file);
                    temp2 = file;
                }
                
                //alert("My Family >> ", file.product.Family);
            });
            //console.log('temp2 is-->',JSON.stringify(temp2));
            this.fileList = temp2;
            console.log('file is-->',JSON.stringify(this.fileList));
            //console.log('Fields are-->', JSON.stringify(this.fileList));

        }).catch(error =>{
            console.log(error);
        });
        console.log('Hello');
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