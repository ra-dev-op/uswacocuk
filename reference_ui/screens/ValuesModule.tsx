
import React, { useState, useEffect } from 'react';
import { VALUES, POINT_REWARDS } from '../constants';
import { Card, ProgressBar, Badge, Button, Modal } from '../components/UI';
import { Heart, Play, Book, ChevronRight, X, ArrowRight, Check, Sparkles, Star, MessageSquare, Lock } from 'lucide-react';
import { ValueItem } from '../types';

const ValuesModule: React.FC = () => {
  const [selectedValue, setSelectedValue] = useState<ValueItem | null>(null);
  const [isFlowActive, setIsFlowActive] = useState(false);
  const [showPremiumModal, setShowPremiumModal] = useState(false);
  const [activeStep, setActiveStep] = useState(1);
  const [currentScene, setCurrentScene] = useState(0);
  const [stepCompleted, setStepCompleted] = useState<{ [key: number]: boolean }>({
    1: false, 2: false, 3: false, 4: false, 5: false
  });

  useEffect(() => {
    if (isFlowActive) {
      setActiveStep(1);
      setCurrentScene(0);
      setStepCompleted({ 1: false, 2: false, 3: false, 4: false, 5: false });
    }
  }, [isFlowActive]);

  const handleNextStep = () => {
    if (activeStep < 5) {
      setActiveStep(prev => prev + 1);
    } else {
      setIsFlowActive(false);
      setSelectedValue(null);
      // Puan kazanım animasyonu tetiklenebilir
    }
  };

  const markStepComplete = (step: number) => {
    setStepCompleted(prev => ({ ...prev, [step]: true }));
  };

  const handleValueClick = (val: ValueItem) => {
    if (val.isPremium) {
      setShowPremiumModal(true);
    } else {
      setSelectedValue(val);
      setIsFlowActive(true);
    }
  };

  if (selectedValue && isFlowActive) {
    const progress = (activeStep / 5) * 100;

    return (
      <div className="fixed inset-0 z-[110] bg-background flex flex-col p-8 animate-in fade-in duration-500 overflow-hidden">
        <div className="flex items-center justify-between mb-10">
          <button onClick={() => setIsFlowActive(false)} className="w-12 h-12 rounded-2xl bg-white border border-clay flex items-center justify-center text-muted shadow-sm active:scale-90">
            <X size={24} />
          </button>
          <div className="flex-1 px-12">
            <ProgressBar progress={progress} color="bg-terracotta" label={`${activeStep}. Adım: ${getStepTitle(activeStep)}`} />
          </div>
          <div className="bg-terracotta/10 px-4 py-2 rounded-xl text-terracotta font-bold border border-terracotta/20 flex items-center gap-2">
            <Star size={16} fill="currentColor" /> +{POINT_REWARDS.STORY_COMPLETE}
          </div>
        </div>

        <div className="flex-1 flex flex-col items-center justify-center gap-8 max-w-2xl mx-auto w-full overflow-y-auto no-scrollbar pb-10">
          {activeStep === 1 && (
            <div className="text-center space-y-8 animate-in zoom-in duration-500">
               <div className="w-40 h-40 bg-terracotta/10 text-terracotta rounded-[48px] flex items-center justify-center mx-auto border-4 border-white shadow-montessori relative">
                  <Heart size={80} fill="currentColor" strokeWidth={1} />
                  <Sparkles className="absolute -top-4 -right-4 text-accent" size={32} fill="currentColor" />
               </div>
               <div className="space-y-4">
                  <h2 className="text-4xl font-bold text-text">{selectedValue.name}</h2>
                  <div className="bg-sand/40 p-8 rounded-[40px] border border-clay/30">
                     <p className="text-xl text-muted font-medium italic">"{selectedValue.definition}"</p>
                  </div>
               </div>
               <Button variant="terracotta" size="lg" className="gap-2" onClick={() => markStepComplete(1)}>
                  Hazırım! <Check size={20} />
               </Button>
            </div>
          )}

          {activeStep === 2 && (
            <div className="w-full space-y-8 animate-in slide-in-from-right-8 duration-500">
               <div className="aspect-video bg-white rounded-[48px] border-4 border-clay shadow-montessori relative overflow-hidden flex items-center justify-center p-10 text-center">
                  <div className="absolute top-0 w-full h-12 bg-accent/5 arch-top"></div>
                  <p className="text-2xl font-bold text-text leading-relaxed">
                    {selectedValue.story?.[currentScene]?.text || "Harika bir hikaye seni bekliyor..."}
                  </p>
               </div>
               <div className="flex justify-between items-center px-4">
                  <Button variant="secondary" onClick={() => markStepComplete(2)}>Devam Et</Button>
               </div>
            </div>
          )}

          {activeStep === 3 && (
            <div className="text-center space-y-8 animate-in slide-in-from-right-8 duration-500">
               <h2 className="text-3xl font-bold text-text">Erdemli Görevler</h2>
               <div className="grid gap-4 w-full">
                  {selectedValue.tasks.map((task, idx) => (
                    <div key={idx} className="bg-white p-6 rounded-3xl border border-clay flex items-center gap-4 text-left shadow-sm">
                       <div className="w-10 h-10 rounded-full bg-secondary text-white flex items-center justify-center font-bold">{idx+1}</div>
                       <p className="font-medium text-text">{task}</p>
                    </div>
                  ))}
               </div>
               <Button variant="secondary" onClick={() => markStepComplete(3)}>Yapacağım!</Button>
            </div>
          )}

          {activeStep === 4 && (
            <div className="text-center space-y-8 animate-in slide-in-from-right-8 duration-500">
               <h2 className="text-2xl font-bold text-text">{selectedValue.miniGame.scenario}</h2>
               <div className="grid gap-4 w-full">
                  {selectedValue.miniGame.options.map((opt, idx) => (
                    <button key={idx} onClick={() => markStepComplete(4)} className="p-6 bg-white rounded-[32px] border-2 border-clay hover:border-accent text-lg font-bold">
                      {opt}
                    </button>
                  ))}
               </div>
            </div>
          )}

          {activeStep === 5 && (
            <div className="text-center space-y-8 animate-in slide-in-from-right-8 duration-500 w-full">
               <div className="w-20 h-20 bg-primary/10 text-primary rounded-full flex items-center justify-center mx-auto">
                  <MessageSquare size={32} />
               </div>
               <h2 className="text-3xl font-bold text-text">Başarı Rozeti Yakın!</h2>
               <p className="text-muted font-medium">Bu değeri tamamlayarak seviye atlamaya çok yaklaştın.</p>
               <Button variant="terracotta" fullWidth onClick={() => markStepComplete(5)}>Harika!</Button>
            </div>
          )}
        </div>

        <div className="pt-10 safe-area-bottom flex gap-4">
          <Button variant="secondary" onClick={() => setActiveStep(prev => Math.max(1, prev - 1))} disabled={activeStep === 1}>Geri</Button>
          <Button variant="terracotta" fullWidth onClick={handleNextStep} disabled={!stepCompleted[activeStep]}>
            {activeStep === 5 ? 'Yolculuğu Tamamla!' : 'Devam Et'}
          </Button>
        </div>
      </div>
    );
  }

  return (
    <div className="space-y-8">
      <header className="flex items-center justify-between px-2">
        <div className="space-y-1">
          <h2 className="text-3xl font-bold text-text tracking-tight">Erdemli Yolculuk</h2>
          <p className="text-muted font-medium">Güzel ahlak dünyayı güzelleştirir.</p>
        </div>
        <div className="flex items-center gap-3">
           <div className="bg-accent/10 px-4 py-2 rounded-2xl flex items-center gap-2 text-accent border border-accent/20">
              <Star size={18} fill="currentColor" />
              <span className="font-bold">120 Işık Puan</span>
           </div>
        </div>
      </header>

      <Card variant="sand" className="p-10 border-accent/10 flex flex-col md:flex-row gap-10 items-center bg-gradient-to-r from-sand to-[#FFFDFB] shadow-montessori">
        <div className="w-28 h-28 bg-white rounded-[40px] flex items-center justify-center text-terracotta border border-terracotta/10 shadow-montessori relative">
          <div className="absolute top-0 w-full h-8 bg-terracotta/5 arch-top"></div>
          <Heart size={50} fill="currentColor" strokeWidth={1} />
        </div>
        <div className="flex-1 text-center md:text-left space-y-3">
          <div className="flex items-center gap-3 justify-center md:justify-start">
             <Badge type="premium" />
             <span className="text-[11px] font-bold text-accent uppercase tracking-widest">Haftanın Odağı</span>
          </div>
          <h3 className="text-3xl font-bold text-text">Paylaşmanın Güzelliği</h3>
          <p className="text-muted font-medium max-w-lg">Elimizdeki güzel şeyleri bölüşmeyi ve yardımlaşmayı öğreniyoruz.</p>
        </div>
        <Button variant="terracotta" size="lg" className="rounded-full !p-6 shadow-xl active:scale-95" onClick={() => handleValueClick(VALUES.find(v => v.name === 'Paylaşma') || VALUES[0])}>
          <Play size={32} fill="currentColor" />
        </Button>
      </Card>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-6 pb-12">
        {VALUES.map(val => (
          <Card key={val.id} onClick={() => handleValueClick(val)} className={`p-0 overflow-hidden group hover:border-accent/30 transition-all ${val.isPremium ? 'opacity-85' : ''}`}>
            <div className="p-7 flex items-start gap-6">
               <div className={`w-16 h-16 bg-sand rounded-2xl flex items-center justify-center text-accent border border-accent/10 transition-all duration-500 ${val.status === 'ongoing' ? 'bg-terracotta/5 text-terracotta' : ''}`}>
                {val.isPremium ? <Lock size={24} className="text-muted/40" /> : <Book size={28} />}
              </div>
              <div className="flex-1 space-y-2">
                <div className="flex items-center justify-between">
                   <h4 className="font-bold text-xl text-text">{val.name}</h4>
                   {val.isPremium ? <Badge type="locked" /> : <span className="text-[10px] font-bold text-muted uppercase tracking-[0.1em]">{val.scenes} Aşama</span>}
                </div>
                <p className="text-sm text-muted font-medium leading-relaxed line-clamp-2">{val.isPremium ? "Bu değeri çok yakında keşfedeceğiz!" : val.description}</p>
                {!val.isPremium && (
                  <div className="pt-4">
                    <ProgressBar progress={val.progress} color={val.name === 'Paylaşma' ? "bg-terracotta" : "bg-secondary"} label="İlerleme" />
                  </div>
                )}
              </div>
            </div>
            <div className="bg-sand/30 px-7 py-5 flex justify-between items-center border-t border-clay/40">
               <div className="flex gap-5">
                 <button className={`text-[11px] font-bold uppercase tracking-widest ${val.isPremium ? 'text-muted' : 'text-terracotta'} flex items-center gap-2`}>
                   {val.isPremium ? <Lock size={14} /> : <Play size={14} fill="currentColor" />} {val.isPremium ? 'Yakında' : 'Keşfet'}
                 </button>
                 {!val.isPremium && <button className="text-[11px] font-bold uppercase tracking-widest text-muted hover:opacity-70">Rapor</button>}
               </div>
               <div className="flex items-center gap-3">
                  <span className={`text-[9px] font-bold uppercase ${val.status === 'completed' ? 'text-secondary' : 'text-muted/40'}`}>
                    {val.status === 'completed' ? 'Tamamlandı' : val.status === 'ongoing' ? 'Devam Ediyor' : val.isPremium ? 'Kilitli' : 'Yeni'}
                  </span>
                  <ChevronRight size={20} className="text-clay group-hover:text-accent group-hover:translate-x-1 transition-all" />
               </div>
            </div>
          </Card>
        ))}
      </div>

      <Modal isOpen={showPremiumModal} onClose={() => setShowPremiumModal(false)} title="Aile Paketi">
        <div className="text-center space-y-6">
           <div className="w-20 h-20 bg-accent/10 text-accent rounded-full flex items-center justify-center mx-auto">
              <Sparkles size={40} fill="currentColor" />
           </div>
           <p className="text-muted font-medium">Bu değeri ve diğer tüm özel içerikleri keşfetmek için aile panelinden üyeliğinizi yükseltebilirsiniz.</p>
           <div className="p-4 bg-sand rounded-2xl border border-clay/50 text-left">
              <h4 className="font-bold text-sm mb-2 text-text">Premium Avantajları:</h4>
              <ul className="text-xs space-y-2 text-muted">
                 <li className="flex items-center gap-2"><Check size={14} className="text-secondary" /> Tüm 10 Temel Değer</li>
                 <li className="flex items-center gap-2"><Check size={14} className="text-secondary" /> Ramazan ve Bayram Özel Paketleri</li>
                 <li className="flex items-center gap-2"><Check size={14} className="text-secondary" /> Detaylı Pedagojik Gelişim Raporu</li>
              </ul>
           </div>
           <Button variant="primary" fullWidth onClick={() => setShowPremiumModal(false)}>Anladım</Button>
        </div>
      </Modal>
    </div>
  );
};

const getStepTitle = (step: number) => {
  switch(step) {
    case 1: return "Tanıyalım";
    case 2: return "Masal Vakti";
    case 3: return "Görev Zamanı";
    case 4: return "Oyun Oynayalım";
    case 5: return "Neler Öğrendik?";
    default: return "";
  }
};

export default ValuesModule;
