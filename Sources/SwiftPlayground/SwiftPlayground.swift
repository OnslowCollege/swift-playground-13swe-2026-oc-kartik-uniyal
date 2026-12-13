import CSQLite

@main
struct SwiftPlayground {
    static func main() {
        var database: OpaquePointer?
        let databasePath = "recipes.db"

        if sqlite3_open(databasePath, &database) == SQLITE_OK {
            print("Database connected successfully!")
        } else {
            print("Error connecting to database.")
        }

        if let database {
            sqlite3_close(database)
        }
    }
}
