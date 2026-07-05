trigger populateContactEmail on Case (before insert) {
    for (Case c : Trigger.new) {
        if (c.SuppliedEmail != null) {
            List<Contact> contacts = [SELECT Id, AccountId FROM Contact WHERE Email = :c.SuppliedEmail];
            if (contacts.size() > 0) {
                c.ContactId = contacts[0].Id;
                c.AccountId = contacts[0].AccountId;
            }
        }
    }
}