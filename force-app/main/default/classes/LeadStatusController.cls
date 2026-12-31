/**
 * @description Updates the status of a lead. Called by the UpdateLeadStatus Aura quick action,
 *              which replaces the Update_Lead_Status JavaScript button from Salesforce Classic.
 */
public with sharing class LeadStatusController {
    @AuraEnabled
    public static void updateStatus(Id leadId, String status) {
        Lead lead = [SELECT Id, Status FROM Lead WHERE Id = :leadId];
        lead.Status = status;

        try {
            update lead;
        } catch (DmlException e) {
            throw new AuraHandledException('Error updating lead status: ' + e.getMessage());
        }
    }
}