/*---Name ---> Karan Sharma----*/

import { LightningElement,track} from 'lwc';
import getFiles from '@salesforce/apex/SalesforceToSalesforceIntegration.getFiles';
import uploadFile from "@salesforce/apex/SalesforceToSalesforceIntegration.uploadFile";

export default class SalesforceToSalesforceIntegration extends LightningElement {
    @track isShowModal = false;
    @track allFiles;
    fileData
    connectedCallback(){
        getFiles({}).then(res=>{
            this.allFiles = JSON.parse(res);  
            console.log('all files are-->'+this.allFiles);  
        }).catch(error => {
            console.log(error);
        });
    }
    
    showModalBox() {  
        this.isShowModal = true;
    }

    hideModalBox() {  
        this.isShowModal = false;
    }
    openfileUpload(event) {
        const file = event.target.files[0]
        var reader = new FileReader()
        reader.onload = () => {
            var base64 = reader.result.split(',')[1]
            this.fileData = {
                'filename': file.name,
                'base64': base64,
            }
        }
        reader.readAsDataURL(file)
    }
    handleClick(){
        const {filename,base64} = this.fileData;
        uploadFile({base64,filename}).then(result=>{
            if(result==='success'){
                getFiles({}).then(res=>{
                    this.allFiles = JSON.parse(res);
                    console.log('after upload all files are-->'+this.allFiles);
                    this.connectedCallback();
                });
            }
        });
    }
}