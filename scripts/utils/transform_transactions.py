import csv
import sys
import uuid

def transform_transactions_csv(input_file, output_file):
    """
    Transform transactions.csv to match the database schema field names.
    
    CSV field mapping:
    - usuario_email -> user_id (needs email to UUID lookup, will keep as notes)
    - descripcion -> name
    - monto -> amount
    - tipo -> type
    - categoria -> category
    - fecha -> date
    - frecuencia -> frequency
    - notas -> notes
    - creado_en -> created_at
    - actualizado_en -> updated_at
    
    Note: user_id requires UUID lookup from email. We'll generate new UUIDs 
    and keep the email in notes for manual mapping, or you'll need to update 
    user_id separately based on your user profiles table.
    """
    
    # Field mapping
    field_mapping = {
        'usuario_email': 'user_id',  # WARNING: This needs email-to-UUID conversion
        'descripcion': 'name',
        'monto': 'amount',
        'tipo': 'type',
        'categoria': 'category',
        'fecha': 'date',
        'frecuencia': 'frequency',
        'notas': 'notes',
        'creado_en': 'created_at',
        'actualizado_en': 'updated_at'
    }
    
    # New column order matching database schema
    new_columns = ['id', 'user_id', 'name', 'amount', 'type', 'category', 'date', 'frequency', 'notes', 'created_at', 'updated_at']
    
    with open(input_file, 'r', encoding='utf-8') as infile, open(output_file, 'w', encoding='utf-8', newline='') as outfile:
        reader = csv.DictReader(infile)
        
        # Check if columns match expectations
        print(f"Input CSV columns: {reader.fieldnames}")
        
        writer = csv.DictWriter(outfile, fieldnames=new_columns)
        writer.writeheader()
        
        row_count = 0
        for row in reader:
            # Create new row with mapped field names
            new_row = {}
            
            # Keep id as is
            new_row['id'] = row.get('id', str(uuid.uuid4()))
            
            # Map usuario_email to user_id (keeping email for now - needs manual UUID mapping)
            new_row['user_id'] = row.get('usuario_email', '')
            
            # Map descripcion to name
            new_row['name'] = row.get('descripcion', '')
            
            # Map monto to amount
            new_row['amount'] = row.get('monto', '')
            
            # Map tipo to type
            new_row['type'] = row.get('tipo', '')
            
            # Map categoria to category
            new_row['category'] = row.get('categoria', '')
            
            # Map fecha to date
            new_row['date'] = row.get('fecha', '')
            
            # Map frecuencia to frequency
            new_row['frequency'] = row.get('frecuencia', 'one-time')
            
            # Map notas to notes
            new_row['notes'] = row.get('notas', '')
            
            # Map creado_en to created_at
            new_row['created_at'] = row.get('creado_en', '')
            
            # Map actualizado_en to updated_at
            new_row['updated_at'] = row.get('actualizado_en', '')
            
            writer.writerow(new_row)
            row_count += 1
        
        print(f"Transformed {row_count} rows")
        print(f"Output CSV columns: {new_columns}")
        print(f"\nWARNING: user_id column contains email addresses. You need to:")
        print(f"  1. Look up UUIDs from your profiles table by email")
        print(f"  2. Or use a database query to join and update user_id")

if __name__ == '__main__':
    input_file = '/Users/jorgeeduardocuellarvelasquez/Downloads/transactions.csv'
    output_file = '/Users/jorgeeduardocuellarvelasquez/Downloads/transactions_transformed.csv'
    
    transform_transactions_csv(input_file, output_file)
    print(f"\nTransformed file saved to: {output_file}")
