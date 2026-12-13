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

func addRecipe(name: String, instructions: String) {
    do {
        try dbQueue.write { db in
            var recipe = Recipe(
                id: nil,
                name: name,
                instructions: instructions,
                dateAdded: Date()
            )

            try recipe.insert(db)
        }
        print("Recipe added successfully")
    } catch {
        print("Error adding recipe: \(error)")
    }
}

func addIngredient(name: String) {
    do {
        try dbQueue.write { db in
            var ingredient = Ingredients(
                id: nil,
                name: name
            )
            try ingredient.insert(db)
        }
        print("Ingredient added successfully")
    } catch {
        print("Error adding Ingredient: \(error)")
    }
}

struct Recipe: Identifiable, Codable, FetchableRecord, PersistableRecord {
    static let databaseTableName = "recipes"

    var id: Int?
    var name: String
    var instructions: String
    var dateAdded: Date
}

struct Ingredients: Identifiable, Codable, FetchableRecord, PersistableRecord {
    var id: Int?
    var name: String
}

struct recipeIngredient: Identifiable, Codable, FetchableRecord, PersistableRecord {
    static let databaseTableName = "recipeIngredients"
    var id: Int?
    var recipeID: Int
    var ingredientID: Int
    var quantity: Double
    var unit: String
}

func addRecipeIngredient(recipeID: Int, ingredientID: Int, quantity: Double, unit: String) {
    do {
        try dbQueue.write { db in
            var recipeIngredient = recipeIngredient(
                id: nil,
                recipeID: recipeID,
                ingredientID: ingredientID,
                quantity: quantity,
                unit: unit
            )
            try recipeIngredient.insert(db)
        }
        print("Recipe ingredient added successfully")
    } catch {
        print("Error adding recipe ingredient: \(error)")
    }
}

print("Enter recipe name: ")
let recipeName = readLine() ?? ""

print("Enter recipe instruction: ")
let recipeInstructions = readLine() ?? ""

print("Enter ingredient name")
let ingredientName = readLine() ?? ""

addRecipe(name: recipeName, instructions: recipeInstructions)
addIngredient(name: ingredientName)

addRecipeIngredient(recipeID: 1, ingredientID: 1, quantity: 2, unit: "cups")