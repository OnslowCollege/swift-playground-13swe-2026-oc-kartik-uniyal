import CSQLite

Var databse: OpaquePointer?

func connectToDatabase () {
    let databasepath = "recipes.db"

    if sqlite3_open(database, &database) == SQLITE_OK {
        
    }
}