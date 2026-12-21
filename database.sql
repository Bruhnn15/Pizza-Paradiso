CREATE TABLE Kunde (
    KundeID INTEGER PRIMARY KEY,
    Navn TEXT NOT NULL,
    Telefon TEXT,
    Email TEXT
);

CREATE TABLE Adresse (
    AdresseID INTEGER PRIMARY KEY,
    KundeID INTEGER NOT NULL,
    Vej TEXT NOT NULL,
    Postnummer INTEGER NOT NULL,
    By TEXT NOT NULL,

    FOREIGN KEY (KundeID) REFERENCES Kunde(KundeID)
);

CREATE TABLE Pizza (
    PizzaID INTEGER PRIMARY KEY,
    Navn TEXT NOT NULL,
    Pris DECIMAL(10,2) NOT NULL
);

CREATE TABLE Drinks (
    DrinkID INTEGER PRIMARY KEY,
    Navn TEXT NOT NULL,
    Pris DECIMAL(10,2) NOT NULL
);

CREATE TABLE Bestilling (
    BestillingID INTEGER PRIMARY KEY,
    KundeID INTEGER NOT NULL,
    AdresseID INTEGER NOT NULL,
    Dato DATETIME NOT NULL,
    Status TEXT NOT NULL,

    FOREIGN KEY (KundeID) REFERENCES Kunde(KundeID),
    FOREIGN KEY (AdresseID) REFERENCES Adresse(AdresseID)
);

CREATE TABLE BestillingPizza (
    BestillingID INTEGER NOT NULL,
    PizzaID INTEGER NOT NULL,
    Antal INTEGER NOT NULL,

    PRIMARY KEY (BestillingID, PizzaID),

    FOREIGN KEY (BestillingID) REFERENCES Bestilling(BestillingID),
    FOREIGN KEY (PizzaID) REFERENCES Pizza(PizzaID)
);

INSERT INTO Pizza (Navn, Pris)
VALUES 
('House special', 110.00),
('Margherita', 75.00),
('Pepperoni', 85.00),
('Hawaii', 85.00),
('Kebab', 90.00),
('Vegetar', 80.00),
('BBQ Chicken', 95.00),
('Meat Lovers', 100.00);

INSERT INTO Drinks (Navn, Pris)
VALUES 
('Coca-Cola', 25.00),
('Fanta', 25.00),
('Sprite', 25.00),
('Water', 10.00),
('Pepsi', 25.00),
('Mountain Dew', 25.00),
('Dr Pepper', 25.00),
('Rootbeer', 30.00),
('7UP', 25.00);


INSERT INTO Kunde (Navn, Telefon, Email)
VALUES ('Mark', '12345678', 'mark@email.dk');

INSERT INTO Adresse (KundeID, Vej, Postnummer, By)
VALUES (1, 'Hovedgaden 1', 1000, 'København');

Select * from Kunde; 


