import { LightningElement,track } from 'lwc';
import fetchContactss from '@salesforce/apex/AssignmentPaginationClass.fetchContactss';

export default class AssignmentPaginationTest extends LightningElement {

    @track records = [];
    @track columns = [];
    //recordsToDisplay = [];
     totalRecords = 0;

    connectedCallback(){
        this.columns = [{
            label: 'Name',
            fieldName: 'Name'
        },
        {
            label: 'Email',
            fieldName: 'Email'
        },
        {
            label: 'Phone',
            fieldName: 'Phone'
        },
        {
            label: 'Title',
            fieldName: 'Phone'
        },
    ];
    fetchContactss()
    .then((result) => {
        if(result != null){
            console.log('result is---->'+JSON.stringify(result));
            this.records =  result;
            this.totalRecords = result.length;
        }
    })
    .catch((error) => {
        console.log('error while fetch contact--->'+JSON.stringify(error));
    });
    }

    
}