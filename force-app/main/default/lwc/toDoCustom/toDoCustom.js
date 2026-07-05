import { LightningElement,track } from 'lwc';
import insertTask from '@salesforce/apex/ToDoListController.insertTask';
import deleteTask from '@salesforce/apex/ToDoListController.deleteTask';


export default class ToDoCustom extends LightningElement {

   @track todoTasks = [];

    task = '';
    @track isLoading = false;

    updateTask(event){
        this.task = event.target.value;
        //console.log(event.target.value);
        //console.log(this.task);
    }

    addTask(event){
        this.isLoading = true;
        console.log('in add task');
        insertTask({name: this.task})
        .then(result => {
            //console.log(JSON.stringify(result));
            this.isLoading = false;
            this.todoTasks.push({
                id: this.todoTasks.length+1,
                name: this.task,
                recordId: result.Id
            });
            this.task = '';
            
         })
             
        .catch(error => console.log(JSON.stringify(error)));

        //Unshift Function-->> unshift function is used to add the element at the beginning of the array.
        //this.todoTasks.unshift({})
        //Push Function use-->> this function is used to add the element at the last.
        
    }

    deleteTasks(event){
        this.isLoading = true;
        console.log('inside delete');
        let taskdelete = event.target.name;
        console.log('taskdelete'+taskdelete);
        let todoTasknew = this.todoTasks;
        console.log('todoTasknew-->>'+todoTasknew);
        let TaskIndex;
        let recordIdToDelete;

        for(let i = 0; i<todoTasknew.length; i++){
            console.log('inside for');
            if(taskdelete === todoTasknew[i].id){
                TaskIndex = i;
                console.log('TaskIndex-->'+TaskIndex);
                
            }
        }
        recordIdToDelete = todoTasknew[TaskIndex].recordId;
        

        deleteTask({recordId: recordIdToDelete })

        .then(result => {
            this.isLoading = false;
            if(result){
                console.log(result);
                todoTasknew.splice(TaskIndex,1);
            }else{
                console.log('task not deleted');
            }
            
        })
        .catch(error => console.log(error));
        console.log('DELETED ELEMENTS ARE-->>'+JSON.stringify(this.todoTasknew));
    }
    
}