
import React, { useState } from 'react';
import { BADGES } from '../constants';
import { Card, ProgressBar, Badge as UIBadge, Modal, Button } from '../components/UI';
import { Star, Award, Shield, Zap, Info, ChevronRight, CheckCircle2, Lock } from 'lucide-react';
import { Badge } from '../types';

const categories = [
  { id: 'All', label: 'Tümü', icon: Award },
  { id: 'Letter', label: 'Harfler', icon: Shield },
  { id: 'Value', label: 'Değerler', icon: Star },
  { id: 'Thematic', label: 'Paketler', icon: Zap },
  { id: 'Character', label: 'Gelişim', icon: Award },
];

const BadgesModule: React.FC = () => {
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [selectedBadge, setSelectedBadge] = useState<Badge | null>(null);

  const filteredBadges = selectedCategory === 'All' 
    ? BADGES 
    : BADGES.filter(b => b.category === selectedCategory);

  return (
    <div className="space-y-8 pb-12">
      {/* Header Section */}
      <div className="text-center space-y-3 px-4">
        <div className="w-20 h-20 bg-accent/20 text-accent rounded-[28px] mx-auto flex items-center justify-center mb-4 shadow-inner border border-accent/10">
          <Award size={40} strokeWidth={2} />
        </div>
        <h2 className="text-3xl font-bold text-text tracking-tight">Başarı Vitrinim</h2>
        <p className="text-muted font-medium italic">Öğrendikçe ve iyilik yaptıkça rozetlerin parlayacak.</p>
      </div>

      {/* Category Tabs */}
      <div className="flex items-center gap-2 overflow-x-auto no-scrollbar pb-2 px-2">
        {categories.map(cat => (
          <button
            key={cat.id}
            onClick={() => setSelectedCategory(cat.id)}
            className={`flex items-center gap-2 px-5 py-2.5 rounded-2xl text-xs font-bold whitespace-nowrap transition-all border-2 ${
              selectedCategory === cat.id 
                ? 'bg-accent border-accent text-white shadow-lg shadow-accent/20' 
                : 'bg-white border-clay/30 text-muted hover:border-clay'
            }`}
          >
            <cat.icon size={14} />
            {cat.label}
          </button>
        ))}
      </div>

      {/* Badges Grid */}
      <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-3 gap-5">
        {filteredBadges.map(badge => (
          <Card 
            key={badge.id} 
            onClick={() => setSelectedBadge(badge)}
            className={`p-5 flex flex-col items-center gap-4 text-center border-2 transition-all group active:scale-95 ${
              badge.isUnlocked 
                ? 'border-accent/10 bg-white hover:border-accent/30' 
                : 'border-clay/20 bg-sand/30 grayscale-[0.5]'
            }`}
          >
            {/* Badge Icon Wrapper */}
            <div className={`w-24 h-24 rounded-full flex items-center justify-center relative bg-gradient-to-br ${badge.isUnlocked ? badge.colorScheme : 'from-gray-100 to-gray-200 text-gray-400'}`}>
               <div className="absolute inset-2 rounded-full border border-current opacity-20 border-dashed animate-[spin_10s_linear_infinite]"></div>
              
              {badge.category === 'Letter' && <Shield size={44} strokeWidth={1.5} />}
              {badge.category === 'Value' && <Star size={44} strokeWidth={1.5} fill={badge.isUnlocked ? "currentColor" : "none"} />}
              {badge.category === 'Thematic' && <Zap size={44} strokeWidth={1.5} fill={badge.isUnlocked ? "currentColor" : "none"} />}
              {badge.category === 'Character' && <Award size={44} strokeWidth={1.5} />}
              
              {/* Level Indicator Stars */}
              <div className="absolute -bottom-1 flex gap-0.5">
                 {[1, 2, 3].map(lvl => (
                   <Star 
                     key={lvl} 
                     size={10} 
                     fill={badge.level >= lvl ? (lvl === 1 ? '#CD7F32' : lvl === 2 ? '#C0C0C0' : '#FFD700') : 'none'} 
                     className={badge.level >= lvl ? 'text-white' : 'text-gray-300'}
                   />
                 ))}
              </div>

              {badge.isUnlocked && (
                <div className="absolute top-0 right-0 bg-secondary text-white p-1 rounded-full border-2 border-white shadow-sm">
                  <CheckCircle2 size={14} strokeWidth={3} />
                </div>
              )}
            </div>
            
            <div className="space-y-1">
              <h4 className="font-bold text-sm leading-tight text-text truncate w-full">{badge.name}</h4>
              <p className="text-[10px] text-muted font-medium line-clamp-1">{badge.description}</p>
            </div>

            {/* Locked State Progress */}
            {!badge.isUnlocked && (
              <div className="w-full space-y-1.5 pt-1">
                <div className="flex justify-between text-[8px] font-bold text-muted uppercase tracking-wider">
                  <span>Adım</span>
                  <span>{badge.progress}/{badge.total}</span>
                </div>
                <ProgressBar progress={(badge.progress / badge.total) * 100} color="bg-clay" />
              </div>
            )}

            {badge.isUnlocked && (
               <div className="mt-1 opacity-0 group-hover:opacity-100 transition-opacity">
                  <span className="text-[9px] font-bold text-accent uppercase tracking-widest flex items-center gap-1">
                    İncele <ChevronRight size={10} />
                  </span>
               </div>
            )}
          </Card>
        ))}
      </div>

      {/* Badge Detail Modal */}
      <Modal 
        isOpen={!!selectedBadge} 
        onClose={() => setSelectedBadge(null)} 
        title={selectedBadge?.name || 'Rozet Detayı'}
      >
        {selectedBadge && (
          <div className="space-y-6 text-center">
            {/* Large Badge View */}
            <div className={`w-32 h-32 rounded-full mx-auto flex items-center justify-center bg-gradient-to-br ${selectedBadge.isUnlocked ? selectedBadge.colorScheme : 'from-gray-100 to-gray-200 text-gray-400 opacity-50'}`}>
              {selectedBadge.category === 'Letter' && <Shield size={64} />}
              {selectedBadge.category === 'Value' && <Star size={64} fill={selectedBadge.isUnlocked ? "currentColor" : "none"} />}
              {selectedBadge.category === 'Thematic' && <Zap size={64} fill={selectedBadge.isUnlocked ? "currentColor" : "none"} />}
              {selectedBadge.category === 'Character' && <Award size={64} />}
            </div>

            <div className="space-y-2">
               <h3 className="text-2xl font-bold text-text">{selectedBadge.name}</h3>
               <div className="flex items-center justify-center gap-2">
                  <UIBadge type={selectedBadge.isUnlocked ? 'completed' : 'locked'} />
                  <span className="text-[10px] font-bold text-accent uppercase tracking-widest">{selectedBadge.valueConnection} Yolculuğu</span>
               </div>
            </div>

            <p className="text-muted font-medium text-sm leading-relaxed">
              {selectedBadge.description}
            </p>

            {/* Pedagogical info section */}
            <div className="grid gap-4 pt-4">
               <div className="bg-sand/40 p-5 rounded-3xl border border-clay/30 text-left space-y-3 relative overflow-hidden">
                  <div className="absolute top-0 right-0 p-3 opacity-10">
                    <Info size={48} />
                  </div>
                  <div className="space-y-1">
                    <p className="text-[10px] font-bold text-accent uppercase tracking-widest flex items-center gap-1.5">
                      <Heart size={10} fill="currentColor" /> Pedagojik Not
                    </p>
                    <p className="text-xs text-text font-medium italic">{selectedBadge.pedagogyNote}</p>
                  </div>
                  <div className="space-y-1 pt-2">
                    <p className="text-[10px] font-bold text-secondary uppercase tracking-widest flex items-center gap-1.5">
                      <Star size={10} fill="currentColor" /> Veli Tavsiyesi
                    </p>
                    <p className="text-xs text-muted leading-relaxed font-medium">{selectedBadge.parentTip}</p>
                  </div>
               </div>
            </div>

            {selectedBadge.isUnlocked ? (
              <Button variant="primary" fullWidth onClick={() => setSelectedBadge(null)}>Harika!</Button>
            ) : (
              <div className="space-y-4">
                 <div className="bg-clay/10 p-4 rounded-2xl border border-dashed border-clay flex items-center gap-3">
                    <Lock size={16} className="text-muted" />
                    <p className="text-[10px] text-muted font-bold uppercase tracking-widest text-left">Nasıl Kazanılır: {selectedBadge.total} kez {selectedBadge.category === 'Letter' ? 'harf çalışması' : 'erdemi'} başarıyla tamamla.</p>
                 </div>
                 <Button variant="secondary" fullWidth onClick={() => setSelectedBadge(null)}>Kapat</Button>
              </div>
            )}
          </div>
        )}
      </Modal>
    </div>
  );
};

const Heart = ({ size, fill, className }: { size: number; fill: string; className?: string }) => (
  <svg className={className} width={size} height={size} viewBox="0 0 24 24" fill={fill} stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    <path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/>
  </svg>
);

export default BadgesModule;
