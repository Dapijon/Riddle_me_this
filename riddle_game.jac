"""Riddle Challenge Game (Text-only version)"""

import random;
import from byllm.llm { Model }

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

"""
Ask the LLM for a random riddle and its answer
"""
def get_riddle() -> dict by llm();

"""
Check the player's guess and give a hint if it's incorrect
"""
def check_answer(riddle: dict, guess: str) -> str by llm();

walker RiddleGame {
    has riddle: dict;
    has attempts: int = 3;

    can start with entry {
        print("Welcome to the Riddle Challenge!");
        print("You have 3 attempts to solve a riddle.");
        riddle = get_riddle();
        print("Here is your riddle:");
        print(riddle["question"]);
    }

    can take_turn with entry {
        if attempts <= 0 {
            print("You are out of attempts.");
            print(f"The correct answer was: {riddle['answer']}");
            exit;
        }

        answer = input("Your guess: ").strip();
        feedback = check_answer(riddle, answer);

        if "correct" in feedback.lower():
            print("That is correct! Well done.");
            exit;
        else:
            print(f"Incorrect: {feedback}");
            attempts -= 1;
            print(f"Attempts remaining: {attempts}");
    }
}

# CLI entry point
with entry:__main__ {
    root spawn RiddleGame();
}
