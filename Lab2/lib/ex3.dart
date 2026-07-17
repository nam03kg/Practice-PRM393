int checkScore(double score) {
  if (score >= 90) {
    return 4;
  } else if (score >= 70) {
    return 3;
  } else if (score >= 50) {
    return 2;
  } else {
    return 1;
  }
}

String getDayMessage(String day) {
  switch (day) {
    case 'Monday':
      return 'Start of the week';
    case 'Friday':
      return 'Weekend is close';
    default:
      return 'Mid-week routine';
  }
}

int squareNumber(int x) => x * x;

void main() {
  print('===================================================');
  print('🚀 LAB 2 - EXERCISE 3: CONTROL FLOW & FUNCTIONS');
  print('===================================================\n');

  double myScore = 85.5;
  int gradeResult = checkScore(myScore);
  print('Score: $myScore -> Grade level: $gradeResult');

  String today = 'Monday';
  String dayMessage = getDayMessage(today);
  print('Day: $today -> Message: $dayMessage');

  List<String> items = ['Apple', 'Banana', 'Orange'];

  print('\nUsing standard for loop:');
  for (int i = 0; i < items.length; i++) {
    print('Index $i: ${items[i]}');
  }

  print('\nUsing for-in loop:');
  for (var item in items) {
    print('Item: $item');
  }

  print('\nUsing forEach loop:');
  items.forEach((item) {
    print('ForEach item: $item');
  });

  int inputVal = 5;
  print('\nArrow function result (Square of $inputVal): ${squareNumber(inputVal)}');

  print('\n===================================================');
}
