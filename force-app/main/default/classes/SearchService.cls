public with sharing class SearchService {

    public static List<List<SObject>> searchCRM(String keyword){

        return [
            FIND :keyword IN ALL FIELDS
            RETURNING

            Incident__c(
                Id,
                Name,
                Subject__c,
                Status__c
            ),

            Product__c(
                Id,
                Name,
                Category__c
            )

        ];

    }

}