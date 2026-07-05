public class p {
    /*({
    init : function(component, event, helper) {
        var action = component.get("c.getObjectsList");
        action.setCallback(this,function(response){
            var state = response.getState();
            if(state==="SUCCESS"){
                var result = response.getReturnValue();
                var listOfObjects = [];
                for(var key in result){
                    listOfObjects.push({label : key , value : result[key]});
                }
                var pageSizes = [];
                pageSizes.push({label:'5', value:'5'});
                pageSizes.push({label:'10', value:'10'});
                pageSizes.push({label:'15', value:'15'});
                pageSizes.push({label:'20',value:'20'});

                listOfObjects.sort();
                component.set("v.pageSizeList",pageSizes);
                component.set("v.objectList",listOfObjects);
            }
        });
        $A.enqueueAction(action);
    },

    objectChange : function(component, event, helper){
        component.set("v.sortBoolean",true);
        if(component.get('v.selectedObject')=='Case'){
            component.set("v.sortBoolean",false);
        }
        component.set("v.selectedField", []);
        var action = component.get("c.getFields");
        action.setParams({
            selectedObject : component.get('v.selectedObject'),
        })

        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS" || state === "DRAFT") {
            var result = response.getReturnValue();
            var fields = [];
            
            for (var key in result) {
                var item = {
                    "label": key,
                    "value": result[key]
                };
                fields.push(item);
            }

            component.set("v.allFields", fields);
            }else if (state === "INCOMPLETE") {
            console.log("No response from server or client is offline.");
            }else if (state === "ERROR") {
            if (errors) {
            if (errors[0] && errors[0].message) {
            console.log("Error message: " + errors[0].message);
            }
            } else {
            console.log("Unknown error");
            }
            }
            component.set("v.showDualListBox",true);
            component.set("v.showProcessButton",true);
            component.set("v.showTable",false);
        });
        $A.enqueueAction(action);
    },

    getRecords : function(component) {
        var pN = component.get("v.pageNumber");
        var pS = component.get("v.pageSize");
        var action = component.get("c.getRecordList");
        
        action.setParams({
            selectedObjects : component.get('v.selectedObject'),
            selectedFields : component.get('v.selectedField')
        })
        
        action.setCallback(this,function(response){
            var state = response.getState();
            if(state==="SUCCESS"){
                var fields = [];
                fields = component.get('v.selectedField');
                var result = response.getReturnValue();
                var listOfRecords = [];
                var tP = result.length/pS;
                if(result.length%pS!=0){
                    tP=Math.trunc(tP)+1;
                }

                console.log(fields);
                component.set("v.totalPages",tP);

                var mycolumn = [];
                for (var i = 0; i < fields.length; i++) {
                    var item = {
                        label: fields[i],
                        fieldName: fields[i],
                        sortable: component.get("v.sortBoolean")
                    };
                    mycolumn.push(item);
                }    
                
                var totalRecords = result.length;
                var startLoop = ((pN) - 1) * Number(pS);
                var endLoop =  (pN * Number(pS) >= totalRecords) ? totalRecords : pN * Number(pS);
                for (var i = startLoop; i < endLoop; i++) {
                    var item = result[i];
                    listOfRecords.push(item);
                } 
                var parseData = JSON.parse(JSON.stringify(listOfRecords));
        		                                
            component.set("v.totalRecords",totalRecords);              
            component.set("v.dataSort", parseData);
            component.set("v.mycolumns",mycolumn);
            component.set("v.mydata",listOfRecords);
            component.set("v.showTable",true);

            }else if(state=="ERROR"){
                var errors = response.getError();
                console.log('errors',errors);                 
        }});
        $A.enqueueAction(action);
    },

    navigate : function(Component,event,helper){
        
        var buttonName = event.getSource().get("v.name");
        var pN  = Component.get("v.pageNumber");
        var pS = Component.get("v.pageSize");
        var tP = Component.get("v.totalPages");
    
        if(buttonName == 'First') {
            pN = 1;
        } else if(buttonName == 'Next') {
            pN = pN >= tP ? tP : pN + 1;
            
        } else if(buttonName == 'Previous') {
            
            pN = pN > 1 ? pN - 1 : 1;
        } else if(buttonName == 'Last') {
            pN = tP;
        }

        Component.set("v.totalPages",tP);
        Component.set("v.pageNumber",pN);
        Component.set("v.pageSize",pS);
        Component.set("v.pageChangeBoolean",true);
        var action = Component.get('c.getRecords');
        $A.enqueueAction(action);
        //this.maintainCheckBoxes(Component);
    },

    handleSorting : function(component,event,helper) {
        var pN = component.get("v.pageNumber");
        var pS = component.get("v.pageSize");
        var action = component.get("c.getSortedRecords");

        action.setParams({
            selectedObjects : component.get('v.selectedObject'),
            selectedFields : component.get('v.selectedField'),
            sortField : component.get('v.sortBy'),
            sortDir : component.get('v.sortDirection')
        })

        action.setCallback(this,function(response){
            var state = response.getState();
            if(state==="SUCCESS"){
                var fields = [];
                fields = component.get('v.selectedField');
                var result = response.getReturnValue();
                var listOfRecords = [];
                var tP = result.length/pS;
                if(result.length%pS!=0){
                    tP=Math.trunc(tP)+1;
                }
                component.set("v.totalPages",tP);

                var mycolumn = [];
                for (var i = 0; i < fields.length; i++) {
                    var item = {
                        label: fields[i],
                        fieldName: fields[i],
                        sortable: component.get("v.sortBoolean")
                    };
                    mycolumn.push(item);
                } 
                var totalRecords = result.length;
                var startLoop = ((pN) - 1) * Number(pS);
                var endLoop =  (pN * Number(pS) >= totalRecords) ? totalRecords : pN * Number(pS);
                for (var i = startLoop; i < endLoop; i++) {
                    var item = result[i];
                    listOfRecords.push(item);
                } 
                var parseData = JSON.parse(JSON.stringify(listOfRecords));
                   
            if(component.get('v.sortDirection')==='asc')
            {
                component.set("v.sortDirection",'desc');
            }
            else{
                component.set("v.sortDirection",'asc');
            }    
            component.set("v.totalRecords",totalRecords);
            component.set("v.dataSort", parseData);
            component.set("v.mycolumns",mycolumn);
            component.set("v.mydata",listOfRecords);
            component.set("v.showTable",true);

            }else if(state=="ERROR"){
                var errors = response.getError();
                console.log('errors',errors);                 
        }});
        $A.enqueueAction(action);
    },   

    maintainCheckBoxes : function(component,event,helper){
        console.log('in checkbov method');

        console.log('first load : ', component.get("v.firstLoad"));
        console.log('pageChangeBoolean : ', component.get("v.pageChangeBoolean"));
        // if(!component.get("v.pageChangeBoolean") || component.get("v.firstLoad")){
        //     component.set("v.firstLoad",false);
        //     let selectedRows = event.getParam('selectedRows');
        //     let allSelectedRows = component.get("v.checkedRecords");
        //     let currentPageNumber = component.get("v.pageNumber");

        //     let i = allSelectedRows.length;
        //         while (i--) {
        //             var pageNumber = allSelectedRows[i].split("-")[1];
        //             if (pageNumber && pageNumber == currentPageNumber) { 
        //                 allSelectedRows.splice(i, 1);
        //             } 
        //         }

        //         selectedRows.forEach(function(row) {
        //             allSelectedRows.push(row.Id);
        //         });

        //         component.set("v.checkedRecords", JSON.parse(JSON.stringify(allSelectedRows)));
        //         console.log('Checked Records : ', component.get("v.checkedRecords"));
        //     } else{
        //         component.set("v.pageChangeBoolean", false);
        //     }
    },
    
    pageSizeChange : function(Component,Event,Helper){
        var newPageSize =  Component.get("v.pageSize");
        var pN  = Component.get("v.pageNumber");
        var tP = Component.get("v.totalPages");
        var tR = Component.get("v.totalRecords");
        tP = tR/newPageSize;
                if(tR%newPageSize!=0){
                    tP=Math.trunc(tP)+1;
                }
        pN=1;
        Component.set("v.totalPages",tP);
        Component.set("v.pageNumber",pN);
        Component.set("v.pageSize",newPageSize); 
        var action = Component.get('c.getRecords');
        $A.enqueueAction(action);
    }
})
------------------------------------------------------

<aura:component implements="force:appHostable,flexipage:availableForAllPageTypes,flexipage:availableForRecordHome,force:hasRecordId,forceCommunity:availableForAllPageTypes,force:lightningQuickAction" access="global"
    controller="ServerSidePaginationClass">

        <aura:handler name="init" value="{!this}" action="{!c.init}" />
    	<aura:attribute name="checkbox" type="Boolean"/>
    	<aura:attribute name="checkedRecords" type="List"/>
    
        <aura:attribute name="objectList" type="List"/>
        <aura:attribute name="allFields" type="List"/>
        <aura:attribute name="selectedObject" type="String"/>
        <aura:attribute name="selectedField" type="List" default= "[]"/>
        <aura:attribute name="Records" type="List"/>
        <aura:attribute name="mydata" type="Object"/>
        <aura:attribute name="dataSort" type="Object"/>
        <aura:attribute name="mycolumns" type="List"/>
        
        <aura:attribute name="pageSize" type="Integer" default="10"/>
        <aura:attribute name="pageSizeList" type="List"/>
        <aura:attribute name="pageNumber" type="Integer" default="1" />
        <aura:attribute name="totalRecords" type="Integer"/>
        <aura:attribute name="totalPages" type="Integer"/>
        <aura:attribute name="recordEnd" type="Integer" default="0" />
        <aura:attribute name="recordStart" type="Integer" default="0" />
        
        <aura:attribute name="pageChangeBoolean" type="Boolean" default="true"/>
        <aura:attribute name="firstLoad" type="Boolean" default="true"/>

        <aura:attribute name="showDualListBox" type="Boolean" default="false" />
        <aura:attribute name="showProcessButton" type="Boolean" default="false" />
        <aura:attribute name="showTable" type="Boolean" default="false" />

        <aura:attribute name="sortBoolean" type="Boolean" default="true"/>

        <aura:attribute name="sortBy" type="String" default="Name"/>
        <aura:attribute name="sortDirection" type="String" default="asc"/>

        <div class="slds-align_absolute-center">
                <lightning:combobox onchange="{!c.objectChange}" name="progress" label="Select Object" value="{!v.selectedObject}" placeholder="Select Object" options="{! v.objectList }" style="width:150px"/>
        </div>

        <aura:if isTrue="{!v.showDualListBox}">
                <div class="slds-align_absolute-center">
                        <lightning:dualListbox name="multipleOptions"  
                                label= "Select Fields" 
                                sourceLabel="Available" 
                                selectedLabel="Selected" 
                                options="{!v.allFields}" 
                                value="{!v.selectedField}"
                                style="width:900px"/>
                        <br/>
                </div>
        </aura:if>
        <br/>
        <div class="slds-align_absolute-center">
                <aura:if isTrue="{!v.showProcessButton}">          
                        <lightning:button label="Process" title="Process Records" onclick="{!c.getRecords}"/>
                </aura:if>  
        </div> 
        <br/>

        <aura:if isTrue="{!v.showTable}">
                <table>
                        <tr>
                                <td>        
                                        <h1 align="left" style="font-size: 15px;" >Total Records : {!v.totalRecords} </h1>
                                </td>
                                <td>                   
                                        <h1 align="right" style="font-size: 15px;" >Page : {!v.pageNumber} / {!v.totalPages} </h1>
                                </td>        
                        </tr>        
                </table>
                <div style="height: fit-content;width: auto;">
                        <lightning:datatable
                                auraId="recordTable"
                                columns="{! v.mycolumns }"
                                data="{! v.mydata }"
                                keyField="id"
                                sortedBy="{!v.sortBy}"
                                sortedDirection="{!v.sortDirection}"
                                onsort="{!c.handleSorting}"
                                
                                selectedRows="{!v.checkedRecords}"
                                             />

                        <table>
                                <tr>  
                                        <td>
                                                <lightning:combobox dropdown-alignment="up" 
                                                                    onchange="{!c.pageSizeChange}" 
                                                                    placeholder="10" name="PageSize" 
                                                                    label="Records Per Page" 
                                                                    value="{!v.pageSize}" 
                                                                    dropdownAlignment="auto"
                                                                    options="{! v.pageSizeList }" 
                                                                    style="width:150px"/>
                                        </td>   
                                        <td></td>   
                                        <td>
                                                <lightning:button disabled="{!v.pageNumber==1}" name="First" label="First" title="First" onclick="{!c.navigate}"/>
                                                <lightning:button disabled="{!v.pageNumber==1}" name="Previous" label="Previous" title="Previous" onclick="{!c.navigate}"/>
                                                <lightning:button disabled="{!v.pageNumber==v.totalPages}" name="Next" label="Next" title="Next" onclick="{!c.navigate}"/>
                                                <lightning:button disabled="{!v.pageNumber==v.totalPages}" name="Last" label="Last" title="Last" onclick="{!c.navigate}"/>  
                                        </td>    
                                </tr>
                        </table>
                </div>
        </aura:if>
</aura:component>*/

}