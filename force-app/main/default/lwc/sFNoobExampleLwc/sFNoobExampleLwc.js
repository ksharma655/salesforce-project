import { LightningElement } from 'lwc';
import {showToastEvent} from 'lightning/platformShowToastEvent';
export default class SFNoobExampleLwc extends LightningElement {

    myTitle = "First LWC";

    connectedCallback(){
        //let callMyFunction = this.myFunction(10,2);
        //window.alert("callMyFunction--->"+callMyFunction);
    }

    myFunction(Divident,Divisor){
        return (Divident/Divisor);
    }
}