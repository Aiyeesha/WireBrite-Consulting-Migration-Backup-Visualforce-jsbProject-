/**
 * @description Controller extension of the original Visualforce page (VFOpptSearchPage), kept as the
 *              "before" side of the migration. Replaced in Lightning by the
 *              accountOpportunitiesSearch LWC and AccountOpportunitiesController.
 */
public with sharing class OpportunitySearchController {
    
     //added an instance varaible for the standard controller
    private ApexPages.StandardController controller {get; set;}
    // the actual account
    private Account a;
	// the results from the search. do not init the results or a blank rows show up initially on page load
    public List<opportunity> searchResults {get;set;}

	// the text in the search box
    public string searchText {
    	get {
    		if (searchText == null) searchText = 'Acme'; // prefill the serach box for ease of use
    		return searchText;
    	}
    	set;
	}

    public OpportunitySearchController(ApexPages.StandardController controller) {

        //initialize the stanrdard controller
        this.controller = controller;
        this.a = (Account)controller.getRecord();

    }

	// fired when the search button is clicked
	public PageReference search() {
		if (searchResults == null) {
			searchResults = new List<opportunity>(); // init the list if it is null
		} else {
			searchResults.clear(); // clear out the current results if they exist
		}

		// The search text is passed as a bind variable, never concatenated into the query,
		// so user input cannot change the SOQL statement.
		Id accountId = a.Id;
		String searchPattern = '%' + searchText + '%';
		searchResults = [
			SELECT Id, Name, StageName, CloseDate, Amount
			FROM Opportunity
			WHERE AccountId = :accountId AND Name LIKE :searchPattern
		];
		return null;
        
    }

}