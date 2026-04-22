
import React from 'react';
import { Letter, ValueItem, Badge, ChildProfile, CurriculumMonth } from './types';
import { 
  Home, 
  BookOpen, 
  Heart, 
  Music, 
  Award, 
  Settings, 
  LayoutDashboard, 
  Users, 
  FileText, 
  CreditCard
} from 'lucide-react';

export const LEVEL_THRESHOLDS = {
  FILIZ: 0,
  GELISEN: 200,
  ERDEMLI: 500
};

export const POINT_REWARDS = {
  STORY_COMPLETE: 10,
  TASK_COMPLETE: 5,
  GAME_COMPLETE: 5,
  WEEKLY_FINISH: 25,
  PARENT_APPROVAL: 5
};

export const MOCK_PROFILE: ChildProfile = {
  id: '1',
  name: 'Yusuf',
  age: 5,
  avatar: 'https://picsum.photos/seed/yusuf/200/200',
  level: 'Filiz',
  totalPoints: 120,
  dailyGoalMinutes: 10,
  progressMinutes: 4,
  completedValues: ['Saygı'],
  badges: ['1', '6'],
  weeklyStreak: 2,
  isPremium: false,
};

export const LETTERS: Letter[] = [
  {
    id: '1',
    char: 'ا',
    name: 'Elif',
    example: 'Aslan',
    pedagogyNote: 'Dikey çizgi gelişimi.',
    rhyme: ['Elif derler adıma', 'Şeker kattım tadıma'],
    learningGoal: 'Harf tanıma ve ses farkındalığı',
    valueConnection: 'Doğruluk',
    status: 'ongoing',
    writingSteps: ['Yukarıdan aşağı düz bir çizgi çek.'],
    strokeDirection: 'Yukarıdan Aşağı',
    motorFocus: 'Dikey Çizgi',
    introVoice: 'Bu Elif harfi, dimdik durur.',
    rhymeVoice: '',
    miniGame: { type: 'Bulmaca', description: 'Elifleri bul', cognitiveFocus: 'Görsel Algı', difficulty: 'Kolay' },
    sensoryActivity: 'Kum havuzunda parmağınla çiz.',
    difficultyLevel: 'Kolay',
    curriculumMonth: 1,
    curriculumWeek: 1,
    weeklyTask: 'Günde 3 kez Elif harfini kağıda çiz.',
    familyActivity: 'Birlikte Elif harfini boyayın.'
  },
  {
    id: '2',
    char: 'ب',
    name: 'Be',
    example: 'Balık',
    pedagogyNote: 'Yatay kavis ve nokta yerleşimi.',
    rhyme: ['Be harfi bir tekne', 'Altında bir nokta'],
    learningGoal: 'Ses tanıma',
    valueConnection: 'Paylaşma',
    status: 'new',
    writingSteps: ['Soldan sağa kavisli bir çizgi çiz', 'Altına bir nokta koy.'],
    strokeDirection: 'Soldan Sağa',
    motorFocus: 'Kavisli Çizim',
    introVoice: 'Bu Be harfi, altında bir noktası var.',
    rhymeVoice: '',
    miniGame: { type: 'Eşleme', description: 'Noktayı yerine koy', cognitiveFocus: 'Koordinasyon', difficulty: 'Kolay' },
    sensoryActivity: 'Oyun hamuru ile Be harfi yap.',
    difficultyLevel: 'Kolay',
    curriculumMonth: 1,
    curriculumWeek: 2,
    weeklyTask: 'Be harfinin noktasını farklı renklerle boya.',
    familyActivity: 'Balık kraker yerken Be harfini konuşun.'
  }
];

export const VALUES: ValueItem[] = [
  {
    id: '1',
    name: 'Saygı',
    isPremium: false,
    status: 'ongoing',
    progress: 40,
    scenes: 5,
    definition: 'Saygı, nazik olmaktır.',
    description: 'Büyüklere ve arkadaşlara nazik davranıyoruz.',
    pointsReward: 30,
    story: [], tasks: [], miniGame: { type: '', scenario: '', options: [], correctAnswer: '' },
    assessment: [], sensoryActivity: "", parentAdvice: "", familyActivity: "", weeklyTask: ""
  },
  {
    id: '2',
    name: 'Paylaşma',
    isPremium: false,
    status: 'new',
    progress: 0,
    scenes: 5,
    definition: 'Paylaşma, bölüşmektir.',
    description: 'Sevgimizi ve oyuncaklarımızı bölüşüyoruz.',
    pointsReward: 30,
    story: [], tasks: [], miniGame: { type: '', scenario: '', options: [], correctAnswer: '' },
    assessment: [], sensoryActivity: "", parentAdvice: "", familyActivity: "", weeklyTask: ""
  }
];

export const BADGES: Badge[] = [
  // HARF ROZETLERİ
  {
    id: '1',
    name: 'Harf Avcısı',
    description: 'İlk 5 harfi başarıyla tamamladın.',
    category: 'Letter',
    isUnlocked: true,
    level: 1,
    progress: 5,
    total: 5,
    pedagogyNote: 'Erken başarı hissi, özgüveni destekler.',
    valueConnection: 'Azim',
    parentTip: 'Harfleri nesnelere benzeterek oyununuza dahil edin.',
    colorScheme: 'from-primary/10 to-primary/20 text-primary'
  },
  {
    id: '2',
    name: 'Alfabe Dostu',
    description: '15 harfi keşfederek büyük bir adım attın.',
    category: 'Letter',
    isUnlocked: false,
    level: 2,
    progress: 8,
    total: 15,
    pedagogyNote: 'Süreklilik arzusu ve merak duygusunu besler.',
    valueConnection: 'Kararlılık',
    parentTip: 'Çocuğunuzun her harf için kendi tekerlemesini uydurmasına izin verin.',
    colorScheme: 'from-primary/20 to-primary/30 text-primary'
  },
  {
    id: '3',
    name: 'Kalem Ustası',
    description: 'Harfleri zarifçe çizmeyi başardın.',
    category: 'Letter',
    isUnlocked: false,
    level: 1,
    progress: 3,
    total: 10,
    pedagogyNote: 'İnce motor becerileri ve koordinasyon gelişimini ödüllendirir.',
    valueConnection: 'Zarafet',
    parentTip: 'Yazma çalışmalarını kum veya un üzerinde yaparak duyusal deneyimi artırın.',
    colorScheme: 'from-secondary/10 to-secondary/20 text-secondary'
  },
  {
    id: '4',
    name: 'Ses Dedektifi',
    description: 'Harflerin seslerini mükemmel ayırt ediyorsun.',
    category: 'Letter',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 5,
    pedagogyNote: 'İşitsel dikkat and odaklanma yeteneğini güçlendirir.',
    valueConnection: 'Dikkat',
    parentTip: 'Günlük hayatta duyduğunuz seslerin hangi harfe benzediğini konuşun.',
    colorScheme: 'from-accent/10 to-accent/20 text-accent'
  },
  {
    id: '5',
    name: 'Kelime Gezgini',
    description: 'Harflerden yeni kelimeler ürettin.',
    category: 'Letter',
    isUnlocked: false,
    level: 1,
    progress: 2,
    total: 5,
    pedagogyNote: 'Bilişsel esneklik ve kelime dağarcığı gelişimini destekler.',
    valueConnection: 'Keşif',
    parentTip: 'Yeni kelimeleri resimleyerek bir kelime defteri oluşturun.',
    colorScheme: 'from-terracotta/10 to-terracotta/20 text-terracotta'
  },

  // DEĞER ROZETLERİ
  {
    id: '6',
    name: 'Nazik Kalp',
    description: 'Saygı değerini öğrenerek kalpleri ısıttın.',
    category: 'Value',
    isUnlocked: true,
    level: 1,
    progress: 1,
    total: 1,
    pedagogyNote: 'Nezaket ve sosyal uyum bilinci oluşturur.',
    valueConnection: 'Saygı',
    parentTip: 'Toplum içindeki küçük nezaket anlarını birlikte kutlayın.',
    colorScheme: 'from-terracotta/10 to-terracotta/20 text-terracotta'
  },
  {
    id: '7',
    name: 'Paylaşım Yıldızı',
    description: 'En sevdiğin şeyleri bölüşerek mutluluğu artırdın.',
    category: 'Value',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Empati ve cömertlik duygularını pekiştirir.',
    valueConnection: 'Cömertlik',
    parentTip: 'Paylaşmanın bir kural değil, bir sevinç olduğunu hissettirin.',
    colorScheme: 'from-secondary/10 to-secondary/20 text-secondary'
  },
  {
    id: '8',
    name: 'Sabır Çiçeği',
    description: 'Beklemeyi bildin ve sakin kaldın.',
    category: 'Value',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Dürtü kontrolü ve öz düzenleme becerisini destekler.',
    valueConnection: 'Sabır',
    parentTip: 'Bekleme anlarında sakinleştirici nefes egzersizleri yapın.',
    colorScheme: 'from-accent/10 to-accent/20 text-accent'
  },
  {
    id: '9',
    name: 'Şükür Işığı',
    description: 'Sahip olduğun güzellikler için teşekkür ettin.',
    category: 'Value',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Pozitif düşünme ve minnettar olma alışkanlığı kazandırır.',
    valueConnection: 'Şükür',
    parentTip: 'Her akşam günün en güzel anını paylaşma rutini oluşturun.',
    colorScheme: 'from-sand to-accent/10 text-accent'
  },
  {
    id: '10',
    name: 'Doğru Yol',
    description: 'Hata yaptığında bile dürüst olmayı seçtin.',
    category: 'Value',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Ahlaki dürüstlük ve vicdan gelişimini destekler.',
    valueConnection: 'Dürüstlük',
    parentTip: 'Hata yaptığında dürüst olan çocuğu cezalandırmak yerine doğruluğunu övün.',
    colorScheme: 'from-primary/10 to-primary/20 text-primary'
  },

  // ÖZEL PAKET ROZETLERİ
  {
    id: '11',
    name: 'Ramazan Yıldızı',
    description: 'Ramazan ayı boyunca hazırlıklara yardım ettin.',
    category: 'Thematic',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Kültürel aidiyet ve birliktelik ruhunu güçlendirir.',
    valueConnection: 'İbadet ve Sevgi',
    parentTip: 'İftar sofrası hazırlamayı bir oyun haline getirin.',
    colorScheme: 'from-accent/20 to-accent/40 text-accent'
  },
  {
    id: '12',
    name: 'Bayram Neşesi',
    description: 'Sevdiklerini mutlu ederek bayramı kutladın.',
    category: 'Thematic',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Sosyal iletişim ve akraba bağları bilincini artırır.',
    valueConnection: 'Birlik',
    parentTip: 'Büyükleri ararken çocuğunuzun kendi cümlelerini kurmasına rehberlik edin.',
    colorScheme: 'from-terracotta/20 to-terracotta/40 text-terracotta'
  },
  {
    id: '13',
    name: 'Denge Kahramanı',
    description: 'Ekran süresini vaktinde bitirip gerçek oyuna döndün.',
    category: 'Thematic',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Dijital farkındalık ve zaman yönetimi becerisi sağlar.',
    valueConnection: 'Denge',
    parentTip: 'Tableti kapatırken geçişi kolaylaştırmak için bir sonraki aktiviteyi heyecanla sunun.',
    colorScheme: 'from-primary/10 to-secondary/20 text-text'
  },
  {
    id: '14',
    name: 'Doğa Kaşifi',
    description: 'Çevrendeki bitkileri ve hayvanları korudun.',
    category: 'Thematic',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Ekolojik bilinç ve sorumluluk duygusunu besler.',
    valueConnection: 'Emanet',
    parentTip: 'Evde bir bitki yetiştirip bakım sorumluluğunu paylaşın.',
    colorScheme: 'from-secondary/20 to-secondary/40 text-olive'
  },
  {
    id: '15',
    name: 'Aile Elçisi',
    description: 'Aile etkinliklerine neşeyle katıldın.',
    category: 'Thematic',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Güvenli bağlanma ve aile içi işbirliğini destekler.',
    valueConnection: 'Muhabbet',
    parentTip: 'Haftada bir akşamı sadece oyun oynamaya ayırın.',
    colorScheme: 'from-sand to-terracotta/20 text-text'
  },

  // KARAKTER GELİŞİM ROZETLERİ
  {
    id: '16',
    name: 'Erdemli Yolcu',
    description: '4 hafta boyunca erdem yolunda ilerledin.',
    category: 'Character',
    isUnlocked: false,
    level: 1,
    progress: 2,
    total: 4,
    pedagogyNote: 'Uzun vadeli disiplin ve istikrar bilinci oluşturur.',
    valueConnection: 'İstikrar',
    parentTip: 'Süreçteki küçük adımların toplam başarısını vurgulayın.',
    colorScheme: 'from-accent/30 to-accent/50 text-accent'
  },
  {
    id: '17',
    name: 'Azim Işığı',
    description: 'Zorlandığın bir görevi pes etmeden bitirdin.',
    category: 'Character',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Yılmamazlık (resilience) ve deneme arzusunu pekiştirir.',
    valueConnection: 'Azim',
    parentTip: 'Zorlandığında "Henüz yapamadın ama öğreneceksin" diyerek teşvik edin.',
    colorScheme: 'from-primary/30 to-primary/50 text-primary'
  },
  {
    id: '18',
    name: 'Kalp Bahçesi',
    description: 'Her gün bir iyilik yaparak bahçeni yeşerttin.',
    category: 'Character',
    isUnlocked: false,
    level: 1,
    progress: 3,
    total: 7,
    pedagogyNote: 'Günlük iyilik yapma alışkanlığını içselleştirir.',
    valueConnection: 'İyilik',
    parentTip: 'Küçük iyiliklerin büyük etkilerini hikayeleştirerek anlatın.',
    colorScheme: 'from-secondary/30 to-secondary/50 text-olive'
  },
  {
    id: '19',
    name: 'Odak Ustası',
    description: 'Etkinlikleri sonuna kadar dikkatle tamamladın.',
    category: 'Character',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 5,
    pedagogyNote: 'Derin odaklanma ve iş bitiricilik yetisini ödüllendirir.',
    valueConnection: 'Dikkat',
    parentTip: 'Etkinlik sırasında çevredeki dikkat dağıtıcıları minimize edin.',
    colorScheme: 'from-text/10 to-text/20 text-text'
  },
  {
    id: '20',
    name: 'Neşe Kaynağı',
    description: 'Öğrenirken çevrendekilere de neşe saçtın.',
    category: 'Character',
    isUnlocked: false,
    level: 1,
    progress: 0,
    total: 1,
    pedagogyNote: 'Pozitif tutum ve duygusal zeka gelişimini destekler.',
    valueConnection: 'Neşe',
    parentTip: 'Gülümsemenin ve olumlu dilin gücünü modelleyerek gösterin.',
    colorScheme: 'from-accent/10 to-terracotta/10 text-terracotta'
  }
];

export const CHILD_NAV = [
  { id: 'home', label: 'Ana Sayfa', icon: Home },
  { id: 'letters', label: 'Harfler', icon: BookOpen },
  { id: 'values', label: 'Değerler', icon: Heart },
  { id: 'stories', label: 'Hikayeler', icon: Music },
  { id: 'badges', label: 'Rozetler', icon: Award },
];

export const PARENT_NAV = [
  { id: 'dashboard', label: 'Panel', icon: LayoutDashboard },
  { id: 'children', label: 'Çocuklar', icon: Users },
  { id: 'content', label: 'İçerik', icon: FileText },
  { id: 'reports', label: 'Raporlar', icon: Award },
  { id: 'subscription', label: 'Abonelik', icon: CreditCard },
  { id: 'settings', label: 'Ayarlar', icon: Settings },
];

export const CURRICULUM_PLAN: CurriculumMonth[] = [
  { month: 1, letters: ['Elif', 'Be', 'Te', 'Se'] },
  { month: 2, letters: ['Cim', 'Ha', 'Hı', 'Dal'] }
];

export const WEEKLY_FLOW = [
  { day: 'Pazartesi', activity: 'Harf Tanıma' },
  { day: 'Salı', activity: 'Ses Çalışması' },
  { day: 'Çarşamba', activity: 'Yazma Pratiği' },
  { day: 'Perşembe', activity: 'Hikaye Vakti' },
  { day: 'Cuma', activity: 'Değer Eğitimi' }
];
