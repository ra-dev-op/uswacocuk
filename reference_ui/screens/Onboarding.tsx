
import React, { useState } from 'react';
import { Button, Card } from '../components/UI';
import { ArrowRight, BookOpen, Heart, ShieldCheck, Check, Sparkles } from 'lucide-react';

interface OnboardingProps {
  onComplete: (profile: { name: string; age: number }) => void;
}

const steps = [
  {
    title: "Harf Bahçesi",
    description: "Zarif bir yolculukla alfabeyi ve kelimeleri keşfediyoruz.",
    icon: BookOpen,
    color: "bg-primary"
  },
  {
    title: "Erdemli Çocuklar",
    description: "Güzel ahlak ve temel değerlerle dünyamızı güzelleştiriyoruz.",
    icon: Heart,
    color: "bg-terracotta"
  },
  {
    title: "Güvenli Liman",
    description: "Tamamen reklamsız, sakin ve pedagojik bir öğrenme alanı.",
    icon: ShieldCheck,
    color: "bg-secondary"
  }
];

const Onboarding: React.FC<OnboardingProps> = ({ onComplete }) => {
  const [currentStep, setCurrentStep] = useState(0);
  const [profileData, setProfileData] = useState({ name: '', age: 5 });

  const next = () => {
    if (currentStep < steps.length + 1) {
      setCurrentStep(prev => prev + 1);
    } else {
      onComplete(profileData);
    }
  };

  return (
    <div className="min-h-screen bg-background flex flex-col p-10 islamic-pattern overflow-y-auto no-scrollbar">
      <div className="max-w-md mx-auto w-full flex-1 flex flex-col justify-center py-10">
        {currentStep < steps.length ? (
          <div className="space-y-12 text-center animate-in fade-in slide-in-from-bottom-8 duration-700">
            <div className={`w-36 h-36 ${steps[currentStep].color} text-white rounded-[44px] mx-auto flex items-center justify-center shadow-2xl relative rotate-3`}>
              {React.createElement(steps[currentStep].icon, { size: 64, strokeWidth: 1.5 })}
              <div className="absolute -top-4 -right-4 w-12 h-12 bg-white rounded-full border border-clay flex items-center justify-center shadow-lg animate-bounce">
                 <Sparkles className="text-accent" size={24} fill="currentColor" />
              </div>
            </div>
            <div className="space-y-4 px-4">
              <h1 className="text-4xl font-bold tracking-tight text-text">{steps[currentStep].title}</h1>
              <p className="text-muted text-lg font-medium italic leading-relaxed">{steps[currentStep].description}</p>
            </div>
            <div className="flex justify-center gap-3">
              {steps.map((_, i) => (
                <div key={i} className={`h-1.5 rounded-full transition-all duration-500 ${i === currentStep ? 'w-10 bg-accent' : 'w-3 bg-clay'}`} />
              ))}
            </div>
          </div>
        ) : currentStep === steps.length ? (
          <div className="space-y-10 animate-in fade-in slide-in-from-right-8 duration-700">
            <div className="space-y-3 text-center">
              <h2 className="text-3xl font-bold text-text tracking-tight">Kim Gelmiş? ✨</h2>
              <p className="text-muted font-medium text-lg">Minik öğrencimizin adını kaydedelim.</p>
            </div>
            <Card className="p-10 space-y-8 border-clay bg-white border-2">
              <div className="space-y-4">
                <label className="text-[11px] font-bold text-accent uppercase tracking-[0.2em] mb-2 block">Çocuğun Adı</label>
                <input 
                  type="text" 
                  placeholder="Hadi buraya yaz... 🌿"
                  className="w-full px-6 py-5 bg-sand rounded-[24px] border border-clay text-xl font-bold text-text focus:outline-none focus:border-accent/40 focus:ring-4 focus:ring-accent/5 transition-all"
                  value={profileData.name}
                  onChange={e => setProfileData(p => ({ ...p, name: e.target.value }))}
                />
              </div>
              <div className="space-y-4">
                <label className="text-[11px] font-bold text-accent uppercase tracking-[0.2em] mb-2 block">Yaşın Kaç?</label>
                <div className="grid grid-cols-5 gap-3">
                  {[3, 4, 5, 6, 7].map(age => (
                    <button 
                      key={age}
                      onClick={() => setProfileData(p => ({ ...p, age }))}
                      className={`h-14 rounded-[20px] font-bold text-xl border-2 transition-all active:scale-90 ${profileData.age === age ? 'border-accent bg-accent text-white shadow-lg shadow-accent/20' : 'border-clay bg-sand text-muted'}`}
                    >
                      {age}
                    </button>
                  ))}
                </div>
              </div>
            </Card>
          </div>
        ) : (
          <div className="text-center space-y-10 animate-in fade-in zoom-in duration-700">
            <div className="w-36 h-36 bg-sand text-accent rounded-full mx-auto flex items-center justify-center border-2 border-accent relative">
              <Check size={70} strokeWidth={1} />
              <div className="absolute inset-0 rounded-full border-4 border-dashed border-accent/20 animate-[spin_20s_linear_infinite]"></div>
            </div>
            <div className="space-y-4">
              <h2 className="text-5xl font-bold text-text tracking-tighter">Maşallah!</h2>
              <p className="text-muted text-2xl font-medium italic">Her şey hazır, {profileData.name}. Haydi keşfe başlayalım!</p>
            </div>
          </div>
        )}
      </div>

      <div className="max-w-md mx-auto w-full pt-12 safe-area-bottom">
        <Button 
          fullWidth 
          size="lg" 
          onClick={next}
          disabled={currentStep === steps.length && !profileData.name}
          className="gap-3 text-lg !rounded-[28px] !py-5"
          variant={currentStep === steps.length + 1 ? 'sage' : 'primary'}
        >
          {currentStep === steps.length + 1 ? 'Yolculuğa Başla' : 'Devam Et'}
          <ArrowRight size={24} />
        </Button>
      </div>
    </div>
  );
};

export default Onboarding;
