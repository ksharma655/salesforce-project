import fetchFields from '@salesforce/apex/ClientSidePaginationController.fetchFields';
        import fetchObjects from '@salesforce/apex/ClientSidePaginationController.fetchObjects';
        import fetchRecords from '@salesforce/apex/ClientSidePaginationController.fetchRecords';
        import { LightningElement, track } from 'lwc';
        import { ShowToastEvent } from 'lightning/platformShowToastEvent';
        
        export default class ClientSidePaginationController extends LightningElement {
            /**
             * This field is used to toggle spinner
             */
            isLoading = false;
            /**
             * Contains list of SObject objects retrieved from apex
             */
            objectList = [];
            /**
             * Holds the API name of selected SObject in object picklist
             */
            selectedObject;
            /**
             * Contains list of field objects retrieved from apex
             */
            fieldList;
            /**
             * Holds list of selected fields
             */
            selectedFields;
            /**
             * Contains all the records of the selected SObject
             */
            recordList;
            /**
             * Cotains ids of all the records that's checkbox is checked
             */
            selectedRecords = [];
            /**
             * Contains Ids of all the selected records in a set
             */
            allSelectedRecords = new Set();
            /**
             * Contains records to be shown on the current page
             */
            currentPageRecords = [];
            /**
             * Contains list of API names of the fields to whose values to be fetched
             */
            fieldsToFetch;
            /**
             * Determines if Object picklist should be shown
             */
            showObjects = false;
            /**
             * Determines if Field Selection list should be shown
             */
            showFields = false;
            /**
             * Determines if the records should be shown
             */
            showRecords = false;
            /**
             * Column needed for lightning-datatable
             */
            columns = [];
            /**
             * Sort direction of the records
             */
            sortDirection = 'asc';
            /**
             * Fields by which records whould be sorted
             */
            sortBy = 'Id';
            /**
             * Number of records to be shown on a single page of the datatable
             */
            recordSize = '10';
            /**
             * Contains the value of current page number
             */
            currentPageNumber = '1';
            /**
             * Holds value of total number of pages in the pagination
             */
            totalPages;
            /**
             * Holds the value of name field of the SOBject. This variable is used to implement sorting.
             */
            nameField;
        
            /**
             * Connected callback has been used to fetch list of SObjects
             */
            connectedCallback() {
                this.isLoading = true;
                fetchObjects()
                    .then(data => {
                        this.objectList = data;
                        this.showObjects = true;
                        console.log(this.objectList);
                    }).catch(error => {
                        console.log('Error while fetching object list', error);
                    }).finally(() => {
                        this.isLoading = false;
                    });
            }
        
            /**
             * This method is used to fetch fields of an SObject from apex
             * @param {event} event 
             */
            handleObjectChange(event) {
                this.fieldList = [];
                this.selectedFields = [];
                this.columns = [];
                this.showRecords = false;
                this.selectedObject = event.detail.value;
                this.isLoading = true;
                fetchFields({objName: this.selectedObject})
                    .then(data => {
                        this.fieldList = data;
                        this.showFields = true;
                        console.log(this.fieldList);
                    }).catch(error => {
                        console.log('Error while fetching fields', error);
                    }).finally(() => {
                        this.isLoading = false;
                    });
            }
        
            /**
             * This method is used to update the value of selectedFields when it's value changes
             * @param {*} event 
             */
            handleFieldSelection(event) {
                this.selectedFields = event.detail.value;
                console.log(this.selectedFields);
                this.showRecords = false;
            }
        
            /**
             * This method is used to fetch records and populate columns values
             * @param {*} event 
             */
            handleProcessRecords(event) {
                this.isLoading = true;
                this.fieldsToFetch = [];
                this.columns = [];
                this.recordList = [];
                let currentFields = [];
                for (const field of this.selectedFields) {
                    for (const element of this.fieldList) {
                        if (field == element.value) {
                            if (element.type == 'name') {
                                this.nameField = element.value;
                                this.fieldsToFetch.unshift(field);
                                currentFields.unshift(element);
                            } else {
                                this.fieldsToFetch.push(field);
                                currentFields.push(element);
                            }
                        }
                    }
                }
                
                currentFields.forEach(e => {
                    let col = {};
                    if (e.type === 'name') {
                        col['label'] = e.label;
                        col['fieldName'] = 'nameUrl';
                        col['type'] = 'url';
                        col['typeAttributes'] = {
                            'label': {
                                'fieldName': e.value
                            },
                            'target': '_blank'
                        }
                        col['sortable'] = true;
                        this.columns.unshift(col);
                    } else {
                        col['label'] = e.label;
                        col['fieldName'] = e.value;
                        col['type'] = e.type;
                        col['sortable'] = true;
                        this.columns.push(col);
                    }
                });
                
                fetchRecords({objName: this.selectedObject, fieldList: this.fieldsToFetch})
                    .then(data => {
                        data.forEach(e => {
                            e['nameUrl'] = `/${e.Id}`;
                        });
                        this.recordList = data;
                        this.totalPages = Math.ceil(this.recordList.length * 1.0 / this.recordSize);
                        // let n = (this.totalPages < 3)? this.totalPages: 3;
                        this.getCurrentPageRecords(data);
                        if (this.recordList.length == 0) {
                            this.showToast();
                        } else {
                            this.showRecords = true;
                        }
                        console.log(data);
                    }).catch(error => {
                        console.log(error);
                    }).finally(() => {
                        this.isLoading = false;
                    });
            }
        
            /**
             * This method is used to handle record size change
             * @param {*} event 
             */
            handleRecordSizeChange(event) {
                this.recordSize = event.detail.value;
                this.totalPages = Math.ceil(this.recordList.length * 1.0 / this.recordSize);
                this.currentPageNumber = 1;
                this.getCurrentPageRecords(this.recordList);
            }
        
            /**
             * This method is used to get records to be shown on the current page
             * @param {*} records 
             */
            getCurrentPageRecords(records) {
                let result = [];
                // let n = (this.recordSize < records.length)? this.recordSize: records.length;
                let x = (this.currentPageNumber - 1) * this.recordSize;
                let y = ((this.currentPageNumber * this.recordSize) < records.length)? this.currentPageNumber * this.recordSize: records.length;
                while (x < y) {
                    result.push(records[x++]);
                }
                // for (let i = 0; i < n; i++) {
                //     result.push(records[i]);
                // }
                this.currentPageRecords = result;
                this.selectedRecords = [...this.allSelectedRecords];
            }
        
            /**
             * This method is used to sort the records
             * @param {*} event 
             */
            handleSort(event) {
                this.sortBy = event.detail.fieldName;
                this.sortDirection = event.detail.sortDirection;
                let wasNameField = false;
                if (this.sortBy === 'nameUrl') {
                    this.sortBy = this.nameField;
                    wasNameField = true;
                }
                this.recordList.sort((a, b) => {
                    if (a[this.sortBy] === b[this.sortBy]) {
                        return 0;
                    }
        
                    if (a[this.sortBy] === null || a[this.sortBy] === undefined) {
                        return 1;
                    }
        
                    if (b[this.sortBy] === null || b[this.sortBy] === undefined) {
                        return -1;
                    }
        
                    if (this.sortDirection === 'asc') {
                        return a[this.sortBy] > b[this.sortBy]? 1: -1;
                    }
        
                    if (this.sortDirection === 'desc') {
                        return a[this.sortBy] > b[this.sortBy]? -1: 1;
                    }
                });
                if (wasNameField) {
                    this.sortBy = 'nameUrl';
                }
                this.getCurrentPageRecords(this.recordList);
            }
        
            /**
             * This method is used to enable navigation to different pages
             */
            handleNavigation(event) {
                let button = event.target.label;
                if (button === 'First') {
                    this.currentPageNumber = 1;
                }
                else if (button === 'Last') {
                    this.currentPageNumber = this.totalPages;
                }
                else if (button === 'Previous') {
                    if (this.currentPageNumber > 1) {
                        this.currentPageNumber = parseInt(this.currentPageNumber) - 1;
                    }
                }
                else if (button === 'Next') {
                    if (this.currentPageNumber < this.totalPages) {
                        this.currentPageNumber = parseInt(this.currentPageNumber) + 1;
                    }
                }
                this.getCurrentPageRecords(this.recordList);
            }
        
            /**
             * This method is used to handle page jump
             */
            handlePageNumberChange(event) {
                event.preventDefault();
                console.log(event);
                let x = event.detail.value;
                console.log(x);
                if (isNaN(x) || isNaN(parseFloat(x)) || !Number.isInteger(parseFloat(x)) || x < 1) {
                    x = 1;
                }
                else if(x > this.totalPages) {
                    console.log('Entered else block');
                    x = this.totalPages;
                }
                this.currentPageNumber = x;
                console.log(this.currentPageNumber);
                this.getCurrentPageRecords(this.recordList);
            }
        
            handleRecordSelection(event) {
                let currentPageSelectedRecords = new Set();
                event.target.getSelectedRows().forEach(e => {
                    currentPageSelectedRecords.add(e.Id);
                });
        
                this.currentPageRecords.forEach(e => {
                    if (!currentPageSelectedRecords.has(e.Id) && this.allSelectedRecords.has(e.Id)) {
                        this.allSelectedRecords.delete(e.Id);
                    }
                    else if (currentPageSelectedRecords.has(e.Id)) {
                        this.allSelectedRecords.add(e.Id);
                    }
                });
                this.selectedRecords = [...this.allSelectedRecords];
            }
        
            /**
             * This method is used to show toast when No Records are available to show
             */
            showToast() {
                let event = new ShowToastEvent({
                    'title': 'No Data',
                    'message': 'The current SObject does not contains any record',
                    'variant': 'warning',
                    'mode': 'dismissible'
                });
                this.dispatchEvent(event);
            }
        
            /**
             * It is used to determine whether the 'Process Button' should be enabled or disabled
             */
            get isProcessingDisabled() {
                return this.selectedFields == null || this.selectedFields.length == 0;
            }
        
            /**
             * This method is used to return list of pageSize options
             */
            get recordSizeOptions() {
                return [
                    {'label': '2', 'value': '2'},
                    {'label': '5', 'value': '5'},
                    {'label': '10', 'value': '10'},
                    {'label': '15', 'value': '15'},
                    {'label': '20', 'value': '20'},
                    {'label': '30', 'value': '30'},
                    {'label': '50', 'value': '50'}
                ];
            }
        
            get totalPages() {
                return Math.ceil(this.recordList.length * 1.0 / this.recordSize);
            }
        
            get isPreviousDisabled() {
                return this.currentPageNumber == null || this.currentPageNumber == undefined || this.currentPageNumber <= 1;
            }
        
            get isNextDisabled() {
                return this.totalPages == undefined || this.totalPages == null || this.currentPageNumber >= this.totalPages;
            }
        }