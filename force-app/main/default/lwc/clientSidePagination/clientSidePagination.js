import { LightningElement, track } from 'lwc';
import fetchObjects from '@salesforce/apex/clientSidePagination.fetchObjects';
import fetchFields from '@salesforce/apex/clientSidePagination.fetchFields';
import fetchRecords from '@salesforce/apex/ServerSidePagination.fetchRecords';

export default class ClientSidePagination extends LightningElement {
   /*this contains objects retrieved from apex*/
    @track objectList = [];

    /*--- contains selected object API name-----*/
    @track selectedObject;

    /*----Contains fields of selected object----*/
    @track fieldList;

    /*----Contains selected fields from all the fields---*/
    @track selectedFields;

    /*----Contains all the record of selected object----*/
    @track recordList;

    /*-----contains list of API names of the fields to be fetched----*/
    @track fieldsToFetch;

    /*----connected callback is used to fetch the object----*/
    connectedCallback(){
        fetchObjects()
            .then(data => {
                this.objectList = data;
                console.log(this.objectList);
            }).catch(error => {
                console.log('error while fetching the object list',error);
            })
    }
    /*----This method is used to fetch the fields of selected object-----*/

    handleObjectChange(event){
        this.fieldList = [];
        this.selectedFields = [];
        this.selectedObject = event.detail.value;
        fetchFields({objName: this.selectedObject})
        .then(data => {
            this.fieldList = data;
            console.log('all fields are-->'+this.fieldList);
        }).catch(error => {
            console.log('error while fetching the fields',error);
        })
    }

    handleFieldSelection(event){
        this.selectedFields = event.detail.value;
        console.log('selected object fields are-->'+this.selectedFields);
    }

    /*----This method is used to fetch the records----*/
    handlefetchRecords(event){
        this.recordList = [];
        this.fieldsToFetch = [];
        for(const field of this.selectedFields){
            for(const element of this.fieldList){
                if(field == element.value){
                    if(element.type == 'name'){
                        this.nameField = element.value;
                        this.fieldsToFetch.unshift(field);
                    }else{
                        this.fieldsToFetch.push(field);
                    }
                }
            }
        }
    
    fetchRecords({objName: this.selectedObject, fieldList: this.fieldToFetch})    
        .then(data =>{
            data.forEach(e =>{
                e['nameURL'] = `/${e.Id}`;
            });
            this.recordList = data;
        }).catch(error => {
            console.log(error);
        })
    }
}