public with sharing class IncidentService {

    public static void beforeInsert(List<Incident__c> incidents) {

        for(Incident__c inc : incidents){

            // Default Status
            if(String.isBlank(inc.Status__c)){
                inc.Status__c = 'New';
            }

            // Default Priority
            if(String.isBlank(inc.Priority__c)){
                inc.Priority__c = 'Medium';
            }

            // Calculate SLA End Time
            if(inc.SLA_End_Time__c == null){

                if(inc.Priority__c == 'High'){
                    inc.SLA_End_Time__c = System.now().addDays(1);
                }
                else if(inc.Priority__c == 'Medium'){
                    inc.SLA_End_Time__c = System.now().addDays(2);
                }
                else{
                    inc.SLA_End_Time__c = System.now().addDays(3);
                }

            }

        }

    }

    public static void beforeUpdate(
        List<Incident__c> newList,
        Map<Id, Incident__c> oldMap
    ){

        for(Incident__c inc : newList){

            Incident__c oldInc = oldMap.get(inc.Id);

            if(oldInc.Status__c != 'Closed'
               && inc.Status__c == 'Closed'
               && String.isBlank(inc.Resolution__c)){

                inc.addError(
                    'Resolution is mandatory before closing an Incident.'
                );

            }

        }

    }

}