INSERT INTO Client VALUES
(1, 'Thabo', 'Mokoena', '9001015009087', 'thabo@email.com', 'Moderate'),
(2, 'Ayesha', 'Khan', '9203054009088', 'ayesha@email.com', 'Conservative');

INSERT INTO FinancialAdviser VALUES
(1, 'Sipho Advisors', 'FA12345', 'sipho@advisors.co.za');

INSERT INTO InvestmentProduct VALUES
(1, 'Balanced Fund', 'Unit Trust', 'Moderate'),
(2, 'Retirement Annuity', 'Retirement', 'Low');

INSERT INTO InvestmentAccount VALUES
(1, 1, 1, 1, 150000, '2022-01-01'),
(2, 2, 1, 2, 85000, '2023-03-01');

INSERT INTO InvestmentTransaction VALUES
(1, 1, 'Deposit', 50000, '2024-01-15'),
(2, 1, 'Withdrawal', 10000, '2024-06-01'),
(3, 2, 'Deposit', 30000, '2024-02-10');
