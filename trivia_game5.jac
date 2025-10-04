"""A Simple Trivia Game"""

walker TriviaGame {
    has score: int = 0;

    can start with `root entry;
    can answer_question with question entry;
}

node question {
    has text: str;
    has answer: str;
}

# Entry point
with entry {
    root spawn TriviaGame();
}

impl TriviaGame.start {
    print("🎮 Welcome to the Trivia Game!");
    print("Let's see how many you can get right!\n");

    # Create a chain of questions
    q1 = root ++> question("What is the capital of France?", "Paris");
    q2 = q1 ++> question("What planet is known as the Red Planet?", "Mars");
    q3 = q2 ++> question("Who wrote 'Hamlet'?", "Shakespeare");

    # Start from the first question
    visit q1;
}

impl TriviaGame.answer_question {
    print(here.text);
    guess = input("Your answer: ");

    if guess.lower() == here.answer.lower() {
        print("Correct!\n");
        self.score += 1;
    } else {
        print(f"Oops! The right answer was: {here.answer}");
    }

    # If there's another question ahead, go to it
    if [-->] {
        visit [-->];
    } else {
        print(f"Game Over! Your score: {self.score}/3");
        disengage;
    }
}
