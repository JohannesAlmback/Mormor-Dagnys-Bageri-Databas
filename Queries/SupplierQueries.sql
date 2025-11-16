--Listar leverantörernas kontaktuppgifter och adresser
SELECT
    SupplierName,
    FirstName,
    LastName,
    PhoneNumber,
    Email,
    AddressLine,
    PostalCode,
    City,
    Value AS AddressType
FROM Suppliers INNER JOIN SuppliersContacts
    ON Suppliers.Id = SuppliersContacts.SupplierId INNER JOIN Contacts
    ON SuppliersContacts.ContactId = Contacts.Id INNER JOIN ContactsPhones
    ON Contacts.Id = ContactsPhones.ContactId INNER JOIN PhoneNumbers
    ON ContactsPhones.PhoneId = PhoneNumbers.Id INNER JOIN ContactsEmails
    ON Contacts.Id = ContactsEmails.ContactId INNER JOIN EmailAddresses
    ON ContactsEmails.EmailId = EmailAddresses.Id INNER JOIN SuppliersAddresses
    ON Suppliers.Id = SuppliersAddresses.SupplierId INNER JOIN Addresses
    ON SuppliersAddresses.AddressId = Addresses.Id INNER JOIN PostalCodes
    ON Addresses.PostalCodeId = PostalCodes.Id INNER JOIN Cities
    ON PostalCodes.CityId = Cities.Id INNER JOIN AddressTypes
    ON SuppliersAddresses.AddressTypeId = AddressTypes.Id
ORDER BY SupplierName;
--WHERE Suppliers.Id = 1;
--WHERE Suppliers.Id = 2;
--WHERE Suppliers.Id = 3;

-- Listar enbart leverantörernas kontaktuppgifter
SELECT
    SupplierName,
    FirstName,
    LastName,
    PhoneNumber,
    Email
FROM Suppliers INNER JOIN SuppliersContacts
    ON Suppliers.Id = SuppliersContacts.SupplierId INNER JOIN Contacts
    ON SuppliersContacts.ContactId = Contacts.Id INNER JOIN ContactsPhones
    ON Contacts.Id = ContactsPhones.ContactId INNER JOIN PhoneNumbers
    ON ContactsPhones.PhoneId = PhoneNumbers.Id INNER JOIN ContactsEmails
    ON Contacts.Id = ContactsEmails.ContactId INNER JOIN EmailAddresses
    ON ContactsEmails.EmailId = EmailAddresses.Id;
    --WHERE Suppliers.Id = 3;
    --WHERE Suppliers.Id = 2;
    --WHERE Suppliers.Id = 3;

-- Leverantörernas utbud
SELECT
    SupplierName,
    ItemNumber,
    IngredientName,
    PricePerKilogram
FROM Suppliers INNER JOIN IngredientsSuppliers
    ON Suppliers.Id = IngredientsSuppliers.SupplierId INNER JOIN Ingredients
    ON IngredientsSuppliers.IngredientId = Ingredients.Id
    ORDER BY Suppliers.Id;
--WHERE Suppliers.Id = 1;
--WHERE Suppliers.Id = 2;
--WHERE Suppliers.Id = 3;
