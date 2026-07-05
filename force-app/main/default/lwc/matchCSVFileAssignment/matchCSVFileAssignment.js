import { LightningElement,track } from 'lwc';

export default class MatchCSVFileAssignment extends LightningElement {

    @track fileDetails;
    @track headerOptions1 = [];
    @track headerOptions2 = [];
    @track selectedHeader1;
    @track selectedHeader2;

    handleUpload() {
        //console.log('inside handle upload');
        const fileInput = this.template.querySelector('input[type="file"]');
        fileInput.click();
    }

    handleFile(event) {
        console.log('inside handle file');
        console.log('test-->'+JSON.stringify(event.values));
        const file = event.target.files[0];
        console.log('file is-->'+JSON.stringify(file));
        if (file) {
            console.log('inside file');
            const reader = new FileReader();
            reader.onload = () => {
                this.fileDetails = reader.result;
                this.processCSV();
            };
            reader.readAsText(file);
        }
    }

    processCSV() {
        console.log('processCSV Called');
        const allTextLines = this.fileContents.split(/\r\n|\n/);
        console.log('allTextLines--->>'+allTextLines);
        const headers = allTextLines[0].split(',');
        console.log('headers is--->>'+headers);
        this.headerOptions1 = headers.map(header => ({ label: header, value: header }));
        this.headerOptions2 = headers.map(header => ({ label: header, value: header }));
    }

    handleHeaderSelection1(event) {
        this.selectedHeader1 = event.detail.value;
        this.headerOptions2 = this.headerOptions2.filter(option => option.value !== this.selectedHeader1);
    }

    handleHeaderSelection2(event) {
        this.selectedHeader2 = event.detail.value;
        this.headerOptions1 = this.headerOptions1.filter(option => option.value !== this.selectedHeader2);
    }
}