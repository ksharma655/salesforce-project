import { LightningElement, track } from 'lwc';

export default class QuoteList extends LightningElement {
    @track isModalOpen = false; // Controls modal visibility
    @track moduleType = '';
    @track shadingMeasurementDate = '';
    @track monitoring = '';
    @track mounting = '';


    @track quotes = [
        {
            id: '001',
            contractNumber: '12345',
            description: 'Sample Quote',
            storageSystem: 'PV56 Monitoring',
            expirationDate: '2024-11-30',
            contractSigned: 'Yes',
            type: 'loan',
            status: 'locked',
        },
        {
            id: '002',
            contractNumber: '67890',
            description: 'Another Quote',
            storageSystem: 'Battery Backup',
            expirationDate: '2024-12-15',
            contractSigned: 'No',
            type: 'loan',
            status: 'locked',
        },
    ];

    @track quotecolumns = [
        { label: 'Contract #', fieldName: 'contractNumber', type: 'text' },
        { label: 'Description', fieldName: 'description', type: 'text' },
        { label: 'Storage System', fieldName: 'storageSystem', type: 'text' },
        { label: 'Expiration Date', fieldName: 'expirationDate', type: 'date' },
        { label: 'Contract Signed', fieldName: 'contractSigned', type: 'text' },
        { label: 'Type', fieldName: 'type', type: 'text' },
        { label: 'Status', fieldName: 'status', type: 'text'},
        { 
            type: 'button-icon',
            typeAttributes: {
                iconName: 'utility:download',
                title: 'Download Quote',
                variant: 'bare',
                class: 'slds-m-left_x-small',
            },
        },
        { 
            type: 'button-icon',
            typeAttributes: {
                iconName: 'utility:file',
                title: 'File Quote',
                variant: 'bare',
                class: 'slds-m-left_x-small',
            },
        },
        { 
            type: 'button-icon',
            typeAttributes: {
                iconName: 'utility:preview',
                title: 'Preview Quote',
                variant: 'bare',
                class: 'slds-m-left_x-small',
            },
        },
    ];
    // Dropdown options
    monitoringOptions = [
        { label: 'PV56 Monitoring Kit', value: 'PV56 Monitoring Kit' },
        { label: 'Basic Monitoring Kit', value: 'Basic Monitoring Kit' }
    ];
    mountingOptions = [
        { label: 'Invisimount', value: 'Invisimount' },
        { label: 'Surface Mount', value: 'Surface Mount' }
    ];

    // Handle "Create New Quote" button click
    handleCreateNewQuoteClick() {
        this.isModalOpen = true;
    }

    // Handle input changes in modal
    handleInputChange(event) {
        const fieldName = event.target.label.replace(/\s/g, '').toLowerCase();
        this[fieldName] = event.target.value;
    }

    // Handle close modal
    handleCloseModal() {
        this.isModalOpen = false;
    }

    // Handle save logic
    handleSave() {
        console.log('Save clicked. Data:', {
            moduleType: this.moduleType,
            shadingMeasurementDate: this.shadingMeasurementDate,
            monitoring: this.monitoring,
            mounting: this.mounting
        });
        this.isModalOpen = false;
    }
    @track agreements = [
        {
            id: '001',
            contractNumber: '12345',
            agreement: 'Sample Quote',
            type: 'PV56 Monitoring',
            data: '2024-11-30',
            status: 'Yes',
            document: 'loan',
        },
    ];
    @track agreementcolumns = [
        { label: 'Contract', fieldName: 'contractNumber', type: 'text' },
        { label: 'Agreement Name', fieldName: 'agreement', type: 'text' },
        { label: 'Type', fieldName: 'type', type: 'text' },
        { label: 'Data Sent', fieldName: 'data', type: 'date' },
        { label: 'Status', fieldName: 'status', type: 'text'},
        { label: 'Document', fieldName: 'document', type: 'text' },
        
        
    ];

    @track residential = [
        {
            id: '001',
            project: '12345',
            name: 'Sample Quote',
            datecreated: '2024-11-30',
            status: 'Yes',
            operationdate: '2024-11-30',
        },
    ];
    @track residentialcolumns = [
        { label: 'Project#', fieldName: 'project', type: 'text' },
        { label: 'Name', fieldName: 'name', type: 'text' },
        { label: 'Date Created', fieldName: 'datecreated', type: 'date' },
        { label: 'Status', fieldName: 'status', type: 'text'},
        { label: 'Operation Cut Off Date', fieldName: 'operationdate', type: 'date' },
        
    ];
}