import { LightningElement } from 'lwc';
import My_Resource from '@salesforce/resourceUrl/BMlogo';
export default class ProjectBoard extends LightningElement {
    BMlogo = My_Resource;

    handleTabClick(event) {
        const tab = event.target.dataset.tab;
        console.log('Tab clicked is-->',tab);
        const elementToFocus = this.template.querySelector(`.${tab}`);
        console.log('Focus changed to--->',elementToFocus);
        elementToFocus.focus();
      }
}