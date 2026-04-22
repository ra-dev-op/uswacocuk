
export type AppMode = 'onboarding' | 'child' | 'parent';

export type ChildScreen = 'home' | 'letters' | 'values' | 'stories' | 'badges' | 'profile' | 'settings';

export type ParentScreen = 'dashboard' | 'children' | 'content' | 'reports' | 'subscription' | 'settings';

export type UserLevel = 'Filiz' | 'Gelişen' | 'Erdemli';

export interface ChildProfile {
  id: string;
  name: string;
  age: number;
  avatar: string;
  level: UserLevel;
  totalPoints: number; // Işık Puan
  dailyGoalMinutes: number;
  progressMinutes: number;
  completedValues: string[];
  badges: string[];
  weeklyStreak: number;
  isPremium: boolean;
}

export interface MiniGame {
  type: string;
  description: string;
  cognitiveFocus: string;
  difficulty: 'Kolay' | 'Orta' | 'Zor';
}

export interface ValueStoryScene {
  scene: number;
  text: string;
  image?: string;
}

export interface ValueMiniGame {
  type: string;
  scenario: string;
  options: string[];
  correctAnswer: string;
}

export interface ValueItem {
  id: string;
  name: string;
  definition: string;
  description: string;
  progress: number;
  scenes: number;
  status: 'new' | 'ongoing' | 'completed' | 'locked';
  isPremium: boolean;
  story: ValueStoryScene[];
  tasks: string[];
  miniGame: ValueMiniGame;
  assessment: { question: string; options: string[]; correct: string }[];
  sensoryActivity: string;
  parentAdvice: string;
  familyActivity: string;
  weeklyTask: string;
  pointsReward: number;
}

export interface Letter {
  id: string;
  char: string;
  name: string;
  example: string;
  pedagogyNote: string;
  rhyme: string[];
  learningGoal: string;
  valueConnection: string;
  status: 'new' | 'ongoing' | 'completed' | 'locked';
  writingSteps: string[];
  strokeDirection: string;
  motorFocus: string;
  introVoice: string;
  rhymeVoice: string;
  miniGame: MiniGame;
  sensoryActivity: string;
  difficultyLevel: 'Kolay' | 'Orta' | 'Zor';
  curriculumMonth: number;
  curriculumWeek: number;
  weeklyTask: string;
  familyActivity: string;
}

export interface Badge {
  id: string;
  name: string;
  description: string;
  category: 'Letter' | 'Value' | 'Thematic' | 'Character';
  isUnlocked: boolean;
  level: 1 | 2 | 3; // 1: Bronz, 2: Gümüş, 3: Altın
  progress: number;
  total: number;
  pedagogyNote: string;
  valueConnection: string;
  parentTip: string;
  colorScheme: string; // Tailwind class
}

export interface CurriculumMonth {
  month: number;
  letters: string[];
}
