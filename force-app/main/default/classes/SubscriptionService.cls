public with sharing class SubscriptionService {

    public static void initializeSubscriptions(
        List<Product_Subscription__c> subscriptions
    ) {

        Set<Id> accountIds = new Set<Id>();
        Set<Id> productIds = new Set<Id>();

        for(Product_Subscription__c sub : subscriptions){

            if(sub.Account__c != null)
                accountIds.add(sub.Account__c);

            if(sub.Product__c != null)
                productIds.add(sub.Product__c);

            if(sub.Start_Date__c == null){
                sub.Start_Date__c = Date.today();
            }

            if(sub.End_Date__c == null){
                sub.End_Date__c = Date.today().addYears(1);
            }

            if(sub.Renewal_Date__c == null){
                sub.Renewal_Date__c = sub.End_Date__c;
            }

            if(String.isBlank(sub.Status__c)){
                sub.Status__c = 'Active';
            }

        }

        List<Product_Subscription__c> existingSubscriptions =
        [
            SELECT Id,
                   Account__c,
                   Product__c,
                   Status__c
            FROM Product_Subscription__c
            WHERE Account__c IN :accountIds
            AND Product__c IN :productIds
            AND Status__c='Active'
        ];

        for(Product_Subscription__c newSub : subscriptions){

            for(Product_Subscription__c oldSub : existingSubscriptions){

                if(newSub.Account__c==oldSub.Account__c &&
                   newSub.Product__c==oldSub.Product__c){

                    newSub.addError(
                        'An active subscription already exists for this customer and product.'
                    );

                }

            }

        }

    }

}