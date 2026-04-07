-- Update category "Regalo" to "Aportes de Terceros" in transactions table

UPDATE transactions
SET category = 'Aportes de Terceros'
WHERE category = 'Regalo';
