import 'story.dart';

class StoryBrain {
  int storyNumber = 0;

  final List<Story> storyData = const [
    Story(
      title: 'You are walking home when you find a mysterious object.',
      choice1: 'Pick it up.',
      choice2: 'Leave it.',
      nextStory1: 1,
      nextStory2: 2,
    ),
    Story(
      title: 'The object starts glowing.',
      choice1: 'Touch it.',
      choice2: 'Run away.',
      nextStory1: 3,
      nextStory2: 4,
    ),
    Story(
      title: 'You leave the object and continue home.',
      choice1: 'Restart',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    Story(
      title: 'A secret message appears.',
      choice1: 'Read it.',
      choice2: 'Ignore it.',
      nextStory1: 5,
      nextStory2: 5,
    ),
    Story(
      title: 'You safely return home.',
      choice1: 'Restart',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    Story(
      title: 'The adventure ends.',
      choice1: 'Restart',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
  ];

  Story get currentStory => storyData[storyNumber];

  bool get isEnd => storyNumber == 2 || storyNumber == 4 || storyNumber == 5;

  void nextStory(int choice) {
    storyNumber = choice == 1
        ? currentStory.nextStory1
        : currentStory.nextStory2;
  }

  void restart() {
    storyNumber = 0;
  }
}