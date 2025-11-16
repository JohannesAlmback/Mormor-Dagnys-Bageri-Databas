DROP TABLE IF EXISTS SuppliersAddresses;
DROP TABLE IF EXISTS IngredientsSuppliers;
DROP TABLE IF EXISTS ContactsPhones;
DROP TABLE IF EXISTS ContactsEmails;
DROP TABLE IF EXISTS SuppliersContacts;
DROP TABLE IF EXISTS OrderIngredients;
DROP TABLE IF EXISTS RecipesIngredients;
DROP TABLE IF EXISTS Suppliers;
DROP TABLE IF EXISTS PostalCodes;
DROP TABLE IF EXISTS Cities;
DROP TABLE IF EXISTS Addresses;
DROP TABLE IF EXISTS Contacts;
DROP TABLE IF EXISTS PhoneNumbers;
DROP TABLE IF EXISTS EmailAddresses;
DROP TABLE IF EXISTS AddressTypes;
DROP TABLE IF EXISTS SalesOrders;
DROP TABLE IF EXISTS Ingredients;
DROP TABLE IF EXISTS Recipes;
DROP TABLE IF EXISTS Units;


CREATE TABLE Suppliers(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    SupplierName VARCHAR(40) NOT NULL  
);

CREATE TABLE Addresses(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    AddressLine VARCHAR(40) NOT NULL,
    PostalCodeId INTEGER NOT NULL
);

CREATE TABLE AddressTypes(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Value VARCHAR(15) NOT NULL UNIQUE
);  

CREATE TABLE SuppliersAddresses(
    SupplierId INTEGER,
    AddressId INTEGER,
    AddressTypeId INTEGER,
    PRIMARY KEY(SupplierId,AddressId,AddressTypeId),
    FOREIGN KEY(SupplierId) REFERENCES Suppliers(Id),
    FOREIGN KEY(AddressId) REFERENCES Addresses(Id),
    FOREIGN KEY(AddressTypeId) REFERENCES AddressTypes(Id)
);

CREATE TABLE Cities(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    City VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE PostalCodes(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PostalCode VARCHAR(5) NOT NULL UNIQUE,
    CityId INTEGER NOT NULL,
    FOREIGN KEY(CityId) REFERENCES Cities(Id)
);

CREATE TABLE Contacts(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName VARCHAR(40) NOT NULL,
    LastName VARCHAR(50) NOT NULL
);

CREATE TABLE SuppliersContacts(
    SupplierId INTEGER,
    ContactId INTEGER,
    PRIMARY KEY(SupplierId,ContactId),
    FOREIGN KEY(SupplierId) REFERENCES Suppliers(Id),
    FOREIGN KEY(ContactId) REFERENCES Contacts(Id)
);

CREATE TABLE PhoneNumbers(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PhoneNumber VARCHAR(25) NOT NULL UNIQUE
);

CREATE TABLE ContactsPhones(
    ContactId INTEGER,
    PhoneId INTEGER,
    PRIMARY KEY(ContactId,PhoneId),
    FOREIGN KEY(ContactId) REFERENCES Contacts(Id),
    FOREIGN KEY(PhoneId) REFERENCES PhoneNumbers(Id)
);

CREATE TABLE EmailAddresses(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Email VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE ContactsEmails(
    ContactId INTEGER,
    EmailId INTEGER,
    PRIMARY KEY(ContactId,EmailId),
    FOREIGN KEY(ContactId) REFERENCES Contacts(Id),
    FOREIGN KEY(EmailId) REFERENCES EmailAddresses(Id)
);

CREATE TABLE Ingredients(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    ItemNumber VARCHAR(20) NOT NULL UNIQUE,
    IngredientName VARCHAR(20) NOT NULL,
    PricePerKilogram FLOAT
);

CREATE TABLE IngredientsSuppliers(
    IngredientId INTEGER,
    SupplierId INTEGER,
    PRIMARY KEY(IngredientId,SupplierId),
    FOREIGN KEY(IngredientId) REFERENCES Ingredients(Id),
    FOREIGN KEY(SupplierId) REFERENCES Suppliers(Id)
);

CREATE TABLE SalesOrders (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    OrderDate DATE,
    CustomerId VARCHAR(40)
);

CREATE TABLE OrderIngredients (
    OrderId INTEGER,
    IngredientId INTEGER,
    Quantity INTEGER NOT NULL,
    Price FLOAT NOT NULL,
    PRIMARY KEY (OrderId, IngredientId),
    FOREIGN KEY (IngredientId) REFERENCES Ingredients(Id),
    FOREIGN KEY (OrderId) REFERENCES SalesOrders(Id)
);

CREATE TABLE Recipes(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    RecipeName VARCHAR(40) NOT NULL UNIQUE,
    Description VARCHAR(100)
);

CREATE TABLE Units(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Unit VARCHAR(4)
);

CREATE TABLE RecipesIngredients(
    RecipeNameId INTEGER NOT NULL,
    IngredientId INTEGER NOT NULL,
    Quantity INTEGER NOT NULL,
    UnitId INTEGER NOT NULL,
    PRIMARY KEY(RecipeNameId,IngredientId),
    FOREIGN KEY(RecipeNameId) REFERENCES Recipes(Id),
    FOREIGN KEY(IngredientId) REFERENCES Ingredients(Id)
);