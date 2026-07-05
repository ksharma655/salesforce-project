public virtual class TriggerHandler {

    private TriggerContext context;

    public TriggerHandler() {
        System.debug('TriggerHandler constructor is running');  
        this.setTriggerContext();
    }

    private void setTriggerContext() {
        if(Trigger.isBefore && Trigger.isInsert) {
          this.context = TriggerContext.BEFORE_INSERT;
        } else if(Trigger.isBefore && Trigger.isUpdate){
          this.context = TriggerContext.BEFORE_UPDATE;
        } else if(Trigger.isBefore && Trigger.isDelete) {
          this.context = TriggerContext.BEFORE_DELETE;
        } else if(Trigger.isAfter && Trigger.isInsert) {
          this.context = TriggerContext.AFTER_INSERT;
        } else if(Trigger.isAfter && Trigger.isUpdate) {
          this.context = TriggerContext.AFTER_UPDATE;
        } else if(Trigger.isAfter && Trigger.isDelete) {
          this.context = TriggerContext.AFTER_DELETE;
        } else if(Trigger.isAfter && Trigger.isUndelete) {
          this.context = TriggerContext.AFTER_UNDELETE;
        }
    }

    public void run() {
        System.debug('Trigger Context : ' + context);
        // dispatch to the correct handler method
        switch on this.context {
          when BEFORE_INSERT {
            this.beforeInsert();
          }
          when BEFORE_UPDATE {
            this.beforeUpdate();
          }
          when BEFORE_DELETE {
            this.beforeDelete();
          }
          when AFTER_INSERT {
            this.afterInsert();
          }
          when AFTER_UPDATE {
            this.afterUpdate();
          }
          when AFTER_DELETE {
            this.afterDelete();
          }
          when AFTER_UNDELETE {
            this.afterUndelete();
          }
        }
    }

    protected virtual void beforeInsert(){}
    protected virtual void beforeUpdate(){}
    protected virtual void beforeDelete(){}
    protected virtual void afterInsert(){}
    protected virtual void afterUpdate(){}
    protected virtual void afterDelete(){}
    protected virtual void afterUndelete(){}

    private enum TriggerContext {
        BEFORE_INSERT, 
        BEFORE_UPDATE, 
        BEFORE_DELETE,
        AFTER_INSERT, 
        AFTER_UPDATE, 
        AFTER_DELETE,
        AFTER_UNDELETE
    }
}