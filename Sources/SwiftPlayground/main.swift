import Foundation
import GRDB

let dbQueue = try DatabaseQueue(path: "recipes.db")

print("Recipe database connected successfully")

func createRecipesTable() {
    do {
        try dbQueue.write { db in
            try db.create(table: "recipes", ifNotExists: true) { table in
                table.autoIncrementedPrimaryKey("id")
                table.column("name", .text).notNull()
                table.column("instructions", .text).notNull()
                table.column("dateAdded", .datetime).notNull()
            }
        }
        print("Recipes table created successfully")
    } catch {
        print("Error creating recipes table: \(error)")
    }
}

func createIngredientsTable() {
    do {
        try dbQueue.write { db in
            try db.create(table: "ingredients", ifNotExists: true) { table in
                table.autoIncrementedPrimaryKey("id")
                table.column("name", .text).notNull().unique()
            }
        }
        print("Ingredients table created successfully")
    } catch {
        print(" Error create ingredients table: \(error)")
    }
}

func createRecipeIngredientsTable() {
    do {
        try dbQueue.write { db in
            try db.create(table: "recipeIngredients", ifNotExists: true) { table in
                table.autoIncrementedPrimaryKey("id")
                table.column("recipeID", .integer).notNull()
                table.column("ingredientID", .integer).notNull()
                table.column("quantity", .double).notNull()
                table.column("unit", .text).notNull()
            }
        }
        print("Recipe ingredients table created successfully")
    } catch {
        print("Error creating recipe ingredients table: \(error)")
    }
}

struct Recipe: Identifiable, Codable, FetchableRecord, PersistableRecord {
    var id: Int?
    var name: String
    var instructions: String
    var dateAdded: Date
}

struct Ingredients: Identifiable, Codable, FetchableRecord, PersistableRecord {
    var id: Int?
    var name: String
}