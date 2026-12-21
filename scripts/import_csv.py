import pymysql

# Connect to MySQL
conn = pymysql.connect(
    host="localhost",
    user="",
    password="",
    database="churn_analysis",
    local_infile=True
)

try:
    cursor = conn.cursor()

    # Import CSV into existing table
    query = """
    LOAD DATA LOCAL INFILE
''
    INTO TABLE churn
    FIELDS TERMINATED BY ','
    OPTIONALLY ENCLOSED BY '"'
    LINES TERMINATED BY '\\r\\n'
    IGNORE 1 ROWS
    """

    cursor.execute(query)
    conn.commit()

    print("Data imported successfully!")
    print("Total rows inserted:", cursor.rowcount)

except Exception as e:
    conn.rollback()
    print("Error:", e)

finally:
    cursor.close()
    conn.close()
