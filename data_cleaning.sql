use berka;
select * from trans
 limit 5;
 
 -- to translate the czech codes in trans table into english we will create a view
  Create view trans_english AS
  select trans_id,account_id,trans_date,amount,balance,bank,partner_account,
  CASE TRIM(type)
    WHEN 'PRIJEM' THEN 'Credit'
    WHEN 'VYDAJ'  THEN 'Debit'
    WHEN 'VYBER'  THEN 'Cash withdrawal'
    ELSE type
  END AS type_en,
  CASE TRIM(operation)
    WHEN 'VKLAD'          THEN 'Cash deposit'
    WHEN 'VYBER'          THEN 'Cash withdrawal'
    WHEN 'VYBER KARTOU'   THEN 'Card withdrawal'
    WHEN 'PREVOD Z UCTU'  THEN 'Transfer from another bank'
    WHEN 'PREVOD NA UCET' THEN 'Transfer to another bank'
    ELSE operation
  END AS operation_en,
  CASE TRIM(k_symbol)
    WHEN 'POJISTNE'    THEN 'Insurance payment'
    WHEN 'SLUZBY'      THEN 'Statement fee'
    WHEN 'UROK'        THEN 'Interest credited'
    WHEN 'SANKC. UROK' THEN 'Penalty interest'
    WHEN 'SIPO'        THEN 'Household payment'
    WHEN 'DUCHOD'      THEN 'Pension'
    WHEN 'UVER'        THEN 'Loan payment'
    ELSE k_symbol
  END AS k_symbol_en
  from trans;
  select * from trans_english;
  USE berka;
use berka;
SELECT type_en, operation_en, k_symbol_en, amount, bank, partner_account
FROM trans_english
LIMIT 10;

use berka;
select * from trans_english;


