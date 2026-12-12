import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;
  final Map<String, String> playerAnswers = {};

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "q1",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "q2",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(String questionId, String answer) {
    playerAnswers[questionId] = answer;
  }

  int get score {
    int total = 0;
    for (final question in quiz.questions) {
      if (playerAnswers[question.id] == question.goodAnswer) total++;
    }
    return total;
  }

  void resetAnswers() => playerAnswers.clear();
}