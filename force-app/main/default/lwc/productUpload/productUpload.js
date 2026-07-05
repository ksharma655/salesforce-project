import { LightningElement } from 'lwc';
import uploadFile from '@salesforce/apex/productControllerClass.uploadFile';

export default class ProductUpload extends LightningElement {
    //csvContent = '';
    fileContents;

    handleFileSelect(event) {
        let file = event.target.files[0];
        let reader = new FileReader();
        reader.onload = () => {
            this.fileContents = reader.result;
        };
        reader.readAsText(file);
    }

    handleUploadClick() {
        uploadFile({ csvBody: this.fileContents })
        
            .then(result => {

                console.log('Upload successful');
            })
            .catch(error => {
                console.error(error);
            });
    }
}