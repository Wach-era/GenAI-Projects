impl MathTutor.start {
    print("Welcome to the AI Math Tutor!\n");

    user_input = input(self.question + " ");
    user_answer = int(user_input);

    if user_answer == self.correct_answer {
        print("\nCorrect! Great job!");
    } else {
        print("\nOops! Not quite right.");
        message = ai_feedback(self.question, self.correct_answer, user_answer);
        print("\nTutor says:");
        print(message);
    }

    disengage;
}
