import { LightningElement } from 'lwc';

export default class ApiDecoratorExampleParent extends LightningElement {

    handleClick(){
        this.template.querySelector("c-api-decorator-example").handleChangeValue();
    }
}