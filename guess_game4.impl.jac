impl MathTutor.start {
    print("🧮 Welcome to the AI Math Tutor!\n");

    self.question = "What is 6 * 7?";
    self.correct_answer = 42;

    user_input = input(self.question + " ");
    user_answer = int(user_input);

    if user_answer == self.correct_answer:
        print("\n✅ Correct! Great job!")
    else:
        print("\n❌ Oops! Not quite right.")
        message = ai_feedback(self.question, self.correct_answer, user_answer);
        print("\n📘 Tutor says:");
        print(message);

    disengage;
}