CREATE TABLE Client (
	client_id INTEGER PRIMARY KEY,
	first_name TEXT,
	last_name TEXT,
	id_number TEXT,
	email TEXT,
	risk_profile TEXT
);

CREATE TABLE FinancialAdviser (
	adviser_id INTEGER PRIMARY KEY,
	name TEXT,
	license_number TEXT,
	email TEXT
);

CREATE TABLE InvestmentProduct(
	product_id INTEGER PRIMARY KEY,
	product_name TEXT,
	product_type TEXT,
	risk_level TEXT
);

CREATE TABLE InvestmentAccount (
	account_id INTEGER PRIMARY KEY,
	client_id INTEGER,
	adviser_id INTEGER,
	product_id INTEGER,
	balance REAL,
	start_date TEXT,
	FOREIGN KEY (client_id) REFERENCES Client(client_id),
	FOREIGN KEY (adviser_id) REFERENCES FinancialAdviser(adviser_id),
	FOREIGN KEY (product_id) REFERENCES InvestmentProduct(product_id)
);

CREATE TABLE InvestmentTransaction (
	transaction_id INTEGER PRIMARY KEY,
	account_id INTEGER,
	transaction_type TEXT,
	amount REAL,
	transaction_date TEXT,
	FOREIGN KEY(account_id) REFERENCES InvestmentAccount(account_id)
);