import { LightningElement } from 'lwc';

export default class EnableDisableButtonCheckbox extends LightningElement {
    
    inputVal =true ;
    disableBtn;
    ischecked = true;

    handleChange(event){
      if(event.target.checked){
        this.disableBtn = true;
      }else{
        this.disableBtn = false;
      }
    }
}