/*
 Test Class : OpportunityContactRoleHandlerTest
 Author     : Karan Sharma
 Date       : 24-05-2026

 Test Coverage Includes:
 - Closed Won update scenario
 - Direct Closed Won insert
 - Non Closed Won stages
 - Duplicate OCR prevention
 - Opportunity without Account
 - Already Closed Won Opportunity
 - Bulk Opportunity processing
 - Account without Contacts

 Verifies Opportunity Contact Role creation
 and validates all major positive and
 negative scenarios.
*/
@isTest
private class OpportunityContactRoleHandlerTest {

    // Common test data setup
    @testSetup
    static void setupData(){

        Account acc1 = new Account(Name = 'Test Account 1');
        Account acc2 = new Account(Name = 'Test Account 2');

        insert new List<Account>{acc1, acc2};

        // Create Contacts for Account 1
        List<Contact> contacts = new List<Contact>();

        for(Integer i = 1; i <= 3; i++){

            contacts.add(
                new Contact(
                    LastName = 'Contact ' + i,
                    AccountId = acc1.Id
                )
            );
        }

        insert contacts;
    }

    // Verify OCR creation on Closed Won update
    @isTest
    static void testClosedWonOCRCreation(){

        Account acc = [SELECT Id FROM Account WHERE Name = 'Test Account 1' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Test Opportunity',
            StageName = 'Prospecting',
            CloseDate = Date.today(),
            AccountId = acc.Id
        );

        insert opp;

        Test.startTest();

        opp.StageName = 'Closed Won';
        update opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(3, totalOCR);
    }

    // Verify OCR creation on direct Closed Won insert
    @isTest
    static void testDirectClosedWonInsert(){

        Account acc = [SELECT Id FROM Account WHERE Name = 'Test Account 1' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Direct Closed Won',
            StageName = 'Closed Won',
            CloseDate = Date.today(),
            AccountId = acc.Id
        );

        Test.startTest();

        insert opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(3, totalOCR);
    }

    // Verify no OCR for non Closed Won stages
    @isTest
    static void testNoOCRForOtherStages(){

        Account acc = [SELECT Id FROM Account LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Qualification Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today(),
            AccountId = acc.Id
        );

        insert opp;

        Test.startTest();

        opp.StageName = 'Qualification';
        update opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(0, totalOCR);
    }

    // Verify duplicate OCR prevention
    @isTest
    static void testDuplicateOCRPrevention(){

        Account acc = [SELECT Id FROM Account LIMIT 1];
        Contact con = [SELECT Id FROM Contact LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Duplicate OCR Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today(),
            AccountId = acc.Id
        );

        insert opp;

        // Existing OCR record
        insert new OpportunityContactRole(
            OpportunityId = opp.Id,
            ContactId = con.Id,
            Role = 'Existing',
            IsPrimary = false
        );

        Test.startTest();

        opp.StageName = 'Closed Won';
        update opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(3, totalOCR);
    }

    // Verify no OCR when Opportunity has no Account
    @isTest
    static void testOpportunityWithoutAccount(){

        Opportunity opp = new Opportunity(
            Name = 'No Account Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today()
        );

        insert opp;

        Test.startTest();

        opp.StageName = 'Closed Won';
        update opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(0, totalOCR);
    }

    // Verify no duplicate creation for already Closed Won Opportunity
    @isTest
    static void testAlreadyClosedWonOpportunity(){

        Account acc = [SELECT Id FROM Account LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Already Closed Won',
            StageName = 'Closed Won',
            CloseDate = Date.today(),
            AccountId = acc.Id
        );

        insert opp;

        Test.startTest();

        opp.Name = 'Updated Name';
        update opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(3, totalOCR);
    }

    // Verify bulk Opportunity processing
    @isTest
    static void testBulkOpportunityProcessing(){

        Account acc = [SELECT Id FROM Account LIMIT 1];

        List<Opportunity> oppList = new List<Opportunity>();

        for(Integer i = 1; i <= 50; i++){

            oppList.add(
                new Opportunity(
                    Name = 'Bulk Opp ' + i,
                    StageName = 'Prospecting',
                    CloseDate = Date.today(),
                    AccountId = acc.Id
                )
            );
        }

        insert oppList;

        for(Opportunity opp : oppList){
            opp.StageName = 'Closed Won';
        }

        Test.startTest();

        update oppList;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId IN :oppList];

        System.assertEquals(150, totalOCR);
    }

    // Verify no OCR when Account has no Contacts
    @isTest
    static void testAccountWithoutContacts(){

        Account acc = [SELECT Id FROM Account WHERE Name = 'Test Account 2' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'No Contact Account Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today(),
            AccountId = acc.Id
        );

        insert opp;

        Test.startTest();

        opp.StageName = 'Closed Won';
        update opp;

        Test.stopTest();

        Integer totalOCR = [SELECT COUNT() FROM OpportunityContactRole WHERE OpportunityId = :opp.Id];

        System.assertEquals(0, totalOCR);
    }
}