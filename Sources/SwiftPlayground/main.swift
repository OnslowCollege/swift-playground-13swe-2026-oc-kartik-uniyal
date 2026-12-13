import CSQLite

var database: OpaquePointer?

func connectToDatabase () {
    let databasePath = "recipes.db"

    if sqlite3_open(databasePath, &database) == SQLITE_OK {
        print("Database connected successfully!")
    } else {
        print("Error connection to database")
    }
}