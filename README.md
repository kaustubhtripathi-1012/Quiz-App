## App Development — Quiz App

A 10-question multiple-choice Flutter quiz app on **Flutter & Dart** with live progress tracking, instant answer feedback, scoring, and a results screen with restart support. 

## Features

- **Question Model & Pool (`Question`):** Models each question with `text`, `options`, and `answerIndex`, plus a `shuffled()` helper that randomizes option order while keeping `answerIndex` accurate.
- **Randomized 10-Question Attempts:** Draws `quizLength = 10` questions from a 15-question pool (`questions`) via `pickQuestions()`, shuffling both question order and option order on every run and restart.
- **Progress & Score Tracking:** Displays `Question X of 10`, a `LinearProgressIndicator`, and the live `Score` in the app bar.
- **Instant Visual Feedback & Tap Lock:**
  - Highlights the correct option in green (`Colors.green.shade100`) with a check icon (`Icons.check_circle`).
  - Highlights a wrong selection in red (`Colors.red.shade100`) with a cancel icon (`Icons.cancel`).
  - Disables further taps once answered (`answered ? null : () => choose(i)`) to prevent double scoring.
- **Conditional Navigation:** Reveals a `Next` button (`See results` on the final question) only after an option is selected.
- **Results Screen & Restart:** Displays the final `Score: X / 10`, a tiered performance message, and a `Try again` button (`go(0)`) that resets state and starts a new shuffled quiz.

## Screenshots

Sample attempt showing **10 random questions drawn from the 15-question pool** (with shuffled options) followed by the results screen:

<p>
  <img src="screenshots/question-01.png" width="180" alt="Random Question 1 of 10" />
  <img src="screenshots/question-02.png" width="180" alt="Random Question 2 of 10" />
  <img src="screenshots/question-03.png" width="180" alt="Random Question 3 of 10" />
  <img src="screenshots/question-04.png" width="180" alt="Random Question 4 of 10" />
  <img src="screenshots/question-05.png" width="180" alt="Random Question 5 of 10" />
  <img src="screenshots/question-06.png" width="180" alt="Random Question 6 of 10" />
  <img src="screenshots/question-07.png" width="180" alt="Random Question 7 of 10" />
  <img src="screenshots/question-08.png" width="180" alt="Random Question 8 of 10" />
  <img src="screenshots/question-09.png" width="180" alt="Random Question 9 of 10" />
  <img src="screenshots/question-10.png" width="180" alt="Random Question 10 of 10" />
  <img src="screenshots/results.png" width="180" alt="Results Screen" />
</p>

## How It Works (`main.dart`)

- **`Question` (`main.dart`):** Immutable data class (`text`, `options`, `answerIndex`) with `shuffled()`.
- **`questions` & `pickQuestions()`:** 15 Flutter & Dart questions; each attempt selects 10 shuffled questions.
- **`_QuizPageState`:**
  - `index` — current question index (`0` to `9`; `>= total` shows the results screen).
  - `score` — number of correct answers so far.
  - `int? selected` — `null` while unanswered; stores the chosen option index once tapped.
  - `qs` — the active list of 10 `Question` objects for the current attempt.
  - `choose(int i)` — records `selected` and increments `score` if `i == qs[index].answerIndex`.
  - `go(int to)` — advances to the next question or, when `to == 0`, resets `index`, `selected`, `score`, and picks a new set of 10 questions.

## Question Bank (15 Questions, 10 Per Attempt)

1. Which programming language does Flutter use? — **Dart**
2. In Flutter, almost everything on screen is a... — **Widget**
3. Which kind of widget can hold data that changes over time? — **StatefulWidget**
4. Which method tells Flutter to rebuild a StatefulWidget? — **setState()**
5. Which widget lays its children out vertically? — **Column**
6. Which widget places children on top of each other? — **Stack**
7. Which file lists a Flutter project's dependencies? — **pubspec.yaml**
8. Which function is the entry point of a Dart program? — **main()**
9. Which widget gives a screen an app bar and a body? — **Scaffold**
10. In Dart, what does the `?` in `"int? x"` mean? — **x can be null**
11. Which widget is used to show a scrollable list? — **ListView**
12. Which command creates a new Flutter project? — **flutter create**
13. Which widget adds empty space around its child? — **Padding**
14. Which widget is a raised, tappable button? — **ElevatedButton**
15. Which Dart keyword creates a compile-time constant? — **const**

## Running the App

### Option 1: DartPad (No Install Required)
1. Open [dartpad.dev](https://dartpad.dev).
2. Paste the contents of [`main.dart`](./main.dart) into the editor.
3. Click **Run**.

### Option 2: Local Flutter SDK
```bash
flutter run -t main.dart
```
