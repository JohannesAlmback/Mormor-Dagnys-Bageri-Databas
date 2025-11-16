INSERT INTO Suppliers(
    SupplierName
)VALUES(
    'Lantmännens Råvaror'
),(
    'Mjölexperten'
),(
    'Superbonden'
);

INSERT INTO Addresses(
    AddressLine,
    PostalCodeId
)VALUES(
    'Lantmannagatan 12', 4
),(
    'Rågvägen 76', 4
),(
    'Risvägen 87', 2
),(
    'Bullgatan 1', 3
),(
    'Lergatan 3', 1
);

INSERT INTO AddressTypes(
    Value
)VALUES('Kontor'),('Fabrik');

INSERT INTO SuppliersAddresses(
    SupplierId,
    AddressId,
    AddressTypeId
)VALUES(1,1,1),(1,2,2),(2,3,1),(2,5,2),(3,4,1);

INSERT INTO Cities(
    City
)VALUES('Trelleborg'),('Helsingborg'),('Göteborg'),('Kiruna');

INSERT INTO PostalCodes(
    PostalCode,
    CityId
)VALUES('25676',1),('24465',2),('23334',3),('24564',4);

INSERT INTO Contacts(
    FirstName,
    LastName
)VALUES(
    'Sven','Svensson'
),(
    'Anna','Mjölner'
),(
    'Åke','Bondesson'
);

INSERT INTO SuppliersContacts(
    SupplierId,
    ContactId
)VALUES(1,1),(2,2),(3,3);

INSERT INTO PhoneNumbers(
    PhoneNumber
)VALUES('040-632538'),('0708556743'),('0709556453');

INSERT INTO ContactsPhones(
    ContactId,
    PhoneId
)VALUES(1,1),(2,2),(3,3);

INSERT INTO EmailAddresses(
    Email
)VALUES('svennesvensson@gmail.com'),('annamjol@mjolexperten.com'),('superbonden@gmail.com');

INSERT INTO ContactsEmails(
    ContactId,
    EmailId
)VALUES(1,1),(2,2),(3,3);

INSERT INTO Ingredients(
    ItemNumber,
    IngredientName,
    PricePerKilogram
)VALUES(
    'AA-657894','Vetemjöl',15.50
),(
    'AA-841344','Strösocker',10.20
),(
    'AA-756645','Pärlsocker',35.20
),(
    'AA-764599','Jäst',55.80
),(
    'AA-667584','Mjölk',8.50
),(
    'AA-335526','Smör',67.70
),(
    'AA-995566','Salt',2.20
),(
    'AA-654412','Kanel',150.50
),(
    'AA-857688','Ägg',45.60
),(
    'AB-865243','Margarin',28.70
),(
    'AB-896754','Rågmjöl',18.90
),(
    'AB-897787','Sirap',22.30
),(
    'AH-972122','Bakpulver',78.90
),(
    'AB-997866','Havregryn',8.80
),(
    'AH-452265','Kakao',98.50
);

INSERT INTO IngredientsSuppliers(
    IngredientId,
    SupplierId
)VALUES(1,2),(2,1),(3,1),(4,2),(5,3),(6,3),(7,2),(8,1),(9,3),(10,3),(11,2),(12,1),(13,2),(14,3),(15,2);

INSERT INTO SalesOrders(
    OrderDate,
    CustomerId
)VALUES('2025-07-05','MormorDagnysBageri'),('2025-09-23','MormorDagnysBageri'),('2025-11-04','MormorDagnysBageri');

INSERT INTO OrderIngredients(
    OrderId,
    IngredientId,
    Quantity,
    Price
)VALUES(1,2,50,10.2),(1,3,50,35.2),(1,8,10,150.5),(1,12,40,22.3),
    (2,1,80,15.5),(2,4,30,55.8),(2,7,20,2.2),(2,11,50,18.9),(2,13,20,78.9),(2,15,30,98.5),
    (3,5,80,8.5),(3,6,20,67.7),(3,9,30,45.6),(3,10,40,28.7),(3,14,30,8.8);

INSERT INTO Recipes(
    RecipeName,
    Description
)VALUES('Kanelbullar','Recept för 20st'),('Vetebullar','Enkla frukostbullar, 20st'),('Rågbröd','Recept för 1 limpa');

INSERT INTO Units(
    Unit
)VALUES('krm'),('tsk'),('msk'),('dl'),('gram'),('kg'),('st');

INSERT INTO RecipesIngredients(
    RecipeNameId,
    IngredientId,
    Quantity,
    UnitId
)VALUES(1,4,25,5),(1,6,150,5),(1,5,3,4),(1,2,1.5,4),(1,7,1,1),(1,1,8,4),(1,8,1,3),(1,9,1,7),(1,3,1,4),
    (2,6,150,5),(2,5,5,4),(2,4,50,5),(2,2,150,5),(2,13,1,2),(2,9,2,7),(2,1,1,6),
    (3,1,4,4),(3,11,3,4),(3,13,1,2),(3,7,1,2),(3,5,5,4),(3,12,1,4);