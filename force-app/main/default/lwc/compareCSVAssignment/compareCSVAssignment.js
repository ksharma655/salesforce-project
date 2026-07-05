import { LightningElement, track } from 'lwc';

export default class CompareCSVAssignment extends LightningElement {
    @track fileContents;
    @track headerOptions1 = [];
    @track headerOptions2 = [];
    @track selectedHeader1;
    @track selectedHeader2;

     @track matchOptions = [
        { label: 'Exact match', value: 'exact' },
        { label: 'Partially match', value: 'partial' }
    ];
    @track selectedMatchType = 'exact';
    @track showResults = false;
    @track matchedData = [];
    @track columns = [];
    


    handleUpload() {
        const fileInput = this.template.querySelector('input[type="file"]');
        fileInput.click();
    }

    handleFile(event) {
        console.log('hello');
        const file = event.target.files[0];
        console.log('file is-->'+JSON.stringify(file));
        if (file) {
            console.log('inside file');
            const reader = new FileReader();
            reader.onload = () => {
                this.fileContents = reader.result;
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
        console.log('headers--->>'+headers);
        this.headerOptions1 = headers.map(header => ({ label: header, value: header }));
        this.headerOptions2 = headers.map(header => ({ label: header, value: header }));
    }

handleHeaderSelection1(event) {
    const selectedValue = event.detail.value;
    console.log('this.selectedHeader1--->>' + selectedValue);

    if (this.selectedHeader2 === selectedValue) {
        this.selectedHeader2 = null;
    }

    if (this.selectedHeader1) {
        this.headerOptions2.push({ label: this.selectedHeader1, value: this.selectedHeader1 });
    }

    this.selectedHeader1 = selectedValue;
    this.headerOptions2 = this.headerOptions2.filter(option => option.value !== selectedValue);
    console.log('this.headerOptions2--->>' + JSON.stringify(this.headerOptions2));
}

handleHeaderSelection2(event) {
    const selectedValue = event.detail.value;
    console.log('this.selectedHeader2--->>' + selectedValue);

    if (this.selectedHeader1 === selectedValue) {
        this.selectedHeader1 = null;
    }

    if (this.selectedHeader2) {
        this.headerOptions1.push({ label: this.selectedHeader2, value: this.selectedHeader2 });
    }

    this.selectedHeader2 = selectedValue;
    this.headerOptions1 = this.headerOptions1.filter(option => option.value !== selectedValue);
    console.log('this.headerOptions1---head>>' + JSON.stringify(this.headerOptions1));
}
    
    handleMatchTypeChange(event) {
        this.selectedMatchType = event.detail.value;
    }


    handleCompare() {
        console.log('handleCompare is called handle');
        if (this.selectedHeader1 && this.selectedHeader2 && this.fileContents) {
            const allTextLines = this.fileContents.split(/\r\n|\n/);
            const headers = allTextLines[0].split(',');
            const header1Index = headers.indexOf(this.selectedHeader1);
            const header2Index = headers.indexOf(this.selectedHeader2);

            if (header1Index !== -1 && header2Index !== -1) {
                const matchedData = [];
                const selectedColumn1Values = allTextLines.slice(1).map(line => line.split(',')[header1Index]);

                for (let i = 0; i < selectedColumn1Values.length; i++) {
                    const selectedColumn1Value = selectedColumn1Values[i];

                    for (let j = 1; j < allTextLines.length; j++) {
                        const currentLine = allTextLines[j].split(',');
                        const selectedColumn2Value = currentLine[header2Index];

                        if (selectedColumn1Value === selectedColumn2Value) {
                            matchedData.push({
                                id: i + 1,
                                column1: selectedColumn1Value,
                                column2: selectedColumn2Value,
                                matchingColumn: `${header1Index + 1}, ${header2Index + 1}`,
                                matchingRow: j
                            });
                        }
                    }
                }

                this.matchedData = matchedData.map((row, index) => ({
                    ...row,
                    id: index + 1
                }));

                this.columns = [
                    { label: this.selectedHeader1, fieldName: 'column1' },
                    { label: this.selectedHeader2, fieldName: 'column2' },
                
                    { label: 'Matching Row(s)', fieldName: 'matchingRow' }
                ];

                this.showResults = true;
            }
        }
    }

    handleDownloadTable() {
        console.log('Inside handleDownload table method');
        this.handleDownload();
    }

    handleDownload() {
        console.log('inside handle download');
        const rows = [
            [this.selectedHeader1, this.selectedHeader2],
            ...this.matchedData.map(row => [row.column1, row.column2, row.matchingRow])
        ];

        const csvContent = rows.map(row => row.join(',')).join('\n');
        console.log('csvContent is --->>'+csvContent);
        const fileName = 'matched_data.csv';

        const csvData = new Blob([csvContent], { type: 'application/pdf' });
        console.log('csvData--->>'+JSON.stringify(csvData));
        const link = document.createElement('a');
        console.log('link of table is -->>'+link);
        link.href = window.URL.createObjectURL(csvData);
        console.log('link.href--->>'+link.href);
        link.download = fileName;
        console.log('link.download--->>'+link.download);
        link.click();
        console.log('link.click--->>'+link.click());
    }
}