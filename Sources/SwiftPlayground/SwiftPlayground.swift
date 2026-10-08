// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {
    import Foundation
// Made by kartik
// made on 23-07-2025
// Introduction to chaser game
// Global Variables

/// Tracks the users total amount of money
var updatedBank = 0

/// Controls the main game loop
var run = true

/// Stores the chaser the player selects (1, 2, or 3)
var chosenChaser = 0

/// Tracks the players position relative to the chaser in the chase round
var playerPosition = 0

/// Chasers position relative to the player in the chase round
var chaserPosition = 0

/// Money earned per question answered correctly in cash builder round on easy difficulty
let lowerOffer = 200

/// Money earned per question answered correctly in cash builder round on medium difficulty
let mediumOffer = 500

/// Money earned per question answered correctly in cash builder round on hard difficulty
let highOffer = 1000

/// How many steps the chaser moves for each time their action is triggered in chase round
let chaserStepMove = 1

/// Play starting position in chase round
var playerStartingPosition = 3

/// Chaser starting position in chase round
let chaserStartingPosition = 0

/// The percentage chance of the easy chaser to move forward on easy difficulty
let easyChaserChance = 50

/// The percentage chance of the medium chaser to move forward in chase round
let mediumChaserChance = 70

/// The percentage chance of the hard chaser to move forward in chase round
let hardChaserChance = 90

/// Users cash cut in half if they go one step away from the chaser
let halfCashMultiplier = 0.5

/// Users cash doubles if they go one step closer to the chaser
let doubleCashMultiplier = 2.0

/// Users cash stays the same if they stay where they are
let sameCashMultiplier = 1.0

/// Minimum chaser choice the user has to choose from
let minimumChaserChoice = 1

/// Maximum chaser choice the user has to choose from
let maximumChaserChoice = 3

/// Minimum chaser chance that is used to calculate if the chaser moves forward
let minimumChaserChance = 0

/// Maximum chaser chance that is used to calculate if the chaser moves forward
let maximumChaserChance = 100

/// The position the player moves to if they go one step away from the chaser
let oneStepAwayPosition = 1

/// The position the player stays at if they stay where they are
let stayPosition = 2

/// The position the player moves to if they go one step closer to the chaser
let oneStepCloserPosition = 3

/// The chaser number that represents the easy chaser
let easyChaser = 1

/// The chaser number that represents the medium chaser
let mediumChaser = 2

/// The chaser number that represents the hard chaser
let hardChaser = 3

// A question struct that stores the question text, options, and index of the correct answer
struct Question {
    let text: String
    let options: [String]
    let correctAnswerIndex: Int
}

/// Easy questions for the user to choose from, designed for beginners
let easyQuestions: [Question] = [
    Question(
        text: "1. What was the name of the writing system used in ancient Egypt?",
        options: ["Cuneiform", "Hieroglyphics", "Latin", "Sanskrit"], correctAnswerIndex: 1),
    Question(
        text: "2. What crop was most important for food in ancient Egypt?",
        options: ["Barley", "Rice", "Maize", "Wheat"], correctAnswerIndex: 3),
    Question(
        text: "3. Who was the famous queen that ruled ancient Egypt and was known for her beauty?",
        options: ["Hatshepsut", "Cleopatra", "Nefertari", "Isis"], correctAnswerIndex: 1),
    Question(
        text: "4. What river was essential to ancient Egypt?",
        options: ["Amazon", "Tigris", "Euphrates", "Nile"], correctAnswerIndex: 3),
    Question(
        text: "5. What animal was often worshipped as a sacred animal in ancient Egypt?",
        options: ["Dog", "Cat", "Snake", "Falcon"], correctAnswerIndex: 1),
    Question(
        text: "6. What did ancient Egyptians build as tombs for their pharaohs other than pyramids?",
        options: ["Temples", "Obelisks", "Mastabas", "Granaries"], correctAnswerIndex: 2),
    Question(
        text: "7. What colour was the crown of Upper Egypt?",
        options: ["Red", "White", "Green", "Blue"], correctAnswerIndex: 1),
    Question(
        text: "8. What was the purpose of mummification?",
        options: [
            "To worship gods", "To scare enemies", "To preserve the body for the after life",
            "To let their souls rest in peace",
        ], correctAnswerIndex: 2),
    Question(
        text: "9. What is the symbol called that represents life in ancient Egypt?",
        options: ["Ankh", "Scarab", "Eye of Horus", "Sphinx"], correctAnswerIndex: 0),
    Question(
        text: "10 What is the name of the sun God in ancient Egypt?",
        options: ["Ra", "Osiris", "Thoth", "Set"], correctAnswerIndex: 0),
]

// Medium questions for the user to choose from, more challenging
let mediumQuestions: [Question] = [
    Question(
        text: "1. Who was the youngest pharaoh of ancient Egypt?",
        options: ["Ramses the second", "Tutankhamun", "Djoser", "Akhenaten"], correctAnswerIndex: 1),
    Question(
        text: "2. Which queen was allied with Julius Caesar and Mark Antony?",
        options: ["Nefertari", "Hatshepsut", "Cleopatra", "Sobekneferu"], correctAnswerIndex: 2),
    Question(
        text: "3 What system was invented by Egyptians to measure flooding of the Nile?",
        options: ["Sundial", "Nilometer", "Calendar", "Astrolabe"], correctAnswerIndex: 1),
    Question(
        text: "4. What structure guards the Great Pyramid of Giza?",
        options: ["Obelisk", "Sphinx", "Temple", "Pharaoh Statue"], correctAnswerIndex: 1),
    Question(
        text: "5. Which god is depicted with the head of a jackal and is associated with mummification?",
        options: ["Anubis", "Set", "Thoth", "Osiris"], correctAnswerIndex: 0),
    Question(
        text: "6. What was the main purpose of the Rosetta Stone?",
        options: ["To decode hieroglyphs", "To worship gods", "To mark territory", "To cast spells"],
        correctAnswerIndex: 0),
    Question(
        text: "7. Which Egyptian god was believed to protect the pharaoh during coronation ceremonies?",
        options: ["Ra", "Osiris", "Horus", "Anubis"], correctAnswerIndex: 2),
    Question(
        text: "8. Who was the first female pharaoh of Egypt?",
        options: ["Hatshepsut", "Cleopatra", "Nefertiti", "Merneith"], correctAnswerIndex: 0),
    Question(
        text: "9. Which Egyptian structure was used to store grain and other valuables?",
        options: ["Palace", "Temple", "Pyramid", "Granary"], correctAnswerIndex: 3),
    Question(
        text: "10. Which famous Egyptian Pharaoh is credited with building the first pyramid?",
        options: ["Khufu", "Akhenaten", "Djoser", "Tutankhamun"], correctAnswerIndex: 2),

]

// Hard questions for the user to choose from, advanced questions made for more skilled players
let hardQuestions: [Question] = [
    Question(
        text: "1. What was the name of the dynasty that ruled Egypt during the New Kingdom period?",
        options: ["12th Dynasty", "18th Dynasty", "19th Dynasty", "21st Dynasty"], correctAnswerIndex: 1),
    Question(
        text: "2. What is the significance of the temple complex of Karnak in ancient Egyptian religion?",
        options: ["Burial site of pharaohs", "Military base", "Religious center for Amun", "Market and trading hub"],
        correctAnswerIndex: 2),
    Question(
        text: "3. The ancient Egyptians believed the soul was made up of how many parts? Name them.",
        options: ["3", "5", "6", "7"], correctAnswerIndex: 3),
    Question(
        text: "4. Who was the last ruler of the Ptolemaic Kingdom of Egypt?",
        options: ["Alexander the Great", "Ramses the second", "Cleopatra the 7th", "Nefertiti"], correctAnswerIndex: 2),
    Question(
        text: "5. Which ancient Egyptian goddess was associated with love, beauty, and music?",
        options: ["Hathor", "Isis", "Bastet", "Sekhmet"], correctAnswerIndex: 0),
    Question(
        text: "6. In which period  did the Great Pyramid of Giza get constructed?",
        options: ["New Kingdom", "Middle Kingdon", "Old Kingdom", "Late Period"], correctAnswerIndex: 2),
    Question(
        text: "7. What is the term for the ancient Egyptian concept the afterlife, or the journey to the afterlife? ",
        options: ["Ka", "Duat", "Akh", "Ma'at"], correctAnswerIndex: 1),
    Question(
        text: "8.  Who was the vizier during the reign of Pharaoh Akhenaten, known for his reforms?",
        options: ["Imhotep", "Ay", "Thutmose", "Horemheb"], correctAnswerIndex: 1),
    Question(
        text: "9. Which Egyptian god is depicted as a crocodile and was considered the god of chaos?",
        options: ["Sobek", "Set", "Khonsu", "Apophis"], correctAnswerIndex: 0),
    Question(
        text: "10. What was the name of the Egyptian book that contained spells and instructions for the afterlife?",
        options: ["Book of Ra", "Scroll of Thoth", "Book of the Dead", "Pyramid Texts"], correctAnswerIndex: 2),
]

/// Questions used in the chase round
let chaserQuestions: [Question] = [
    Question(
        text: "1. What plant was commonly found along the Nile and used for making papers, boats, and mats?",
        options: ["Papyrus", "Olive", "Lotus", "Cedar"], correctAnswerIndex: 0),
    Question(
        text: "2. What natural material did ancient Egyptians use to make their clothing?",
        options: ["Cotton", "Wool", "Linen", "Silk"],
        correctAnswerIndex: 2),
    Question(
        text:
            "3. Which pharaoh's tomb that was discovered in 1922, is one of the most famous archaeological finds?",
        options: ["Ramses the 2", "Tutankhamun", "Djoser", "Akhenaten"],
        correctAnswerIndex: 1),
    Question(
        text: "4. What was the capital city of ancient Egypt during the old kingdom?",
        options: ["Thebes", "Memphis", "Alexandria", "Luxor"],
        correctAnswerIndex: 1),
    Question(
        text: "5. What animals head was the god of Thoth often portrayed with?",
        options: ["Ibis", "Crocodile", "Cat", "Falcon"],
        correctAnswerIndex: 3),
    Question(
        text: "6. What was the writing material ancient Egyptians used made from reeds called?",
        options: ["Papyrus", "Vellum", "Parchment", "Clay tablets"],
        correctAnswerIndex: 0),
    Question(
        text: "7. Which ancient Egyptian tried to enforce a monotheistic religion worshipping only Aten?",
        options: ["Khufu", "Akhenaten", "Ramses the 2", "Sneferu"], correctAnswerIndex: 1),
    Question(
        text: "8. What structure was used as a fortress and a ceremonial gateway to temples?",
        options: ["Obelisk", "Mastaba", "Hypostyle hall", "Pylon"], correctAnswerIndex: 3),
    Question(
        text: "9. Which pharaoh is credited with building the massive rock temples in Nubia, known as Abu Simbel ",
        options: ["Ramses the 2", "Seti 1", "Amenhorwp the 3", "Thutmose the 3"], correctAnswerIndex: 0),
    Question(
        text: "10. In egyptian mythology, which god weighed the hearts of the dead against the feather of Ma'at?",
        options: ["Horus", "Anubis", "Thoth", "Osiris"], correctAnswerIndex: 1),
]

/// Clears the terminal
func clear() {
    system("clear")
}

/// Prompts the user for a name
///
/// Returns: Their name as a string, returns invalid message if user has invalid input
func userName() -> String {
    print("Please enter your name")
    while true {

        // Checks that the user input is not just empty or whitespace
        if let name = readLine(), !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            // Returns the name after removing extra space lines from the beginning and end
            return name.trimmingCharacters(in: .whitespacesAndNewlines)
        } else {

            // Returns invalid message if user typed invalid input
            print("Invalid, Please enter your name")
        }
    }
}

/// Prints the introduction explaining how the game works
func showIntro() {
    print(
        """
        Welcome to the Chase, Ancient Egypt edition!

        In this game, you will be asked a series of questions about ancient Egypt. Your goal is 
        to answer as many questions correctly as possible. Each question right, 
        you will get an amount of money which you can win once you beat the chaser!
        """)

    // Waits for the user to press enter before it continues
    print("Press Enter to continue")
    _ = readLine()

    // Clears the terminal to make it more readable
    clear()

    /// Prints the second half of the introduction
    print(
        """
        Here's how the game works
        - The game will start with a cash build up round where you'll be asked questions
        - Each answer that you get correct you earn money 
        - You can get help from a friend, but MUST NOT USE THE INTERNET 
        - In chaser round you will be asked a series of questions of your difficulty again and this time can choose a chaser!
        - Answer an many questions as possible and good luck!

        Ready to get started?

        """)
}

/// Prompts the user to select a difficulty level
///
/// Prints invalid messages if user inputs incorrectly
///
/// - Returns: A tuple that contains:
///     - questions: The array of questions the user has to answer based of difficulty chosen
///     - moneyperquestion: How much money the user earns per question based of the difficulty
func chooseDifficulty() -> ([Question], Int) {
    print(
        """
        Please select a difficulty:
        1. Easy
        2. Medium
        3. Hard
        """)

    while true {

        // Gets the user input and returns a case depending on what they choose
        if let userInput = readLine() {
            switch userInput {
                case "1": return (easyQuestions, lowerOffer)
                case "2": return (mediumQuestions, mediumOffer)
                case "3": return (hardQuestions, highOffer)
                default:
                    print("Invalid input, please enter a number between 1-3.")
            }
        }
    }
}

/// Asks the user questions and calculates their total earnings
///
/// - Parameters:
///     - questions: Array of question structs that the user will have to answer
///     - moneyPerQuestion: The amount of money the user gets for each question answered correctly
/// - Returns: Total amount of money the user made during the round
func askQuestions(questions: [Question], moneyPerQuestion: Int) -> Int {
    var bank = 0

    // Loops though all questions and prints each question with multiple-choice options
    for question in questions {
        print(question.text)
        for (index, option) in question.options.enumerated() {
            print("\(index+1) \(option)")
        }
        var validAnswer = false

        // Repeats until the user enters a valid choice
        while !validAnswer {
            if let userAnswer = readLine(),
                let

                    // Converts the users input into an integer and checks if it's within the valid range
                    answerIndex = Int(userAnswer),
                answerIndex >= 1 && answerIndex <= question.options.count
            {

                // Checks if the users answer is correct
                if answerIndex - 1 == question.correctAnswerIndex {

                    // Prints if the user's answer is correct and adds money to their bank
                    bank += moneyPerQuestion
                    print("\u{001B}[32mCorrect!\u{001B}[0m")
                    print("You earned $\(moneyPerQuestion)")
                    print("Bank total: \u{001B}[32m$\(bank)\u{001B}[0m")
                    print("---------------------------")
                    print("")
                } else {

                    // Prints if the user's answer is incorrect
                    print("\u{001B}[31mIncorrect!\u{001B}[0m")
                    print("Bank total: \u{001B}[32m$\(bank)\u{001B}[0m")
                    print("---------------------------")
                    print("")
                }

                // Exits the loop after a valid answer is given
                validAnswer = true
            } else {

                // Prints if user enters invalid input
                print("Please enter a valid number between 1 and 4")
            }
        }
    }

    // Prints once round is complete and returns the bank
    print("Round complete! You made \u{001B}[32m$\(bank)\u{001B}[0m in total")
    return bank
}

/// Prompts the user for an input and tries to convert it to an integer
/// - Parameter prompt: The message displayed to the user
/// - Returns: The user's input as an integer, or nil if the input is not a valid number
func input(forInt prompt: String) -> Int? {
    print(prompt, terminator: "")
    if let chaserChoice = readLine() {
        return Int(chaserChoice)
    } else {
        return nil
    }
}

/// Prompts the user to select a chaser (1-3)
/// Keeps asking until a valid choice is entered
/// - Returns: The selected chaser number as an optional integer
func chaserChoice() -> Int? {
    while true {

        // Asks the user for their choice
        if let choice = input(
            forInt: """
                Please select a chaser from above:  
                """)
        {

            // checks if the choice is within the valid range
            if minimumChaserChoice...maximumChaserChoice ~= choice {
                return choice
            } else {

                // Prints invalid message if user inputs incorrectly
                print("Invalid, please choose a chaser")
            }
        }
    }
}

/// Prompts the user to choose their starting position in the chase round
/// Keeps asking until a valid choice is entered
/// - Parameters:
/// - bank: The players current bank amount
/// - currentPosition: The players current position
/// - Returns: A tuple containing:
///     - The players updated bank amount after applying the cash multiplier
///     - The updated players starting position based on their choice
func startingPosition(bank: Int, currentPosition: Int) -> (Int, Int) {
    print(
        """
        choose your starting position:
        1. One step away from the chaser (earn only 50% of your current cash)
        2. Stay where you are (Keep the same amount)
        3. One step closer to chaser (Double your cash) 
        """)

    // Loops until the user inputs a valid choice
    while true {

        // Reads user input and converts to integer
        if let input = readLine(), let choice = Int(input), minimumChaserChoice...maximumChaserChoice ~= choice {

            // Applies the cash multiplier based on the user's choice
            var newBank = bank
            var newPosition = currentPosition
            if choice == oneStepAwayPosition {

                // Player goes one step away from the chaser and their cash is halved
                newBank = Int(Double(bank) * halfCashMultiplier)
                newPosition += 1
            } else if choice == stayPosition {
                // Player stays where they are and their cash remains the same
                newBank = Int(Double(bank) * sameCashMultiplier)
                newPosition = currentPosition
            } else if choice == oneStepCloserPosition {
                // Player goes one step closer to the chaser and their cash is doubled
                newBank = Int(Double(bank) * doubleCashMultiplier)
                newPosition -= 1
            }

            // Prints the updated bank total
            print("")
            print("Your total is \u{001B}[32m$\(newBank)\u{001B}[0m")

            // Returns both the updated bank amount and player's starting position
            return (newBank, newPosition)
        } else {

            // Prints invalid message if user inputs incorrectly
            print("Invalid, please choose a number between 1-3")
        }
    }
}
/// Runs the main chase round of the game
/// - Parameters:
///    - updatedBank: The players current bank amount from the cash builder round
///   - playerPosition: The players starting position in the chase round
///  - chaserPosition: The chasers starting position in the chase round
/// - chosenChaser: The chaser the player selected (1-3)
/// - questions: The array of questions the player will be asked during the chase round
func chaseRound(updatedBank: Int, playerPosition: Int, chaserPosition: Int, chosenChaser: Int, questions: [Question]) {

    // A editable copy of the questions so they can get removed as they are asked
    var remaningQuestions = questions

    // The current position of the player during the chase round
    var currentPlayerPosition = playerPosition

    // The current position of the chaser during the chase round
    var currentChaserPosition = chaserPosition

    // Loops until there are no questions left or the chaser catches the player
    while !remaningQuestions.isEmpty {

        // Gets the first question from the remaining questions and removes it from the array
        let currentQuestion = remaningQuestions.removeFirst()
        var answered = false

        // Loops until the user enters a valid answer
        while !answered {

            // Prints the question and options
            print(currentQuestion.text)
            for (index, option) in currentQuestion.options.enumerated() {
                print("\(index + 1) \(option)")

                // Reads the user input and tries to convert it to an integer
            }
            let input = readLine() ?? ""
            if let answer = Int(input) {

                // Checks if the answer is within the valid range
                if answer >= 1 && answer <= currentQuestion.options.count {

                    answered = true

                    // Checks if the user's answer is correct
                    if answer - 1 == currentQuestion.correctAnswerIndex {

                        // Prints if user answers correctly
                        print("\u{001B}[32mCorrect!\u{001B}[0m")

                        // Moves the player one step forward
                        currentPlayerPosition += chaserStepMove
                    } else {

                        // Prints if user answers incorrectly and doesn't move the player
                        print("\u{001B}[31mIncorrect!\u{001B}[0m")
                    }
                } else {

                    // Prints invalid message if user inputs outside range
                    print("Invalid, please put a number between 1-4")
                }
            } else {

                // Prints invalid message if user inputs text
                print("Invalid, please input a number between 1-4")
            }
        }

        // Determines if the chaser moves forward based on their chance
        let chaserChance = Int.random(in: minimumChaserChance...maximumChaserChance)

        switch chosenChaser {
            case easyChaser:
                if chaserChance <= easyChaserChance {
                    currentChaserPosition += chaserStepMove
                    print("Chaser has moved one step")
                } else {
                    print("Chaser got the question wrong and didn't move")
                }
            case mediumChaser:
                if chaserChance <= mediumChaserChance {
                    currentChaserPosition += chaserStepMove
                    print("Chaser has moved one step")
                } else {
                    print("Chaser got the question wrong and didn't move")
                }
            case hardChaser:
                if chaserChance <= hardChaserChance {
                    currentChaserPosition += chaserStepMove
                    print("Chaser has moved one step")
                } else {
                    print("Chaser got the question wrong and didn't move")
                }
            default:
                print("Invalid input from chaser")
        }

        // Prints the distance between the player and chaser
        let distance = currentPlayerPosition - currentChaserPosition
        print("The chaser is \(distance) steps behind you")

        print("----------------------------------")
        print("")

        // Checks if the chaser catches up or overtakes the player game ends
        if currentChaserPosition >= currentPlayerPosition {
            print("The  chaser caught you! Game over ")
            // Ends chase round
            return
        }
    }

    // Prints if the user wins the chase round and how much they won
    print("congratulations you won the chase and won \u{001B}[32m$\(updatedBank)\u{001B}[0m!!")
}

// Clears the terminal to make it more readable
clear()
while run {

    // Shows the games introduction
    showIntro()

    // Prompts the user to enter their name
    let name = userName()
    print("")

    // Explains the cash builder round rules to the user
    print(
        "Hello \(name), this is the cash builder round. You will be asked a series of questions of your chosen difficulty. Easy questions will be $200 for every question you get right, medium will be $500 and hard will be $1000 for every question you get correct! Ready to begin?"
    )

    // Calls function that prompts the user to choose a difficulty
    // Returns a tuple
    //  - questions: The array of questions the user has to answer based of difficulty chosen
    //  - moneyperquestion: How much money the user earns per question based of the difficulty
    let (chosenQuestions, moneyPerQuestion) = chooseDifficulty()
    print("")

    // Passes the chosen questions and money per question to the askQuestions function
    // This function returns the total amount of money the user made in the cash builder round
    updatedBank = askQuestions(questions: chosenQuestions, moneyPerQuestion: moneyPerQuestion)

    // Ends the loop
    run = false
}

// Checks if the user made any money in the cash builder round
// If the user bank is at 0 the game ends
if updatedBank == 0 {
    print(
        "\u{001B}[31m You didn't earn any money in the cash builder round. Better luck next time. Game over!\u{001B}[0m"
    )

    // Ends the game if they didn't make any money
    run = false
    exit(0)
}

// Pauses for a few seconds to transition to the next round smoothly
print("Press Enter to continue...")
_ = readLine()

// Explains chase round and the different options to the user
print(
    """
    Good job on the cash build up round. Now it is time for the chaser round, in this round you
    will have a choice between 3 different chasers. 

    1. Easy chaser: More for beginners, easier to beat. 50% chance of chaser answering correctly
    2. Medium chaser: More balanced difficulty. 70% chance of chaser answering correctly
    3. Hard chaser: Very hard and made for more experienced people. 90% chance of chaser answering correctly

    """)

// Keeps asking the user to choose a chaser until they enter a valid choice
while chosenChaser == 0 {
    if let choice = chaserChoice() {

        // Sets the chosen chaser and prints their choice
        chosenChaser = choice
        print("You choose chaser number: \(chosenChaser)")
        print("")

        // Adjusts the user's bank based on their starting position
        (updatedBank, playerStartingPosition) = startingPosition(
            bank: updatedBank, currentPosition: playerStartingPosition)
    } else {
        // If user inputs incorrectly
        print("Please select a chaser")
    }
}

// Starts the chase round using the results from the previous rounds
// Passes in:
//  - updatedBank: The players current bank amount after the cash builder round and their starting position choice
//  - playerStartingPosition: The players starting position in the chase round
//  - chaserStartingPosition: The chasers starting position in the chase round
//  - chosenChaser: The difficulty  chaser the player selected (1-3)
//  - chaserQuestions: The array of questions the player will be asked during the chase round
chaseRound(
    updatedBank: updatedBank, playerPosition: playerStartingPosition, chaserPosition: chaserStartingPosition,
    chosenChaser: chosenChaser, questions: chaserQuestions)

    }
} 
