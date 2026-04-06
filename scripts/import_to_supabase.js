#!/usr/bin/env node
/**
 * IMPORT TRANSACTIONS TO SUPABASE
 * - Reads extracted transactions from JSON
 * - Checks for duplicates using date + category + amount
 * - Inserts ONLY new transactions
 * - Provides detailed report
 */

import { createClient } from '@supabase/supabase-js';
import * as dotenv from 'dotenv';
import fs from 'fs';

dotenv.config({ path: '.env.local' });

const supabaseUrl = process.env.VITE_SUPABASE_URL;
const supabaseKey = process.env.VITE_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  console.error('❌ Missing Supabase credentials');
  process.exit(1);
}

const supabase = createClient(supabaseUrl, supabaseKey);

// Load transactions
const transactions = JSON.parse(fs.readFileSync('/tmp/transactions_for_import.json', 'utf8'));

console.log('🚀 IMPORTING TRANSACTIONS TO SUPABASE');
console.log('='.repeat(80));
console.log(`📊 Total transactions to process: ${transactions.length}`);
console.log('');

// Group by type
const expenses = transactions.filter(t => t.type === 'expense');
const incomes = transactions.filter(t => t.type === 'income');

console.log(`   - Expenses: ${expenses.length}`);
console.log(`   - Income: ${incomes.length}`);
console.log('');

/**
 * Create a unique key for duplicate detection
 * Uses: date + category + amount (rounded to 2 decimals)
 */
function createUniqueKey(transaction) {
  const date = transaction.date;
  const category = transaction.category.trim().toLowerCase();
  const amount = parseFloat(transaction.amount).toFixed(2);
  return `${date}|${category}|${amount}`;
}

/**
 * Check if transaction already exists in Supabase
 */
async function checkDuplicate(transaction, userId) {
  const { data, error } = await supabase
    .from('transactions')
    .select('id, date, category, amount')
    .eq('user_id', userId)
    .eq('date', transaction.date)
    .eq('category', transaction.category)
    .eq('amount', parseFloat(transaction.amount))
    .eq('type', transaction.type);
  
  if (error) {
    console.error('❌ Error checking duplicate:', error.message);
    return false; // Assume not duplicate on error
  }
  
  return data && data.length > 0;
}

/**
 * Insert transaction
 */
async function insertTransaction(transaction, userId) {
  const { data, error } = await supabase
    .from('transactions')
    .insert({
      user_id: userId,
      name: transaction.name || transaction.category,
      amount: parseFloat(transaction.amount),
      type: transaction.type,
      category: transaction.category,
      date: transaction.date,
      frequency: transaction.frequency || 'unique',
      notes: transaction.notes || null
    })
    .select();
  
  if (error) {
    return { success: false, error: error.message };
  }
  
  return { success: true, data };
}

/**
 * Get user ID from session
 */
async function getUserId() {
  const { data: { user }, error } = await supabase.auth.getUser();
  
  if (error || !user) {
    console.error('❌ Not authenticated. Please login first.');
    console.error('   Error:', error?.message);
    process.exit(1);
  }
  
  return user.id;
}

// Main import function
async function main() {
  console.log('🔐 Authenticating...');
  const userId = await getUserId();
  console.log(`✅ Authenticated as user: ${userId}`);
  console.log('');
  
  // Step 1: Get ALL existing transactions from Supabase
  console.log('📋 Loading existing transactions from Supabase...');
  const { data: existingTransactions, error: loadError } = await supabase
    .from('transactions')
    .select('id, date, category, amount, type')
    .eq('user_id', userId);
  
  if (loadError) {
    console.error('❌ Error loading existing transactions:', loadError.message);
    process.exit(1);
  }
  
  // Build set of existing unique keys
  const existingKeys = new Set();
  existingTransactions.forEach(t => {
    const key = `${t.date}|${t.category.trim().toLowerCase()}|${parseFloat(t.amount).toFixed(2)}`;
    existingKeys.add(key);
  });
  
  console.log(`   ✅ Found ${existingTransactions.length} existing transactions`);
  console.log(`   📝 Unique keys: ${existingKeys.size}`);
  console.log('');
  
  // Step 2: Process transactions
  let inserted = 0;
  let duplicates = 0;
  let errors = 0;
  const failedTransactions = [];
  
  console.log('🔄 Processing transactions...');
  console.log('');
  
  // Batch process in groups of 50
  const batchSize = 50;
  const newTransactions = [];
  
  for (let i = 0; i < transactions.length; i++) {
    const t = transactions[i];
    const uniqueKey = createUniqueKey(t);
    
    // Check if already exists
    if (existingKeys.has(uniqueKey)) {
      duplicates++;
      continue;
    }
    
    // Mark as new
    newTransactions.push(t);
    existingKeys.add(uniqueKey); // Prevent duplicate within batch
  }
  
  console.log(`   📊 New transactions to insert: ${newTransactions.length}`);
  console.log(`   🔄 Already existing (duplicates): ${duplicates}`);
  console.log('');
  
  if (newTransactions.length === 0) {
    console.log('✅ No new transactions to import. All are duplicates!');
    return;
  }
  
  // Insert in batches
  console.log('📥 Inserting transactions in batches...');
  
  for (let i = 0; i < newTransactions.length; i += batchSize) {
    const batch = newTransactions.slice(i, i + batchSize);
    const batchNum = Math.floor(i / batchSize) + 1;
    const totalBatches = Math.ceil(newTransactions.length / batchSize);
    
    process.stdout.write(`   Batch ${batchNum}/${totalBatches} (${batch.length} transactions)... `);
    
    // Format for Supabase bulk insert
    const rowsToInsert = batch.map(t => ({
      user_id: userId,
      name: t.name || t.category,
      amount: parseFloat(t.amount),
      type: t.type,
      category: t.category,
      date: t.date,
      frequency: t.frequency || 'unique',
      notes: t.notes || null
    }));
    
    const { data, error } = await supabase
      .from('transactions')
      .insert(rowsToInsert);
    
    if (error) {
      console.error(`❌ Error: ${error.message}`);
      errors += batch.length;
      failedTransactions.push(...batch);
    } else {
      console.log(`✅ OK (${inserted + batch.length}/${newTransactions.length})`);
      inserted += batch.length;
    }
    
    // Small delay to avoid rate limiting
    await new Promise(resolve => setTimeout(resolve, 100));
  }
  
  console.log('');
  console.log('='.repeat(80));
  console.log('📊 IMPORT SUMMARY');
  console.log('='.repeat(80));
  console.log(`   Total processed: ${transactions.length}`);
  console.log(`   ✅ Inserted: ${inserted}`);
  console.log(`   🔄 Duplicates (skipped): ${duplicates}`);
  console.log(`   ❌ Errors: ${errors}`);
  console.log('');
  
  if (failedTransactions.length > 0) {
    console.log('⚠️  Failed transactions:');
    failedTransactions.slice(0, 10).forEach(t => {
      console.log(`   - ${t.date} | ${t.category} | ${t.amount}`);
    });
    if (failedTransactions.length > 10) {
      console.log(`   ... and ${failedTransactions.length - 10} more`);
    }
    console.log('');
  }
  
  // Verify by querying
  console.log('🔍 Verifying import...');
  const { data: verifyData, error: verifyError } = await supabase
    .from('transactions')
    .select('type')
    .eq('user_id', userId);
  
  if (!verifyError) {
    const expenseCount = verifyData.filter(t => t.type === 'expense').length;
    const incomeCount = verifyData.filter(t => t.type === 'income').length;
    
    console.log(`   ✅ Total in database: ${verifyData.length}`);
    console.log(`      - Expenses: ${expenseCount}`);
    console.log(`      - Income: ${incomeCount}`);
  }
  
  console.log('');
  console.log('✅ Import complete!');
}

main().catch(err => {
  console.error('❌ Fatal error:', err.message);
  process.exit(1);
});
