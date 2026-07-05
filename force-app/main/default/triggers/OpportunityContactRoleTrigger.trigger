/*-------------------------------------------
 Trigger Name : OpportunityContactRoleTrigger
 Author       : Karan Sharma
 Date 		  : 24-5-2026

 Creates Opportunity Contact Roles when
 Opportunity is inserted or updated as Closed Won.
--------------------------------------------*/

trigger OpportunityContactRoleTrigger on Opportunity(after insert, after update) {

    OpportunityContactRoleHandler.addRolesForClosedWon(Trigger.new, Trigger.oldMap);
}