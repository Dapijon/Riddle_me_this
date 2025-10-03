"""Riddle Challenge Game"""

import from byllm.llm {Model}

glob llm = Model(model_name="gemini/gemini-2.0-flash");

# Ask the LLM for a random riddle and its answer
def get_riddle() -> dict[str, str] by llm();

# Check the player's guess and give a hint if it's incorrect
def check_answer(riddle: dict[str, str], guess: str) -> str by llm();

walker RiddleGame {
    has riddle: dict[str, str] = {};
    has attempts: int = 3;

    can start with entry {
        print("Welcome to the Riddle Challenge!");
        print("You have 3 attempts to solve a riddle.\n");
        
        # Get riddle from AI
        riddle = get_riddle();
        
        # Debug: print what we got
        print(f"DEBUG: Riddle returned: {riddle}");
        print(f"DEBUG: Type: {type(riddle)}\n");
        
        # Check if riddle has the right format
        if not isinstance(riddle, dict) or "question" not in riddle {
            print("Error: Could not generate a proper riddle. Please try again.");
            disengage;
        }
        
        print("Here is your riddle:");
        print(riddle["question"]);
        print();
    }

    can take_turn with entry {
        if attempts <= 0 {
            print("You are out of attempts.");
            print(f"The correct answer was: {riddle['answer']}");
            disengage;
        }

        answer = input("Your guess: ").strip();
        feedback = check_answer(riddle, answer);

        if "correct" in feedback.lower() {
            print("That is correct! Well done!");
            disengage;
        } else {
            print(f"Incorrect: {feedback}");
            attempts -= 1;
            print(f"Attempts remaining: {attempts}\n");
        }
    }
}

with entry {
    root spawn RiddleGame();
}