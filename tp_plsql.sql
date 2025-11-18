-- TP PL/SQL - Système Bancaire
-- Naira, Mika, Leo, Paul, Yane
--
-- Tables : CLIENTS, COMPTES, TRANSACTIONS, EMPLOYES
-- Partie A : Fonctions et procédures
-- Partie B : Curseurs
-- Partie C : Curseurs avancés
-- Partie D : Etude libre

CREATE TABLE CLIENTS (
    client_id NUMBER(5) PRIMARY KEY,
    nom VARCHAR2(30),
    prenom VARCHAR2(30),
    date_naissance DATE,
    ville VARCHAR2(30)
);

INSERT ALL
  INTO CLIENTS VALUES (1, 'Natanel', 'Sophie', '15-03-1985', 'Paris')
  INTO CLIENTS VALUES (2, 'Elly', 'Luc', '22-07-1990', 'Lyon')
  INTO CLIENTS VALUES (3, 'Dubois', 'Marie', '10-11-1978', 'Marseille')
  INTO CLIENTS VALUES (4, 'Thomas', 'Pierre', '03-01-1995', 'Paris')
  INTO CLIENTS VALUES (5, 'Robert', 'Alice', '29-09-1982', 'Lille')
  INTO CLIENTS VALUES (6, 'Richard', 'Jean', '14-12-1970', 'Toulouse')
  INTO CLIENTS VALUES (7, 'Petit', 'Claire', '08-06-1992', 'Bordeaux')
  INTO CLIENTS VALUES (8, 'Durand', 'Marc', '25-04-1988', 'Lyon')
  INTO CLIENTS VALUES (9, 'Leroy', 'Isabelle', '19-10-1975', 'Paris')
  INTO CLIENTS VALUES (10, 'Moreau', 'David', '30-07-1998', 'Nantes')
SELECT * FROM DUAL;

CREATE TABLE COMPTES (
    compte_id NUMBER(5) PRIMARY KEY,
    client_id NUMBER(5),
    type_compte VARCHAR2(20),
    solde NUMBER(10,2),
    date_ouverture DATE,
    FOREIGN KEY (client_id) REFERENCES CLIENTS(client_id)
);

INSERT ALL
  INTO COMPTES VALUES (101, 1, 'Courant', 2500.00, '10-01-2020')
  INTO COMPTES VALUES (102, 1, 'Épargne', 15000.00, '15-03-2021')
  INTO COMPTES VALUES (103, 2, 'Courant', 800.00, '22-05-2019')
  INTO COMPTES VALUES (104, 3, 'Courant', 3500.00, '05-11-2022')
  INTO COMPTES VALUES (105, 3, 'Épargne', 25000.00, '12-12-2020')
  INTO COMPTES VALUES (106, 4, 'Courant', -200.00, '18-02-2023')
  INTO COMPTES VALUES (107, 5, 'Courant', 6000.00, '30-07-2021')
  INTO COMPTES VALUES (108, 6, 'Épargne', 12000.00, '14-09-2018')
  INTO COMPTES VALUES (109, 7, 'Courant', 4500.00, '22-03-2022')
  INTO COMPTES VALUES (110, 8, 'Courant', -300.00, '09-06-2023')
SELECT * FROM DUAL;

CREATE TABLE TRANSACTIONS (
    transaction_id NUMBER(5) PRIMARY KEY,
    compte_id NUMBER(5),
    type_transaction VARCHAR2(10),
    montant NUMBER(10,2),
    date_transaction DATE,
    FOREIGN KEY (compte_id) REFERENCES COMPTES(compte_id)
);

INSERT ALL
  INTO TRANSACTIONS VALUES (1001, 101, 'Débit', 100.00, '05-01-2024')
  INTO TRANSACTIONS VALUES (1002, 101, 'Crédit', 500.00, '10-01-2024')
  INTO TRANSACTIONS VALUES (1003, 102, 'Crédit', 1000.00, '15-01-2024')
  INTO TRANSACTIONS VALUES (1004, 103, 'Débit', 50.00, '20-01-2024')
  INTO TRANSACTIONS VALUES (1005, 104, 'Crédit', 200.00, '25-01-2024')
  INTO TRANSACTIONS VALUES (1006, 105, 'Crédit', 1500.00, '30-01-2024')
  INTO TRANSACTIONS VALUES (1007, 106, 'Débit', 300.00, '02-02-2024')
  INTO TRANSACTIONS VALUES (1008, 107, 'Crédit', 800.00, '08-02-2024')
  INTO TRANSACTIONS VALUES (1009, 108, 'Crédit', 400.00, '12-02-2024')
  INTO TRANSACTIONS VALUES (1010, 109, 'Débit', 150.00, '18-02-2024')
SELECT * FROM DUAL;

CREATE TABLE EMPLOYES (
    employe_id NUMBER(5) PRIMARY KEY,
    nom VARCHAR2(30),
    prenom VARCHAR2(30),
    departement VARCHAR2(30),
    salaire NUMBER(10,2)
);

INSERT ALL
  INTO EMPLOYES VALUES (201, 'Garcia', 'Paul', 'Conseil', 3200.00)
  INTO EMPLOYES VALUES (202, 'Simon', 'Julie', 'Crédit', 2800.00)
  INTO EMPLOYES VALUES (203, 'Laurent', 'Michel', 'Service client', 2400.00)
  INTO EMPLOYES VALUES (204, 'Favé', 'Anne', 'Conseil', 3500.00)
  INTO EMPLOYES VALUES (205, 'Roux', 'Thomas', 'Crédit', 2900.00)
  INTO EMPLOYES VALUES (206, 'Four', 'Céline', 'Service client', 2600.00)
  INTO EMPLOYES VALUES (207, 'Merci', 'Philippe', 'Conseil', 3800.00)
  INTO EMPLOYES VALUES (208, 'Blanc', 'Nathalie', 'Crédit', 2700.00)
  INTO EMPLOYES VALUES (209, 'Girard', 'Patrick', 'Service client', 2500.00)
  INTO EMPLOYES VALUES (210, 'Bonnet', 'Valérie', 'Conseil', 3300.00)
SELECT * FROM DUAL;

-- Part A
--- 1
CREATE OR REPLACE FUNCTION f_solde_client(
    p_client_id IN NUMBER
)  RETURN NUMBER IS
    solde_total NUMBER(10,2) := 0;
BEGIN
    SELECT SUM(solde)
    INTO solde_total
    FROM COMPTES
    WHERE client_id = p_client_id;

    IF Solde_total IS NULL THEN
        solde_total := 0;
    END IF;

    RETURN solde_total;
END;
/
--test
SELECT f_solde_client(1) FROM DUAL;
SELECT f_solde_client(1000) FROM DUAL;

--- 2
CREATE OR REPLACE PROCEDURE p_ajout_transaction(
    p_compte_id IN NUMBER,
    p_type IN VARCHAR2,
    p_montant IN NUMBER
) IS
    nouvel_id NUMBER;
BEGIN
    SELECT NVL(MAX(transaction_id), 0) + 1 INTO nouvel_id FROM TRANSACTIONS;
    INSERT INTO TRANSACTIONS VALUES (nouvel_id, p_compte_id, p_type, p_montant, SYSDATE);

    IF p_type = 'Crédit' THEN
        UPDATE COMPTES SET solde = solde + p_montant WHERE compte_id = p_compte_id;
    ELSE
        UPDATE COMPTES SET solde = solde - p_montant WHERE compte_id = p_compte_id;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Transaction ajoutée');
END;
/
-- Test ajout de crédit
EXEC p_ajout_transaction(101, 'Crédit', 500);
--verif
SELECT solde FROM COMPTES WHERE compte_id = 101;

--- 3
CREATE OR REPLACE FUNCTION f_age_client(
    p_client_id IN NUMBER
) RETURN NUMBER IS
    age NUMBER;
BEGIN
    SELECT TRUNC(MONTHS_BETWEEN(SYSDATE, date_naissance) / 12)
    INTO age
    FROM CLIENTS
    WHERE client_id = p_client_id;

    RETURN age;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;  -- gestion d'erreur
END;
/
-- test
SELECT f_age_client(1) FROM DUAL;
SELECT f_age_client(10) FROM DUAL;
SELECT f_age_client(999) FROM DUAL;

--- 4
CREATE OR REPLACE PROCEDURE p_afficher_client(
    p_client_id IN NUMBER
) IS
    client_exist BOOLEAN := FALSE;
BEGIN
    FOR client IN (
        SELECT nom, prenom, ville
        FROM CLIENTS
        WHERE client_id = p_client_id
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('Client: ' || client.nom || ' ' || client.prenom);
        DBMS_OUTPUT.PUT_LINE('Ville: ' || client.ville);
        DBMS_OUTPUT.PUT_LINE('Âge: ' || f_age_client(p_client_id) || ' ans');
        DBMS_OUTPUT.PUT_LINE('');
        client_exist := TRUE;
    END LOOP;

    IF NOT client_exist THEN
        DBMS_OUTPUT.PUT_LINE('Client non trouvé');
        RETURN;
    END IF;

    FOR compte IN (
        SELECT compte_id, type_compte, solde
        FROM COMPTES
        WHERE client_id = p_client_id
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('Compte_id: ' || compte.compte_id || ' compte_type: ' || compte.type_compte || ': ' || compte.solde || ' €');
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Solde Total: ' || f_solde_client(p_client_id) || ' €');
END;
/
--test
EXEC p_afficher_client(1);
EXEC P_afficher_client(999)

--- 5
CREATE OR REPLACE PROCEDURE p_mise_a_jour_salaire(
    p_departement IN VARCHAR2,
    p_augmentation IN NUMBER
) IS
BEGIN
    UPDATE EMPLOYES
    SET salaire = salaire + p_augmentation
    WHERE departement = p_departement;
    DBMS_OUTPUT.PUT_LINE('Salaire mis à jour pour le département: ' || p_departement);
END;
/

--test
--avant
SELECT departement, salaire FROM EMPLOYES WHERE departement = 'Conseil';

-- Augmenter de 200
EXEC p_mise_a_jour_salaire('Conseil', 200);

-- après
SELECT departement, salaire FROM EMPLOYES WHERE departement = 'Conseil';

-- PART B
--- 6
DECLARE
    CURSOR c_clients IS
        SELECT nom, prenom, ville
        FROM CLIENTS;

    v_nom CLIENTS.nom%TYPE;
    v_prenom CLIENTS.prenom%TYPE;
    v_ville CLIENTS.ville%TYPE;
BEGIN
    OPEN c_clients;
    LOOP
        FETCH c_clients INTO v_nom, v_prenom, v_ville;
        EXIT WHEN c_clients%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Client: ' || v_nom || ' ' || v_prenom || ' - ' || v_ville);
    END LOOP;
    CLOSE c_clients;
END;

--- 7
DECLARE
    CURSOR c_transactions IS
        SELECT t.compte_id, t.type_transaction, t.montant, t.date_transaction
        FROM TRANSACTIONS t
        ORDER BY t.compte_id, t.date_transaction;

    v_compte_id TRANSACTIONS.compte_id%TYPE;
    v_type TRANSACTIONS.type_transaction%TYPE;
    v_montant TRANSACTIONS.montant%TYPE;
    v_date TRANSACTIONS.date_transaction%TYPE;

    counter NUMBER := 0;
BEGIN
    OPEN c_transactions;
    LOOP
        FETCH c_transactions INTO v_compte_id, v_type, v_montant, v_date;
        EXIT WHEN c_transactions%NOTFOUND;
        counter := counter + 1;
        DBMS_OUTPUT.PUT_LINE('Ligne ' || counter ||
                           ' - Compte: ' || v_compte_id ||
                           ' - Type: ' || v_type ||
                           ' - Montant: ' || v_montant || ' €' ||
                           ' - Date: ' || TO_CHAR(v_date, 'DD/MM/YYYY'));
    END LOOP;
    CLOSE c_transactions;
END;

--- 8
DECLARE
    CURSOR c_transactions_client(
        p_client_id NUMBER
    ) IS
        SELECT t.transaction_id, t.compte_id, t.type_transaction, t.montant, t.date_transaction
        FROM TRANSACTIONS t
        JOIN COMPTES c ON t.compte_id = c.compte_id
        WHERE c.client_id = p_client_id
        ORDER BY t.date_transaction;

    v_transaction_id TRANSACTIONS.transaction_id%TYPE;
    v_compte_id TRANSACTIONS.compte_id%TYPE;
    v_type TRANSACTIONS.type_transaction%TYPE;
    v_montant TRANSACTIONS.montant%TYPE;
    v_date TRANSACTIONS.date_transaction%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Transactions du client 1: ');
    OPEN c_transactions_client(1);
    LOOP
        FETCH c_transactions_client INTO v_transaction_id, v_compte_id, v_type, v_montant, v_date;
        EXIT WHEN c_transactions_client%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Transaction_id: ' || v_transaction_id ||
                           ' - Compte_id: ' || v_compte_id ||
                           ' - ' || v_type || ' de ' || v_montant || ' €' ||
                           ' le ' || TO_CHAR(v_date, 'DD/MM/YYYY'));
    END LOOP;
    CLOSE c_transactions_client;
END;
/

--- 9 & 10
DECLARE
    CURSOR c_clients IS
        SELECT c.client_id, c.nom, c.prenom, f_solde_client(c.client_id) solde_total
        FROM CLIENTS c;

    mention VARCHAR2(20);
    counter NUMBER := 0;
BEGIN
    FOR client IN c_clients LOOP
        counter := counter + 1;

        IF client.solde_total >= 15000 THEN
            mention := 'Excellent client';
        ELSIF client.solde_total >= 5000 THEN
            mention := 'Client Fidèle';
        ELSIF client.solde_total >= 0 THEN
            mention := 'Client standard';
        ELSE
            mention := 'Client débiteur';
        END IF;

        DBMS_OUTPUT.PUT_LINE(client.nom || ' ' || client.prenom ||
                           ' - Solde: ' || client.solde_total || ' €' ||
                           ' => ' || mention);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Nombre de clients traités: ' || counter);
END;
/

-- PART C
--- 11
DECLARE
    CURSOR c_employes_filtre(
        p_departement VARCHAR2,
        p_salaire_min NUMBER
    ) IS
        SELECT employe_id, nom, prenom, departement, salaire
        FROM EMPLOYES
        WHERE departement = p_departement
        AND salaire >= p_salaire_min
        ORDER BY salaire DESC;

    v_employe_id EMPLOYES.employe_id%TYPE;
    v_nom EMPLOYES.nom%TYPE;
    v_prenom EMPLOYES.prenom%TYPE;
    v_departement EMPLOYES.departement%TYPE;
    v_salaire EMPLOYES.salaire%TYPE;
BEGIN
    OPEN c_employes_filtre('Crédit', 2800);
    DBMS_OUTPUT.PUT_LINE('Employés du département crédit avec un salaire min de 2800€: ');
    LOOP
        FETCH c_employes_filtre INTO v_employe_id, v_nom, v_prenom, v_departement, v_salaire;
        EXIT WHEN c_employes_filtre%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_nom || ' ' || v_prenom ||
                           ' - ' || v_departement ||
                           ' - ' || v_salaire || ' €');
    END LOOP;
    CLOSE c_employes_filtre;
END;
/

--- 12
DECLARE
    CURSOR c_transactions_filtre(
        p_type VARCHAR2,
        p_montant_min NUMBER
    ) IS
        SELECT transaction_id, compte_id, type_transaction, montant, date_transaction
        FROM TRANSACTIONS
        WHERE type_transaction = p_type
        AND montant >= p_montant_min
        ORDER BY montant DESC;

    v_transaction_id TRANSACTIONS.transaction_id%TYPE;
    v_compte_id TRANSACTIONS.compte_id%TYPE;
    v_type TRANSACTIONS.type_transaction%TYPE;
    v_montant TRANSACTIONS.montant%TYPE;
    v_date TRANSACTIONS.date_transaction%TYPE;
BEGIN
    OPEN c_transactions_filtre('Crédit', 1000);
    --OPEN c_transactions_filtre('Débit', 100);
    DBMS_OUTPUT.PUT_LINE('Transaction crédit avec un montant >= 1000: ');
     LOOP
        FETCH c_transactions_filtre INTO v_transaction_id, v_compte_id, v_type, v_montant, v_date;
        EXIT WHEN c_transactions_filtre%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Transaction ' || v_transaction_id ||
                           ' - Compte ' || v_compte_id ||
                           ' - ' || v_type || ' de ' || v_montant || ' €' ||
                           ' le ' || TO_CHAR(v_date, 'DD/MM/YYYY'));
    END LOOP;
    CLOSE c_transactions_filtre;
END;
/

---13
DECLARE
    CURSOR c_high_transactions
    IS
        SELECT transaction_id, compte_id, type_transaction, montant, date_transaction
        FROM TRANSACTIONS
        ORDER BY montant DESC;

    v_transaction_id TRANSACTIONS.transaction_id%TYPE;
    v_compte_id TRANSACTIONS.compte_id%TYPE;
    v_type TRANSACTIONS.type_transaction%TYPE;
    v_montant TRANSACTIONS.montant%TYPE;
    v_date TRANSACTIONS.date_transaction%TYPE;

    counter NUMBER := 0;
BEGIN
    OPEN c_high_transactions;
    DBMS_OUTPUT.PUT_LINE('Les 5 plus grosses transactions :');
    LOOP
        FETCH c_high_transactions INTO v_transaction_id, v_compte_id, v_type, v_montant, v_date;
        EXIT WHEN c_high_transactions%NOTFOUND OR counter >= 5;

        counter := counter + 1;
        DBMS_OUTPUT.PUT_LINE(counter || '. Transaction ' || v_transaction_id ||
                           ' - Compte ' || v_compte_id ||
                           ' - ' || v_type || ' de ' || v_montant || ' €' ||
                           ' le ' || TO_CHAR(v_date, 'DD/MM/YYYY'));
    END LOOP;
    CLOSE c_high_transactions;
    DBMS_OUTPUT.PUT_LINE(counter || ' transactions affichées');
END;
/

--- 14
DECLARE
    CURSOR c_moyenne
    IS
        SELECT type_compte, AVG(solde) moyenne
        FROM COMPTES
        GROUP BY type_compte;

    v_type COMPTES.type_compte%TYPE;
    moyenne NUMBER;
BEGIN
    OPEN c_moyenne;
    DBMS_OUTPUT.PUT_LINE('Moyenne des soldes par type de compte:');
    LOOP
        FETCH c_moyenne INTO v_type, moyenne;
        EXIT WHEN c_moyenne%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_type || ' : ' || ROUND(moyenne, 2) || ' €');
    END LOOP;
    CLOSE c_moyenne;
END;
/

--- 15
CREATE OR REPLACE PROCEDURE p_statistiques_banque
IS
    -- Curseur pour la moyenne
    CURSOR c_moyenne
    IS
        SELECT type_compte, AVG(solde) moyenne
        FROM COMPTES
        GROUP BY type_compte;

    -- Curseur pour top 3 comptes
    CURSOR c_top_comptes
    IS
        SELECT compte_id, solde
        FROM COMPTES
        ORDER BY solde DESC;

    v_nombre_clients NUMBER;
    v_type COMPTES.type_compte%TYPE;
    v_moyenne NUMBER;
    v_compte_id COMPTES.compte_id%TYPE;
    v_solde COMPTES.solde%TYPE;
    counter NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('STATISTIQUES DE LA BANQUE: ');
    DBMS_OUTPUT.PUT_LINE('');

    -- Nombre total de clients
    SELECT COUNT(*) INTO v_nombre_clients FROM CLIENTS;
    DBMS_OUTPUT.PUT_LINE('NOMBRE TOTAL DE CLIENTS : ' || v_nombre_clients);
    DBMS_OUTPUT.PUT_LINE('');

    -- Solde moyen par type (14)
    OPEN c_moyenne;
    DBMS_OUTPUT.PUT_LINE('SOLDE MOYEN PAR TYPE DE COMPTE:');
    LOOP
        FETCH c_moyenne INTO v_type, v_moyenne;
        EXIT WHEN c_moyenne%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_type || ' : ' || ROUND(v_moyenne, 2) || ' €');
    END LOOP;
    CLOSE c_moyenne;
    DBMS_OUTPUT.PUT_LINE('');

    -- Top 3 comptes (13)
    OPEN c_top_comptes;
    DBMS_OUTPUT.PUT_LINE('TOP 3 DES COMPTES LES PLUS RICHES:');
    LOOP
        FETCH c_top_comptes INTO v_compte_id, v_solde;
        EXIT WHEN c_top_comptes%NOTFOUND OR counter >= 3;
        counter := counter + 1;
        DBMS_OUTPUT.PUT_LINE(counter || '. Compte ' || v_compte_id || ' : ' || v_solde || ' €');
    END LOOP;
    CLOSE c_top_comptes;
    DBMS_OUTPUT.PUT_LINE('');
END;
/

--test
EXEC p_statistiques_banque;

-- PART D
--- 16