import { LightningElement, track } from 'lwc';

export default class ModalShowAndHide extends LightningElement {
    @track showModal = false;

    connectedCallback() {
        document.addEventListener("keydown", this.handleEscapeKey.bind(this));
    }

    handleEscapeKey(event){
        //check if the escape key was pressed and if the modal is open
        if(event.key === 'Escape' && this.openModal){
            //close the modal
            this.closeModal();
        }
    }

    openModal() {
        this.showModal = true;
    }

    closeModal() {
        this.showModal = false;
    }
}