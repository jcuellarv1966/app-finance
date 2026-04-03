import { createClient } from '@supabase/supabase-js'
import dotenv from 'dotenv'

// Load environment variables
dotenv.config({ path: '.env.production' })

const supabaseUrl = process.env.VITE_SUPABASE_URL
const supabaseAnonKey = process.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('❌ Missing Supabase configuration in .env.production')
  process.exit(1)
}

const supabase = createClient(supabaseUrl, supabaseAnonKey)

async function verifyAndCorrectCategories() {
  console.log('🔍 Starting category verification and correction...\n')

  try {
    // Step 1: Get all expense transactions
    console.log('📊 Fetching all expense transactions...')
    const { data: transactions, error: transError } = await supabase
      .from('transactions')
      .select('id, user_id, name, category, type, date')
      .eq('type', 'expense')
      .order('date', { ascending: false })

    if (transError) {
      console.error('❌ Error fetching transactions:', transError)
      process.exit(1)
    }

    console.log(`✅ Found ${transactions?.length || 0} expense transactions\n`)

    if (!transactions || transactions.length === 0) {
      console.log('ℹ️  No expense transactions found. Exiting.')
      process.exit(0)
    }

    // Step 2: Get all unique user IDs from transactions
    const userIds = [...new Set(transactions.map(t => t.user_id))]
    console.log(`👥 Found ${userIds.length} user(s) with expense transactions\n`)

    // Step 3: For each user, get their expense categories
    const categoriesByUser = {}
    for (const userId of userIds) {
      const { data: categories, error: catError } = await supabase
        .from('categories')
        .select('id, name, type')
        .eq('user_id', userId)
        .eq('type', 'expense')

      if (catError) {
        console.error(`❌ Error fetching categories for user ${userId}:`, catError)
        continue
      }

      categoriesByUser[userId] = categories || []
      console.log(`📂 User ${userId}: ${categories?.length || 0} expense categories`)
    }

    console.log('\n' + '='.repeat(80) + '\n')

    // Step 4: Verify each transaction's category
    const mismatchedTransactions = []
    const correctedTransactions = []

    for (const transaction of transactions) {
      const userCategories = categoriesByUser[transaction.user_id] || []
      
      // Check if category exists exactly
      const exactMatch = userCategories.find(c => c.name === transaction.category)
      
      if (!exactMatch) {
        // Try case-insensitive match
        const caseInsensitiveMatch = userCategories.find(
          c => c.name.toLowerCase().trim() === transaction.category.toLowerCase().trim()
        )

        mismatchedTransactions.push({
          ...transaction,
          hasCaseInsensitiveMatch: !!caseInsensitiveMatch,
          suggestedCategory: caseInsensitiveMatch ? caseInsensitiveMatch.name : null
        })

        console.log(`❌ MISMATCH: "${transaction.name}"`)
        console.log(`   Date: ${transaction.date}`)
        console.log(`   Current category: "${transaction.category}"`)
        console.log(`   Has case-insensitive match: ${caseInsensitiveMatch ? 'YES' : 'NO'}`)
        if (caseInsensitiveMatch) {
          console.log(`   Suggested category: "${caseInsensitiveMatch.name}"`)
        }
        console.log('')
      }
    }

    console.log('='.repeat(80) + '\n')
    console.log(`📊 SUMMARY:`)
    console.log(`   Total expense transactions: ${transactions.length}`)
    console.log(`   Mismatched categories: ${mismatchedTransactions.length}`)
    console.log(`   Correct categories: ${transactions.length - mismatchedTransactions.length}`)
    console.log('\n' + '='.repeat(80) + '\n')

    // Step 5: Correct mismatched transactions
    if (mismatchedTransactions.length > 0) {
      console.log('🔧 Starting correction of mismatched categories...\n')

      let correctedCount = 0
      let notCorrectedCount = 0

      for (const transaction of mismatchedTransactions) {
        if (transaction.suggestedCategory) {
          const { error: updateError } = await supabase
            .from('transactions')
            .update({ category: transaction.suggestedCategory })
            .eq('id', transaction.id)

          if (updateError) {
            console.error(`❌ Error updating transaction ${transaction.id}:`, updateError)
            notCorrectedCount++
          } else {
            console.log(`✅ CORRECTED: "${transaction.name}"`)
            console.log(`   From: "${transaction.category}" → To: "${transaction.suggestedCategory}"\n`)
            correctedCount++
          }
        } else {
          console.log(`⚠️  CANNOT AUTO-CORRECT: "${transaction.name}"`)
          console.log(`   Category "${transaction.category}" has no match in categories table`)
          console.log(`   Manual intervention required\n`)
          notCorrectedCount++
        }
      }

      console.log('='.repeat(80) + '\n')
      console.log(`✅ CORRECTION SUMMARY:`)
      console.log(`   Successfully corrected: ${correctedCount}`)
      console.log(`   Requires manual intervention: ${notCorrectedCount}`)
      console.log(`   Total processed: ${correctedCount + notCorrectedCount}`)
    } else {
      console.log('✅ All expense transactions have correct categories! No corrections needed.')
    }

    console.log('\n' + '='.repeat(80))
    console.log('✅ Category verification and correction completed!')
    console.log('='.repeat(80))

  } catch (error) {
    console.error('❌ Unexpected error:', error)
    process.exit(1)
  }
}

// Run the verification
verifyAndCorrectCategories()
