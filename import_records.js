import fs from 'fs';
import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';

// Load environment variables
dotenv.config();

const supabaseUrl = process.env.VITE_SUPABASE_URL;
const supabaseKey = process.env.VITE_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  console.error("Missing Supabase URL or Key in .env file");
  process.exit(1);
}

const supabase = createClient(supabaseUrl, supabaseKey);

async function importData() {
  try {
    const rawData = fs.readFileSync('/Users/jorgeeduardocuellarvelasquez/.gemini/antigravity/brain/8c04e26f-bd7b-44af-a577-adf13c27cee3/scratch/records.json');
    const records = JSON.parse(rawData);
    
    console.log(`Found ${records.length} records to insert.`);
    
    // Sort strictly chronologically as requested
    records.sort((a, b) => {
        if (a.date < b.date) return -1;
        if (a.date > b.date) return 1;
        return 0;
    });

    const chunkSize = 500;
    for (let i = 0; i < records.length; i += chunkSize) {
      const chunk = records.slice(i, i + chunkSize);
      console.log(`Inserting batch ${i / chunkSize + 1} of ${Math.ceil(records.length / chunkSize)}... (${chunk.length} records)`);
      
      const { data, error } = await supabase
        .from('transactions')
        .insert(chunk);
        
      if (error) {
        console.error("Error inserting batch:", error);
        throw error;
      }
      
      console.log(`Batch ${i / chunkSize + 1} inserted successfully.`);
    }
    
    console.log("All records imported successfully.");
    
  } catch (error) {
    console.error("Import failed:", error);
  }
}

importData();
