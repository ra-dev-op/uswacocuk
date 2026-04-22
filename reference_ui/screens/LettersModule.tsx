
import React, { useState, useEffect } from 'react';
import { LETTERS } from '../constants';
import { Card, Badge, Button, ProgressBar } from '../components/UI';
import { Search, Play, Check, RefreshCcw, X, Sparkles, Heart, Info, Volume2, ArrowRight, MousePointer2 } from 'lucide-react';

const LettersModule: React.FC = () => {
  const [selectedLetter, setSelectedLetter] = useState<typeof LETTERS[0] | null>(null);
  const [activeStep, setActiveStep] = useState(1);
  const [isFlowActive, setIsFlowActive] = useState(false);
  const [stepCompleted, setStepCompleted] = useState<{ [key: number]: boolean }>({
    1: false, 2: false, 3: false, 4: false, 5: false
  });
  const [audioPlayed, setAudioPlayed] = useState(0);

  // Reset states when a new letter is chosen or flow starts
  useEffect(() => {
    if (isFlowActive) {
      setActiveStep(1);
      setStepCompleted({ 1: false, 2: false, 3: false, 4: false, 5: false });
      setAudioPlayed(0);
    }
  }, [isFlowActive]);

  const handleNextStep = () => {
    if (activeStep < 5) {
      setActiveStep(prev => prev + 1);
    } else {
      // Flow Completed
      setIsFlowActive(false);
    }
  };

  const markStepComplete = (step: number) => {
    setStepCompleted(prev => ({ ...prev, [step]: true }));
  };

  if (selectedLetter && isFlowActive) {
    const progress = (activeStep / 5) * 100;

    return (
      <div className="fixed inset-0 z-[110] bg-background flex flex-col p-8 animate-in fade-in duration-500 overflow-hidden">
        {/* Header - Progress Control */}
        <div className="flex items-center justify-between mb-10">
          <button onClick={() => setIsFlowActive(false)} className="w-12 h-12 rounded-2xl bg-white border border-clay flex items-center justify-center text-muted shadow-sm active:scale-90">
            <X size={24} />
          </button>
          <div className="flex-1 px-12">
            <ProgressBar progress={progress} color="bg-secondary" label={`${activeStep}. Adım: ${getStepTitle(activeStep)}`} />
          </div>
          <div className="bg-accent/10 px-4 py-2 rounded-xl text-accent font-bold border border-accent/20">
            {activeStep}/5
          </div>
        </div>

        {/* Stage Content Area */}
        <div className="flex-1 flex flex-col items-center justify-center gap-10 max-w-2xl mx-auto w-full overflow-y-auto no-scrollbar pb-10">
          
          {/* STEP 1: HARFI TANI */}
          {activeStep === 1 && (
            <div className="text-center space-y-10 animate-in zoom-in duration-500">
              <div className="relative">
                <div className="absolute -top-12 left-1/2 -translate-x-1/2 w-48 h-48 bg-accent/5 arch-top -z-10"></div>
                <div className="text-[200px] font-bold text-primary leading-none tracking-tighter drop-shadow-sm">
                  {selectedLetter.char}
                </div>
              </div>
              <div className="space-y-4">
                <h2 className="text-4xl font-bold text-text">Bu Harf: {selectedLetter.name}</h2>
                <div className="bg-sand/40 p-6 rounded-[32px] border border-clay/30 max-w-md mx-auto">
                   <p className="text-muted text-lg font-medium italic">"{selectedLetter.introVoice}"</p>
                </div>
              </div>
              <Button variant="secondary" className="gap-2" onClick={() => markStepComplete(1)}>
                Hadi Devam! <Check size={18} />
              </Button>
            </div>
          )}

          {/* STEP 2: SESI DINLE */}
          {activeStep === 2 && (
            <div className="text-center space-y-10 animate-in slide-in-from-right-8 duration-500">
              <div className="w-48 h-48 bg-secondary/10 rounded-full flex items-center justify-center mx-auto border-4 border-dashed border-secondary/20 relative">
                 <Volume2 size={80} className="text-secondary" />
                 {audioPlayed > 0 && <div className="absolute -top-2 -right-2 bg-secondary text-white w-8 h-8 rounded-full flex items-center justify-center font-bold animate-bounce">{audioPlayed}</div>}
              </div>
              <div className="space-y-4">
                <h2 className="text-3xl font-bold text-text">Sesi Dinle ve Tekrar Et</h2>
                <div className="bg-white/60 p-5 rounded-2xl border border-clay/20 max-w-sm mx-auto">
                  <p className="text-sm font-bold text-text uppercase tracking-widest">{selectedLetter.learningGoal}</p>
                </div>
              </div>
              <Button 
                variant="sage" 
                size="lg" 
                className="!rounded-full p-8 shadow-xl shadow-secondary/20 active:scale-95"
                onClick={() => {
                  setAudioPlayed(prev => prev + 1);
                  markStepComplete(2);
                }}
              >
                <Play size={40} fill="currentColor" />
              </Button>
            </div>
          )}

          {/* STEP 3: ÖRNEĞI KEŞFET */}
          {activeStep === 3 && (
            <div className="text-center space-y-8 animate-in slide-in-from-right-8 duration-500">
               <div className="p-4 bg-white rounded-[48px] border-4 border-clay shadow-montessori relative">
                  <img 
                    src={`https://picsum.photos/seed/${selectedLetter.example}/400/400`} 
                    className="w-64 h-64 object-cover rounded-[36px]" 
                    alt={selectedLetter.example} 
                  />
                  <div className="absolute -bottom-6 left-1/2 -translate-x-1/2 bg-accent text-white px-8 py-3 rounded-2xl font-bold text-2xl shadow-lg border-4 border-white">
                    {selectedLetter.example}
                  </div>
               </div>
               <div className="pt-8 max-w-sm mx-auto bg-sand/20 p-6 rounded-[32px] border border-clay/10">
                 <p className="text-lg text-muted font-medium italic">"{selectedLetter.example}" kelimesi <span className="text-primary font-bold text-2xl">{selectedLetter.char}</span> ile başlar.</p>
                 <div className="mt-4 flex items-center gap-2 text-accent font-bold text-xs uppercase tracking-widest justify-center">
                    <Sparkles size={14} /> Mini Oyun: {selectedLetter.miniGame.type}
                 </div>
               </div>
               <Button variant="secondary" onClick={() => markStepComplete(3)}>Anladım</Button>
            </div>
          )}

          {/* STEP 4: TEKERLEME */}
          {activeStep === 4 && (
            <div className="text-center space-y-10 animate-in slide-in-from-right-8 duration-500">
               <div className="w-16 h-16 bg-terracotta/10 text-terracotta rounded-2xl flex items-center justify-center mx-auto">
                  <Heart size={32} fill="currentColor" />
               </div>
               <div className="space-y-6 bg-sand/30 p-10 rounded-[48px] border border-clay/50 relative">
                  <Sparkles className="absolute -top-4 -right-4 text-accent" size={32} fill="currentColor" />
                  {selectedLetter.rhyme.map((line, idx) => (
                    <p key={idx} className="text-3xl font-bold text-text tracking-tight italic">"{line}"</p>
                  ))}
               </div>
               <div className="flex flex-col gap-3 items-center">
                  <Button variant="terracotta" size="lg" className="gap-3" onClick={() => markStepComplete(4)}>
                    <Volume2 size={20} /> Dinle ve Söyle
                  </Button>
                  <p className="text-xs text-muted font-bold uppercase tracking-widest mt-2">Duyusal Öneri: {selectedLetter.sensoryActivity}</p>
               </div>
            </div>
          )}

          {/* STEP 5: YAZMAYA GEÇ */}
          {activeStep === 5 && (
            <div className="w-full flex-1 flex flex-col gap-6 animate-in slide-in-from-right-8 duration-500">
              <div className="flex justify-between items-center">
                <div className="space-y-1">
                   <h2 className="text-2xl font-bold text-text">Harfi Çizelim</h2>
                   <p className="text-xs text-muted font-bold uppercase tracking-widest">{selectedLetter.strokeDirection}</p>
                </div>
                <div className="flex gap-2">
                  <button className="text-accent flex items-center gap-2 font-bold hover:opacity-70"><RefreshCcw size={16} /> Yenile</button>
                </div>
              </div>
              <div className="flex-1 bg-white rounded-[40px] border-2 border-dashed border-clay relative overflow-hidden flex items-center justify-center cursor-crosshair group shadow-inner">
                <span className="text-[260px] font-bold text-sand/40 pointer-events-none select-none transition-all group-hover:text-sand/60">{selectedLetter.char}</span>
                <div className="absolute top-0 w-48 h-24 bg-accent/5 arch-top"></div>
                <div className="absolute inset-0 flex flex-col items-center justify-center p-6 gap-4 pointer-events-none">
                   <div className="bg-white/80 backdrop-blur-sm p-4 rounded-2xl border border-clay/50 shadow-sm max-w-[200px] text-center">
                      <p className="text-[11px] font-bold text-muted leading-tight">YAZMA ADIMLARI:</p>
                      {selectedLetter.writingSteps.map((s, i) => (
                        <p key={i} className="text-[10px] font-medium text-text mt-1">{i+1}. {s}</p>
                      ))}
                   </div>
                   <p className="text-[10px] font-bold uppercase tracking-widest text-accent animate-pulse">Parmağınla takip et <MousePointer2 size={10} className="inline ml-1" /></p>
                </div>
              </div>
              <Button variant="sage" fullWidth onClick={() => markStepComplete(5)}>Harika Yazdım!</Button>
            </div>
          )}
        </div>

        {/* Footer Navigation */}
        <div className="pt-10 safe-area-bottom flex gap-4">
          <Button variant="secondary" onClick={() => setActiveStep(prev => Math.max(1, prev - 1))} disabled={activeStep === 1}>Geri</Button>
          <Button 
            variant="primary" 
            fullWidth 
            onClick={handleNextStep} 
            disabled={!stepCompleted[activeStep]}
            className="text-lg gap-3 !rounded-[24px]"
          >
            {activeStep === 5 ? 'Tebrikler, Bitir!' : 'Sıradaki Adım'}
            <ArrowRight size={22} />
          </Button>
        </div>
      </div>
    );
  }

  return (
    <div className="space-y-8">
      <div className="flex items-center justify-between px-2">
        <h2 className="text-2xl font-bold text-text tracking-tight">Harf Bahçesi</h2>
        <div className="flex gap-2">
           <Badge type="new" />
        </div>
      </div>

      <div className="flex items-center gap-4 bg-white p-4 rounded-[24px] border border-clay shadow-sm focus-within:border-accent/30 transition-all">
        <Search className="text-accent/60" size={20} />
        <input type="text" placeholder="Bir harf arayalım..." className="bg-transparent flex-1 focus:outline-none font-medium text-text placeholder:text-muted/40" />
      </div>

      <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-5">
        {LETTERS.map((item) => (
          <Card 
            key={item.id} 
            onClick={() => setSelectedLetter(item)}
            variant={item.status === 'locked' ? 'locked' : 'white'}
            className={`relative aspect-square flex flex-col items-center justify-center gap-2 border-2 transition-all duration-400 ${selectedLetter?.id === item.id ? 'border-accent shadow-montessori -translate-y-1' : 'border-white'}`}
          >
            <div className="absolute top-0 w-full h-8 bg-accent/5 rounded-t-[22px] arch-top"></div>
            {item.status === 'locked' && <div className="absolute top-3 right-3"><SayeLockIcon size={14} className="text-muted/40" /></div>}
            {item.status === 'completed' && <div className="absolute top-3 right-3 bg-secondary text-white p-1 rounded-full"><Check size={10} strokeWidth={3} /></div>}
            <div className="absolute bottom-2 right-2">
               <span className={`text-[8px] font-bold uppercase tracking-widest ${item.difficultyLevel === 'Kolay' ? 'text-secondary' : item.difficultyLevel === 'Orta' ? 'text-accent' : 'text-terracotta'}`}>
                 {item.difficultyLevel}
               </span>
            </div>
            <span className="text-5xl font-bold text-text tracking-tighter relative z-10">{item.char}</span>
            <span className="text-[10px] text-muted font-bold tracking-widest uppercase opacity-60">{item.name}</span>
          </Card>
        ))}
      </div>

      {selectedLetter && (
        <div className="fixed bottom-0 left-0 right-0 p-6 bg-background/95 backdrop-blur-md border-t border-clay animate-in slide-in-from-bottom-8 md:relative md:bg-transparent md:p-0 md:border-none z-40">
          <Card className="p-8 md:mt-10 bg-white border-clay border-2">
            <div className="flex flex-col md:flex-row gap-8 md:items-center">
              <div className="w-32 h-32 bg-sand text-accent rounded-[32px] flex items-center justify-center text-8xl font-bold shadow-inner border border-accent/10 relative overflow-hidden">
                <div className="absolute top-0 w-full h-8 bg-accent/5 arch-top"></div>
                {selectedLetter.char}
              </div>
              <div className="flex-1 space-y-4">
                <div className="flex items-center gap-3">
                  <h3 className="text-3xl font-bold text-text tracking-tight">{selectedLetter.name} Harfi</h3>
                  <Badge type={selectedLetter.status} />
                </div>
                <div className="flex flex-wrap gap-4">
                  <div className="flex items-center gap-2 text-muted font-medium bg-sand/40 px-3 py-1.5 rounded-xl border border-clay/20">
                    <Sparkles size={14} className="text-accent" />
                    <span>Örnek: {selectedLetter.example}</span>
                  </div>
                  <div className="flex items-center gap-2 text-muted font-medium bg-secondary/10 px-3 py-1.5 rounded-xl border border-secondary/10">
                    <Heart size={14} className="text-secondary" />
                    <span>{selectedLetter.valueConnection}</span>
                  </div>
                  <div className="flex items-center gap-2 text-muted font-medium bg-primary/10 px-3 py-1.5 rounded-xl border border-primary/10">
                    <Info size={14} className="text-primary" />
                    <span>{selectedLetter.difficultyLevel}</span>
                  </div>
                </div>
                <div className="max-w-md"><ProgressBar progress={selectedLetter.status === 'completed' ? 100 : 45} /></div>
              </div>
              <div className="flex gap-3">
                 <Button variant="sage" size="lg" className="gap-3 shadow-lg shadow-secondary/20" onClick={() => setIsFlowActive(true)}>
                  <Play size={20} fill="currentColor" /> Keşfe Başla
                </Button>
              </div>
            </div>
          </Card>
        </div>
      )}
    </div>
  );
};

const getStepTitle = (step: number) => {
  switch(step) {
    case 1: return "Harfi Tanı";
    case 2: return "Sesi Dinle";
    case 3: return "Örneği Keşfet";
    case 4: return "Tekerleme Zamanı";
    case 5: return "Yazmaya Başla";
    default: return "";
  }
};

const SayeLockIcon = ({ size, className }: { size: number; className?: string }) => (
  <svg className={className} width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
    <rect width="18" height="11" x="3" y="11" rx="2" ry="2"/>
    <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
  </svg>
);

export default LettersModule;
