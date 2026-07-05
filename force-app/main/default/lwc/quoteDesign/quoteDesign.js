import { LightningElement, track } from 'lwc';

export default class QuoteDesign extends LightningElement {
    @track activeTab = 'design';
    @track isDesignTab = false;
    @track isSavingsTab = false;
    @track isProposalTab = false;
    // @track isDesignTab = true;
    // @track isSavingsTab = true;
    // @track isProposalTab = true;

    handleTabActive(event) {
        console.log("Inside event");
        const activeTabValue = event.target.value;
        //this.isDesignTab = false;
        //this.isSavingsTab = false;
        //this.isProposalTab = false;

        if(activeTabValue === 'design'){
            console.log("Inside design");
            this.isDesignTab = true;
        }else if (activeTabValue === 'savings'){
            console.log("Inside savings");
            this.isSavingsTab = true;
        }else if (activeTabValue === 'proposal'){
            console.log("Inside proposal");
            this.isProposalTab = true;
        }
    }
}