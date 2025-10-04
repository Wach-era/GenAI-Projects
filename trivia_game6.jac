import from byllm.llm { Model }

# glob llm = Model(model_name="gpt-4o",verbose=False);
 glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

def ai_feedback(question: str, correct_answer: int, user_answer: int) by llm();

walker MathTutor {
    has question: str;
    has correct_answer: int;

    can start with root entry;
}

with entry:__main__ {
    root spawn MathTutor("What is 6 * 7?", 42);
}