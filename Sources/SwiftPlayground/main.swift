import CSQLite

var database: OpaquePointer?

func connectToDatabase () {
    let databasepath = "recipes.db"

    if sqlite3_open(database, &database) == SQLITE_OK {
        print("Database connected successfully!")
    } else {
        print("Error connection to database")
    }
}