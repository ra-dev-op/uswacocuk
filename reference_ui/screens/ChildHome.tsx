
import React from 'react';
import { Card, ProgressBar, Button, Badge } from '../components/UI';
import { Play, BookOpen, Music, Heart, Sparkles, ChevronRight, Sun, Lock as LockIcon, Star } from 'lucide-react';
import { ChildScreen, ChildProfile } from '../types';

interface ChildHomeProps {
  profile: ChildProfile;
  onNavigate: (screen: ChildScreen) => void;
  onParentAccess: () => void;
}

const ChildHome: React.FC<ChildHomeProps> = ({ profile, onNavigate, onParentAccess }) => {
  return (
    <div className="space-y-10">
      <Card variant="arch" className="p-8 relative overflow-hidden !border-none bg-gradient-to-br from-[#FFFBF0] to-[#F5F2ED] shadow-montessori">
        <div className="absolute -top-8 -right-8 p-10 text-accent opacity-10 rotate-12">
          <Sun size={140} fill="currentColor" />
        </div>
        <div className="relative z-10 flex flex-col md:flex-row md:items-center justify-between gap-8">
          <div className="space-y-3">
            <div className="flex items-center gap-2">
               <span className="bg-terracotta text-white text-[10px] font-bold px-2 py-0.5 rounded-full uppercase tracking-widest">{profile.level} Seviyesi</span>
               <div className="bg-accent/15 px-3 py-1 rounded-full flex items-center gap-1.5 text-accent border border-accent/20">
                  <Star size={12} fill="currentColor" />
                  <span className="text-xs font-bold">{profile.totalPoints} Işık Puan</span>
               </div>
            </div>
            <h2 className="text-4xl font-bold text-text tracking-tight flex items-center gap-3">
              Merhaba, {profile.name}! <Sparkles className="text-accent" size={24} />
            </h2>
            <p className="text-muted font-medium text-lg italic">Erdem yolculuğuna devam edelim mi?</p>
          </div>
          <div className="w-full md:w-80 bg-white/60 backdrop-blur-sm p-5 rounded-3xl border border-clay/40 shadow-sm">
            <ProgressBar 
              progress={(profile.progressMinutes / profile.dailyGoalMinutes) * 100} 
              label={`Günün Keşfi: ${profile.progressMinutes}/${profile.dailyGoalMinutes} dk`}
              color="bg-secondary"
            />
          </div>
        </div>
      </Card>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <Card onClick={() => onNavigate('letters')} className="p-6 flex flex-col gap-6 group hover:translate-y-[-4px] transition-all duration-300">
          <div className="w-14 h-14 bg-primary text-white rounded-[22px] flex items-center justify-center shadow-lg shadow-primary/20">
            <BookOpen size={28} />
          </div>
          <div>
            <h3 className="text-xl font-bold text-text">Harf Bahçesi</h3>
            <p className="text-sm text-muted font-medium mt-1">"Elif" ile devam et</p>
          </div>
          <ProgressBar progress={45} color="bg-primary" />
        </Card>

        <Card onClick={() => onNavigate('values')} className="p-6 flex flex-col gap-6 group hover:translate-y-[-4px] transition-all duration-300">
          <div className="w-14 h-14 bg-secondary text-white rounded-[22px] flex items-center justify-center shadow-lg shadow-secondary/20">
            <Heart size={28} />
          </div>
          <div>
            <h3 className="text-xl font-bold text-text">Erdemli Yol</h3>
            <p className="text-sm text-muted font-medium mt-1">Yardımlaşma vakti</p>
          </div>
          <ProgressBar progress={70} color="bg-secondary" />
        </Card>

        <Card onClick={() => onNavigate('stories')} className="p-6 flex flex-col gap-6 group hover:translate-y-[-4px] transition-all duration-300">
          <div className="w-14 h-14 bg-terracotta text-white rounded-[22px] flex items-center justify-center shadow-lg shadow-terracotta/20">
            <Music size={28} />
          </div>
          <div>
            <h3 className="text-xl font-bold text-text">Masal Alemi</h3>
            <p className="text-sm text-muted font-medium mt-1">Yeni hikayeleri dinle</p>
          </div>
          <div className="flex gap-2">
            <Badge type="new" />
          </div>
        </Card>
      </div>

      <section className="space-y-6">
        <div className="flex items-center gap-3 px-2">
          <div className="w-1 h-6 bg-accent rounded-full"></div>
          <h3 className="text-2xl font-bold text-text tracking-tight">Günün Keşif Görevi</h3>
        </div>
        <Card className="flex items-center gap-6 p-6 border-accent/10 bg-white group hover:border-accent/30 transition-colors">
          <div className="w-20 h-20 bg-sand text-accent rounded-[28px] flex items-center justify-center border border-accent/20 shadow-inner group-hover:scale-105 transition-transform">
            <Play size={36} fill="currentColor" />
          </div>
          <div className="flex-1">
            <div className="flex items-center gap-3">
              <h4 className="text-xl font-bold text-text">Yazma Yolculuğu</h4>
              <div className="flex items-center gap-1.5 bg-secondary/10 text-secondary px-2.5 py-1 rounded-full text-[10px] font-bold">
                 <Star size={10} fill="currentColor" /> +10 Puan
              </div>
            </div>
            <p className="text-base text-muted font-medium mt-1">"Elif" harfini zarifçe çiz ve Işık Puanı kazan!</p>
          </div>
          <Button size="md" variant="terracotta" onClick={() => onNavigate('letters')}>Hadi Başla</Button>
        </Card>
      </section>

      <button 
        onClick={onParentAccess} 
        className="w-full p-8 rounded-[32px] border border-clay bg-sand/30 flex items-center justify-between group transition-all hover:bg-clay/20"
      >
        <div className="flex items-center gap-6">
          <div className="w-14 h-14 bg-white rounded-2xl flex items-center justify-center border border-clay shadow-sm">
            <LockIcon size={22} className="text-accent" />
          </div>
          <div className="text-left">
            <h4 className="text-lg font-bold text-text">Büyükler İçin Panel</h4>
            <p className="text-sm text-muted font-medium">Ayarlar, raporlar ve premium avantajlar.</p>
          </div>
        </div>
        <ChevronRight className="text-clay group-hover:translate-x-1 transition-transform" size={28} />
      </button>
    </div>
  );
};

export default ChildHome;
