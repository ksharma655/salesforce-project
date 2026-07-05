import { LightningElement,wire,track } from 'lwc';
//import getPlayerList from '@salesforce/apex/wireDemoClass.getPlayerList';

const columns = [
    {label : 'Name', fieldName : 'Name'},
    {label : 'Player record Id', fieldName : 'Id'},
];
export default class WireDemoExample extends LightningElement {

    @track columns = columns;
    @track data = [];

    //@wire(getPlayerList)
    wiredPlayers({data,error}){
        if(data){
            this.data = data;
        }
        else if(error){
            console.log("error occured");
        }
    }

}

/*public class wireDemoClass(){
    
    @AuraEnabled(caheable = true)
    public static List<Player__c> getPlayerList(){

        List<Player__c> playerList = [SELECT Id, Name FROM Player__c];
        return playerList;
    }
}*/