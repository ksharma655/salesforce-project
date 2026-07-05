import { LightningElement,api} from 'lwc';

export default class ChildComp extends LightningElement {
   @api nameChange = "Karan";

   @api handleChangeValue(){
        this.nameChange = "Sharma";
    }
}