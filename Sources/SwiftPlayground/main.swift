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

func displayRecipe(id: Int) {
    do {
        let recipe = try dbQueue.read { db in
        try Recipe.fetchOne(db, key: id)
        }
        if let recipe = recipe {
            print("Recipe: \(recipe.name)")
            print("Instructions: \(recipe.instructions)")
        } else {
            print("Recipe not found")
        }
    }catch {
        print("Error displaying recipe: \(error)")
    }
}

func searchRecipes(searchTerm: String) {
    do {
        let recipes = try dbQueue.read { db in
        try Recipe.filter(
            Column("name").like("%\(searchTerm)%")
        ).fetchAll(db)
        }
        for recipe in recipes {
            print("ID: \(recipe.id ?? 0)")
            print("Recipe: \(recipe.name)")
            print("Instructiosn: \(recipe.instructions)")
        }
    } catch{
    print("Error searching recipes \(error)")
} 
}

print("--------- RECIPE STORAGE SYSTEM ---------")
print("1. View a recipe")
print("2. Add a recipe")
print("3. Search a recipe")
print("4. Exit")

print("Please choose an option: ")
let choice = readLine()

switch choice {
    case "1":
    print("Enter recipe ID: ")
    if let input = readLine(), let id = Int(input) {
        displayRecipe(id: id)
    }else {
        print("Invalid recipe ID")
    }
    case "2":
    print("Enter recipe name: ")
    let name = readLine() ?? ""

    print("Enter recipe instructions: ")
    let instructions = readLine() ?? ""

    addRecipe(name: name, instructions: instructions)
    case "3":
    print("Enter recipe name to search")
    let searchTerm = readLine() ?? ""

    searchRecipes(searchTerm: searchTerm)
    case "4":
    print("Thank you for using the system")
    default:
    print("Invalid option")
}