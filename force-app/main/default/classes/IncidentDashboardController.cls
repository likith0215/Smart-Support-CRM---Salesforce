public with sharing class IncidentDashboardController {

    @AuraEnabled(cacheable=true)
    public static Map<String, Integer> getIncidentStatistics() {

        Map<String, Integer> stats = new Map<String, Integer>();

        stats.put(
            'Total',
            [SELECT COUNT() FROM Incident__c]
        );

        stats.put(
            'Open',
            [
                SELECT COUNT()
                FROM Incident__c
                WHERE Status__c != 'Closed'
            ]
        );

        stats.put(
            'Closed',
            [
                SELECT COUNT()
                FROM Incident__c
                WHERE Status__c = 'Closed'
            ]
        );

        stats.put(
            'Critical',
            [
                SELECT COUNT()
                FROM Incident__c
                WHERE Priority__c = 'Critical'
            ]
        );

        return stats;
    }
}