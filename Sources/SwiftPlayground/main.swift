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

func addRecipe(name: String, instructions: String) -> Int? {
    do {
        let recipeID = try dbQueue.write { db -> Int in
            let recipe = Recipe(
                id: nil,
                name: name,
                instructions: instructions,
                dateAdded: Date()
            )

            try recipe.insert(db)

            return Int(db.lastInsertedRowID)
        }

        print("Recipe added successfully")
        return recipeID

    } catch {
        print("A recipe with this name already exist")
        return nil
    }
}

func addIngredient(name: String) -> Int? {
    do {
        let ingredientID = try dbQueue.write { db -> Int in
            let ingredient = Ingredients(
                id: nil,
                name: name
            )

            try ingredient.insert(db)
            return Int(db.lastInsertedRowID)
        }
        print("Ingredient added successfully")
        return ingredientID

    } catch {
        print("Ingredient already exists or could not be added")
        return nil
    }
}

func getIngredientID(name: String) -> Int? {
    do {
        return try dbQueue.read { db in
            try Ingredients
                .filter(Column("name") == name)
                .fetchOne(db)?.id
        }
    } catch {
        print("Error finding ingrediant")
        return nil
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
            let recipeIngredient = recipeIngredient(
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
            print("\n\(recipe.name.uppercased())")
            print("Ingredients")

            let ingredients = try dbQueue.read { db in
                try Row.fetchAll(
                    db,
                    sql: """
                        SELECT ingredients.name, recipeIngredients.quantity, recipeIngredients.unit FROM ingredients
                        JOIN recipeIngredients ON ingredients.id = recipeIngredients.ingredientID
                        WHERE recipeIngredients.recipeID = ? 
                        """, arguments: [id])
            }
            for ingrediant in ingredients {
                print(
                    "- \(ingrediant["quantity"] as Double) \(ingrediant ["unit"] as String) \(ingrediant["name"] as String)"
                )
            }

            print("\nINSTRUCTIONS")
            print(recipe.instructions)
        } else {
            print("Recipe not found")
        }
    } catch {
        print("Error displaying recipe: \(error)")
    }
}

func displayRecentRecipes() {
    do {
        let recipes = try dbQueue.read { db in
            try Recipe
                .order(Column("dateAdded").desc)
                .limit(5)
                .fetchAll(db)
        }
        print("\nRECENTLY ADDED RECIPES")

        for recipe in recipes {
            print("\(recipe.id ?? 0). \(recipe.name)")
        }
    } catch {
        print("Error displaying recent recipes: \(error)")
    }
}

func clearScreen() {
    print("\nPress enter to continue")
    _ = readLine()
    print("\u{001B}[H\u{001B}[2J", terminator: "")
}

func searchRecipes(searchTerm: String) {
    if searchTerm.trimmingCharacters(in: .whitespaces).isEmpty {
        print("Please enter something to search")
        return
    }
    do {
        let recipes = try dbQueue.read { db in
            try Recipe.fetchAll(
                db,
                sql: """
                    SELECT DISTINCT recipes.*
                    FROM recipes 
                    LEFT JOIN recipeIngredients ON recipes.id = recipeIngredients.recipeID
                    LEFT JOIN ingredients ON recipeIngredients.ingredientID = ingredients.id
                    WHERE recipes.name LIKE ?
                    OR ingredients.name LIKE ?
                    OR recipes.instructions LIKE ?
                    """,
                arguments: [
                    "%\(searchTerm)%",
                    "%\(searchTerm)%",
                    "%\(searchTerm)%",

                ])
        }
        if recipes.isEmpty {
            print("No recipes found. Please try search something else")
        } else {
            for recipe in recipes {
                print("ID: \(recipe.id ?? 0)")
                print("Recipe: \(recipe.name)")
                print("Instructiosn: \(recipe.instructions)")
            }
        }
    } catch {
        print("Error searching recipes \(error)")
    }
}

var running = true

while running {
    print("--------- RECIPE STORAGE SYSTEM ---------")
    print("1. View a recipe")
    print("2. Add a recipe")
    print("3. Search a recipe")
    print("4. View the 5 most recently added recipes")
    print("5. Exit")

    print("Please choose an option: ")
    let choice = readLine()

    switch choice {
    case "1":
        print("Enter recipe ID: ")
        if let input = readLine(), let id = Int(input) {
            displayRecipe(id: id)
            clearScreen()
        } else {
            print("Invalid recipe ID")
        }
    case "2":
        print("Enter recipe name: ")
        let name = readLine() ?? ""

        if name.trimmingCharacters(in: .whitespaces).isEmpty {
            print("Recipe name cannot be empty")
        } else {
            print("Enter recipe instructions")
            let instructions = readLine() ?? ""

            if instructions.trimmingCharacters(in: .whitespaces).isEmpty {
                print("Recipe instructions cannot be empty")
            } else {
                if let recipeID = addRecipe(name: name, instructions: instructions) {
                    print("Enter ingredients (type done when finished): ")

                    while true {
                        print("Ingredient name: ")
                        let ingrediantName = readLine() ?? ""

                        if ingrediantName.lowercased() == "done" {
                            break
                        }

                        _ = addIngredient(name: ingrediantName)
                        if let ingredientID = getIngredientID(name: ingrediantName) {
                            print("Quantity: ")
                            let quantity = Double(readLine() ?? "") ?? 0

                            print("Unit (g, kg, mL, L, t, T, cup): ")
                            let unit = readLine() ?? ""

                            addRecipeIngredient(
                                recipeID: recipeID, ingredientID: ingredientID, quantity: quantity,
                                unit: unit)

                        }
                    }
                }
            }
            clearScreen()

        }
    case "3":
        print("Enter recipe name to search")
        let searchTerm = readLine() ?? ""

        searchRecipes(searchTerm: searchTerm)
        clearScreen()

    case "4":
        displayRecentRecipes()
        clearScreen()

    case "5":
        print("Thank you for using the system")
        running = false
    default:
        print("Invalid option")
    }
}
