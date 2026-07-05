import { LightningElement, track, wire} from 'lwc';
//Import our Apex method

import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import returnFieldValues from '@salesforce/apex/projectFormClass.returnFieldValues';
import assignUser from '@salesforce/apex/projectFormClass.assignUser';

export default class ProjectForm extends LightningElement {
 
    @track firstName;
    @track lastName;
    @track ssn;
    @track phone;
    @track email;
    @track loan;

    @track caseRecord = {
        'FirstName' : '',
        'LastName' : '',
        'SerialNumber' : '',
        'Phone' : '',
        'Email' : ''
    };

    fields = ['Status', 'Origin'];
    values = ['New', 'Web'];
    criteria = new Set();
    checkBoxLabels = [];
    selectedValue = '';
    //@track selectedCheckbox = [];
    @track showSpinner = false;

    connectedCallback(){
        returnFieldValues()
            .then(result => {
                this.checkBoxLabels = result.support_page_checkboxes.split(";");
            })
            .catch(error => {
                console.log('error is--->'+error);
            })
    }
     
    handleChange(event) {
        if(event.target.name == 'firstName'){
            this.caseRecord['FirstName'] = event.detail.value;
            this.firstName = event.detail.value;
        } else if(event.target.name == 'lastName'){
            this.caseRecord['LastName'] = event.detail.value;
            this.lastName = event.detail.value;
        } else if(event.target.name == 'ssn'){
            this.caseRecord['SerialNumber'] = event.detail.value;
            this.ssn = event.detail.value;
        } else if(event.target.name == 'phone'){
            this.caseRecord['Phone'] = event.detail.value;
            this.phone = event.detail.value;
        } else if(event.target.name == 'email'){
            this.caseRecord['Email'] = event.detail.value;
            this.email = event.detail.value;
        }
        // else if(event.target.name == 'loan'){
        //     caseRecord['FirstName'] = event.detail.value;
        //     this.loan = event.detail.value;
        // }
        console.log('this.caseRecord : ', JSON.stringify(this.caseRecord));
    }
 
    handleSpinner(){
        this.showSpinner = !this.showSpinner;
    }
 
    ShowToast(title, message, variant, mode){
        const evt = new ShowToastEvent({
            title: title,
            message:message,
            variant: variant,
            mode: mode
        });
        this.dispatchEvent(evt);
    }

    getCheckedLabels(event) {
        console.log(event.target.label);
        console.log(event.target.checked);
        
        if (event.target.checked) {
            this.criteria.add(event.target.label);
        }
        else if(!event.target.checked) {
            this.criteria.delete(event.target.label);
        }
        // if(event.target.checked && !this.checkBoxLabels.includes(event.target.label)) {
        //     // this.checkBoxLabels.push(event.target.label);
        //     this.criteria.add(event.target.label);
        // }
        // else {
        //     // this.checkBoxLabels.splice(this.checkBoxLabels.indexOf(event.target.label), 1);
        //     this.criteria.delete(event.target.label);
        // }
        // console.log('Value : ', event.target.label, event.target.checked);
        // //let selcheck = new set();
        // console.log('check check--> : ');
        // this.selectedCheckbox.forEach((element) => {
        //     selcheck.add(element);
        //     console.log('show checkbox--> : ');
        // });
        // //let selcheck = new set(this.selectedCheckbox);
        // let allcheck = new set();
        // if(event.target.checked == true && (!selcheck.has(event.target.label))){
        //     allcheck.add(event.target.label);
        //     console.log('if is--> : ');
        // }
        // if(event.target.checked == false && (selcheck.has(event.target.label))){
        //     allcheck.delete(event.target.label);
        //     console.log('if second is--> : ');
        // }
        // let temp = [];
        // allcheck.forEach((element)=>{
        //     temp.push(element);
        // });
        // console.log('temp is-->',JSON.stringify(temp));

        // this.selectedCheckbox = temp;
        // console.log('checkbox-->',JSON.stringify(this.selectedCheckbox));
    }

    handleUserChange(event){
        console.log('case record : ', JSON.stringify(this.caseRecord));
        // console.log('Criteria : ', this.criteria);
        const selectedCheckBoxes = [...this.criteria];
        // console.log('Array of Criteria : ', arr);
        assignUser({
            payload: JSON.stringify(this.caseRecord),
            caseCriterias: selectedCheckBoxes
        }).then(result => {
            alert(result);
        }).catch(error => {
            console.log(error);
        });
    }

}