
import React from 'react';
import { Card, ProgressBar, Button, ListItem, Badge } from '../components/UI';
import { ParentScreen } from '../types';
import { CURRICULUM_PLAN, WEEKLY_FLOW } from '../constants';
import { 
  Users, 
  FileText, 
  Award, 
  TrendingUp, 
  Settings, 
  ChevronRight, 
  Download, 
  Plus,
  Calendar,
  Zap,
  Activity,
  CheckCircle2,
  Clock
} from 'lucide-react';

interface ParentDashboardProps {
  activeScreen: ParentScreen;
  onNavigate: (screen: ParentScreen) => void;
}

const ParentDashboard: React.FC<ParentDashboardProps> = ({ activeScreen, onNavigate }) => {
  if (activeScreen === 'reports') {
    return (
      <div className="space-y-8 animate-in fade-in duration-500">
        <div className="flex items-center justify-between">
           <div className="space-y-1">
             <h2 className="text-3xl font-bold text-text">Gelişim Raporu</h2>
             <p className="text-muted font-medium">Yusuf için son 30 günlük eğitim özeti.</p>
           </div>
           <Button variant="secondary" className="gap-2 !rounded-2xl">
             <Download size={18} /> PDF İndir
           </Button>
        </div>

        {/* Level Indicator */}
        <Card variant="sand" className="p-8 border-accent/20 bg-gradient-to-r from-sand to-white flex items-center justify-between">
          <div className="flex items-center gap-6">
            <div className="w-20 h-20 bg-accent text-white rounded-[28px] flex items-center justify-center shadow-lg relative">
              <Zap size={40} fill="currentColor" />
              <div className="absolute -bottom-2 -right-2 bg-secondary text-white p-1.5 rounded-full border-2 border-white">
                 <CheckCircle2 size={14} strokeWidth={3} />
              </div>
            </div>
            <div>
              <p className="text-xs font-bold text-muted uppercase tracking-widest mb-1">Mevcut Seviye</p>
              <h3 className="text-3xl font-bold text-text">Başlangıç Seviyesi</h3>
              <p className="text-sm text-muted font-medium mt-1">Sonraki Seviye: <b>Gelişen</b> (3 harf kaldı)</p>
            </div>
          </div>
          <div className="hidden md:block w-48">
            <ProgressBar progress={65} color="bg-accent" label="Seviye İlerlemesi" />
          </div>
        </Card>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-8">
          {/* Detailed Stats */}
          <div className="space-y-6">
            <h3 className="text-lg font-bold flex items-center gap-2">
              <Activity size={20} className="text-primary" /> Analitik Detaylar
            </h3>
            <div className="space-y-4">
              <Card className="p-5 flex flex-col gap-4 border-clay/50">
                <div className="flex justify-between items-center">
                  <span className="font-bold text-text">Ses Gelişimi</span>
                  <Badge type="completed" />
                </div>
                <p className="text-xs text-muted leading-relaxed">Harflerin fonetik telaffuzunda %78 başarı sağlandı. Boğaz seslerinde (Ha, Hı) daha fazla tekrara ihtiyaç var.</p>
                <ProgressBar progress={78} color="bg-secondary" />
              </Card>

              <Card className="p-5 flex flex-col gap-4 border-clay/50">
                <div className="flex justify-between items-center">
                  <span className="font-bold text-text">Motor Beceriler</span>
                  <Badge type="new" />
                </div>
                <p className="text-xs text-muted leading-relaxed">Yazma yolu takibi ve dikey çizgilerde (Elif) çok iyi. Kavisli dönüşlerde (Be, Te) koordinasyon artıyor.</p>
                <ProgressBar progress={55} color="bg-primary" />
              </Card>

              <Card className="p-5 flex flex-col gap-4 border-clay/50">
                <div className="flex justify-between items-center">
                  <span className="font-bold text-text">Odak Süresi</span>
                  <Badge type="completed" />
                </div>
                <p className="text-xs text-muted leading-relaxed">Ortalama oturum süresi 14 dakika. Sabah saatlerinde odaklanma %25 daha yüksek.</p>
                <ProgressBar progress={90} color="bg-terracotta" />
              </Card>
            </div>
          </div>

          {/* Montessori Suggestions */}
          <div className="space-y-6">
             <h3 className="text-lg font-bold flex items-center gap-2">
              <Award size={20} className="text-accent" /> Montessori Önerileri
            </h3>
            <div className="bg-white rounded-[32px] border border-clay overflow-hidden divide-y divide-clay/30">
               {[
                 { title: "Duyusal Çalışma", desc: "Tepsiye dökülen irmik üzerinde 'Be' harfini çizdirin.", icon: Zap },
                 { title: "İşitsel Hafıza", desc: "Gün içinde 'Te' ile başlayan 3 kelime bulma oyunu oynayın.", icon: Activity },
                 { title: "Değer Eğitimi", desc: "Akşam yemeğinde 'paylaşma' üzerine kısa bir hikaye anlatın.", icon: Heart }
               ].map((item, idx) => (
                 <div key={idx} className="p-6 flex gap-4 hover:bg-sand/20 transition-colors">
                    <div className="w-10 h-10 bg-sand rounded-xl flex items-center justify-center text-accent flex-shrink-0">
                      <item.icon size={18} />
                    </div>
                    <div>
                      <h4 className="font-bold text-sm text-text">{item.title}</h4>
                      <p className="text-xs text-muted mt-1 leading-relaxed">{item.desc}</p>
                    </div>
                 </div>
               ))}
            </div>
            
            <Card className="p-6 bg-primary/5 border-primary/20">
               <h4 className="font-bold text-sm mb-2">Pedagog Notu:</h4>
               <p className="text-xs italic text-muted">"Yusuf dikey formları çok hızlı kavrıyor. Nokta takibinde oyun sayısını artırarak detay algısını güçlendirebiliriz."</p>
            </Card>
          </div>
        </div>
      </div>
    );
  }

  if (activeScreen !== 'dashboard') {
    return (
      <div className="flex flex-col items-center justify-center min-h-[400px] text-center space-y-4">
        <div className="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center text-muted">
          <Settings size={32} />
        </div>
        <div className="space-y-2">
          <h2 className="text-xl font-bold">Bu Bölüm Yakında!</h2>
          <p className="text-muted max-w-xs">{activeScreen.charAt(0).toUpperCase() + activeScreen.slice(1)} ekranı için tasarım çalışmaları devam ediyor.</p>
        </div>
        <Button variant="tertiary" onClick={() => onNavigate('dashboard')}>Geri Dön</Button>
      </div>
    );
  }

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      {/* Overview Stats */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <Card className="p-4 bg-white border-primary/10">
          <p className="text-xs font-bold text-muted uppercase tracking-wider mb-1">Toplam Süre</p>
          <div className="flex items-end justify-between">
            <h3 className="text-2xl font-bold">128 dk</h3>
            <span className="text-xs text-success font-bold flex items-center gap-1">
              <TrendingUp size={12} /> +12%
            </span>
          </div>
          <div className="mt-4"><ProgressBar progress={65} color="bg-primary" /></div>
        </Card>

        <Card className="p-4 bg-white border-secondary/10">
          <p className="text-xs font-bold text-muted uppercase tracking-wider mb-1">Öğrenilen Harf</p>
          <div className="flex items-end justify-between">
            <h3 className="text-2xl font-bold">8 / 29</h3>
            <span className="text-xs text-muted font-bold tracking-tight">Bu Hafta: 2</span>
          </div>
          <div className="mt-4"><ProgressBar progress={28} color="bg-secondary" /></div>
        </Card>

        <Card className="p-4 bg-white border-accent/10">
          <p className="text-xs font-bold text-muted uppercase tracking-wider mb-1">Kazanılan Rozet</p>
          <div className="flex items-end justify-between">
            <h3 className="text-2xl font-bold">12</h3>
            <span className="text-xs text-accent font-bold">Yeni rozet var!</span>
          </div>
          <div className="mt-4"><ProgressBar progress={40} color="bg-accent" /></div>
        </Card>

        <Card className="p-4 bg-white border-gray-100">
          <p className="text-xs font-bold text-muted uppercase tracking-wider mb-1">Günlük Ortalama</p>
          <div className="flex items-end justify-between">
            <h3 className="text-2xl font-bold">18 dk</h3>
            <span className="text-xs text-muted">Hedef: 10 dk</span>
          </div>
          <div className="mt-4"><ProgressBar progress={100} color="bg-success" /></div>
        </Card>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Weekly Progress Chart Skeleton */}
        <div className="lg:col-span-2 space-y-4">
          <div className="flex items-center justify-between">
            <h3 className="text-lg font-bold">Müfredat Planı (Ay 1)</h3>
            <div className="flex items-center gap-2 p-1 bg-gray-100 rounded-lg text-xs font-bold">
              <button className="px-3 py-1 bg-white rounded-md shadow-sm">1. Ay</button>
              <button className="px-3 py-1 text-muted">2. Ay</button>
            </div>
          </div>
          <Card className="p-6">
             <div className="space-y-4">
               {CURRICULUM_PLAN[0].letters.map((l, i) => (
                 <div key={i} className="flex items-center justify-between group">
                    <div className="flex items-center gap-3">
                       <div className={`w-8 h-8 rounded-lg flex items-center justify-center font-bold ${i < 2 ? 'bg-secondary text-white' : 'bg-sand text-muted border border-clay/30'}`}>
                         {i + 1}
                       </div>
                       <span className={`font-semibold ${i < 2 ? 'text-text' : 'text-muted'}`}>{l} Harfi Çalışması</span>
                    </div>
                    <div className="flex items-center gap-3">
                       {i < 2 ? <Badge type="completed" /> : <Badge type="locked" />}
                       <ChevronRight size={16} className="text-clay opacity-0 group-hover:opacity-100 transition-all" />
                    </div>
                 </div>
               ))}
             </div>
          </Card>
        </div>

        {/* Action List */}
        <div className="space-y-4">
          <h3 className="text-lg font-bold">Hızlı İşlemler</h3>
          <div className="space-y-2">
            <Card onClick={() => onNavigate('children')} className="p-0 overflow-hidden">
              <ListItem icon={Users} title="Çocuk Profilleri" description="2 Profil yönetiliyor" />
            </Card>
            <Card onClick={() => onNavigate('content')} className="p-0 overflow-hidden">
              <ListItem icon={FileText} title="İçerik Yönetimi" description="Kısıtlamaları düzenle" />
            </Card>
            <Card onClick={() => onNavigate('reports')} className="p-0 overflow-hidden">
              <ListItem icon={Calendar} title="Detaylı Raporlar" description="Pedagojik gelişimi incele" rightElement={<Activity size={18} className="text-accent" />} />
            </Card>
          </div>
          <Button fullWidth variant="primary" className="gap-2 !rounded-[20px]">
            <Plus size={18} /> Yeni Çocuk Ekle
          </Button>
        </div>
      </div>

      {/* Subscription Banner */}
      <Card variant="sand" className="flex flex-col md:flex-row items-center justify-between gap-6 p-8 border-none bg-gradient-to-r from-primary/10 to-primary/5">
        <div className="space-y-2">
          <Badge type="premium" />
          <h3 className="text-2xl font-bold">Aile Paketi ile Sınırları Kaldırın</h3>
          <p className="text-muted text-sm max-w-lg">Tüm hikayeler, kilitli harf modları ve gelişmiş raporlara 5 farklı cihazdan erişim sağlayın.</p>
        </div>
        <Button size="lg" className="whitespace-nowrap">Planları İncele</Button>
      </Card>
    </div>
  );
};

const Heart = ({ size, fill, className }: { size: number; fill: string; className?: string }) => (
  <svg className={className} width={size} height={size} viewBox="0 0 24 24" fill={fill} stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    <path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/>
  </svg>
);

export default ParentDashboard;
