import { LightningElement, wire } from 'lwc';

import getIncidentStatistics
from '@salesforce/apex/IncidentDashboardController.getIncidentStatistics';

export default class IncidentDashboard extends LightningElement {

    stats = {};

    @wire(getIncidentStatistics)
    wiredStats({data,error}){

        if(data){

            this.stats = data;

        }

        else if(error){

            console.error(error);

        }

    }

}