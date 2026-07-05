import { LightningElement, track, api } from 'lwc';
import getSelectedProductDetail from '@salesforce/apex/productControllerClass.getSelectedProductDetail';
import imageRecord from '@salesforce/apex/productControllerClass.imageRecord';
import imageDeleteRecord from '@salesforce/apex/productControllerClass.imageDeleteRecord';
//import SendEmail from '@salesforce/apex/productControllerClass.SendEmail';
import SendEmailTemplateWithTemplate from '@salesforce/apex/productControllerClass.SendEmailTemplateWithTemplate';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class ProductRecordViewForm extends LightningElement {

    /*-- For getting files---*/
    @api fileList = [];
    @api recordId;
    @track productName = '';
    @track productCode = '';
    @track productPrice = '';
    @track productDescription = '';
    @track productFamily = '';
    @track productImage = '';
    @track showDislikeButton = false;

    @track showEmailModal = false;
    @track emailList = [];
    @track emailInput = '';

    @track isShowModal = false;
     dataStore;
    
    connectedCallback() {
        const queryString = window.location.search;
        const urlParams = new URLSearchParams(queryString);
        this.recordId = urlParams.get('recordId');
        console.log('record id is-->',this.recordId);
        
        getSelectedProductDetail({recId:this.recordId})
        .then(data => {
            this.dataStore = data;
            this.productName = data.Name;
            console.log('product name-->',this.productName);
            this.productCode = data.ProductCode;
            console.log('product code-->',this.productCode);
            this.productPrice = data.Product_Price__c;
            console.log('product price-->',this.productPrice);
            this.productDescription = data.Description;
            console.log('product description-->',this.productDescription);
            this.productFamily = data.Family;
            console.log('product family-->',this.productFamily);
            
                this.productImage = '/sfc/servlet.shepherd/version/download/' + data.ContentDocumentLinks[0].ContentDocument.LatestPublishedVersionId;
                console.log('product image-->',this.productImage);
        
        })
        .catch(error => {
            console.log(error);
            this.showToast('Error', error.body.message, 'error');
        });
    }  
    handleLike(event){
        this.showDislikeButton = true;
        //event.target.disabled = true;
        //this.template.querySelector ('.Dislike').disabled = false;
        const imgId = this.recordId;
        console.log('selected image id is-->',imgId);
        const imgName = 'Karan test 1';
        imageRecord({imgName:imgName,recId:imgId})
        .then(data=>{
            console.log('created');
        })
    }
    handleDisLike(event){
        this.showDislikeButton = false;
        //event.target.disabled = true;
        //this.template.querySelector ('.Like').disabled = false;
        const imgId = this.recordId;
        console.log('selected image id is-->',imgId);
        imageDeleteRecord({recId:imgId})
        .then(data=>{
            console.log('deleted successfully');
        })
    }

    get isDislikeAvailable() {
        return this.showDislikeButton == true;
    }

    get isLikeAvailable() {
        return this.showDislikeButton == false;
    }

    showModalBox() {  
        this.isShowModal = true;
    }

    hideModalBox() {  
        this.isShowModal = false;
    }
    /*handleSendEmail(event){
        var inputEmail = this.template.querySelector('lightning-input').value;
        console.log('input email is-->',inputEmail);
        const productinfoTomail = JSON.stringify(this.dataStore);
        SendEmail({EmailList:inputEmail,productInfo:productinfoTomail.Name})
        .then(data=>{
            console.log('email sent successfully');
        })
    }*/
    handleSendEmail(event){
        var inputEmail = this.template.querySelector('lightning-input').value;
        console.log('input email is-->',inputEmail);
        const productinfoTomail = JSON.stringify(this.dataStore);
        const imgId = this.recordId;
        SendEmailTemplateWithTemplate({emailList:inputEmail, whatId:imgId})
        .then(data=>{
            console.log('email sent successfully');
        })
    }
}