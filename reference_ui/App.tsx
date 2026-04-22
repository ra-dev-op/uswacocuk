
import React, { useState, useEffect, useCallback } from 'react';
import { AppMode, ChildScreen, ParentScreen, ChildProfile } from './types';
import { MOCK_PROFILE, CHILD_NAV, PARENT_NAV } from './constants';
import { Lock as LockIcon, LogOut, Sparkles } from 'lucide-react';
import { Button, Card, Badge, Modal } from './components/UI';
import Onboarding from './screens/Onboarding';
import ChildHome from './screens/ChildHome';
import LettersModule from './screens/LettersModule';
import ValuesModule from './screens/ValuesModule';
import StoriesModule from './screens/StoriesModule';
import BadgesModule from './screens/BadgesModule';
import ParentDashboard from './screens/ParentDashboard';
import { ErrorBoundary } from './components/ErrorBoundary';
import { DebugOverlay } from './components/DebugOverlay';

const App: React.FC = () => {
  // Persistence logic
  const [mode, setMode] = useState<AppMode>(() => {
    const saved = localStorage.getItem('minikSaye.mode');
    return (saved as AppMode) || 'onboarding';
  });
  
  const [childProfile, setChildProfile] = useState<ChildProfile | null>(() => {
    const saved = localStorage.getItem('minikSaye.childProfile');
    return saved ? JSON.parse(saved) : null;
  });

  const [childScreen, setChildScreen] = useState<ChildScreen>('home');
  const [parentScreen, setParentScreen] = useState<ParentScreen>('dashboard');
  const [isVerifyingParent, setIsVerifyingParent] = useState(false);
  const [pin, setPin] = useState('');
  const [isIPad, setIsIPad] = useState(typeof window !== 'undefined' ? window.innerWidth >= 768 : false);

  // Sync state with localStorage
  useEffect(() => {
    localStorage.setItem('minikSaye.mode', mode);
    if (childProfile) {
      localStorage.setItem('minikSaye.childProfile', JSON.stringify(childProfile));
    }
  }, [mode, childProfile]);

  useEffect(() => {
    const handleResize = () => setIsIPad(window.innerWidth >= 768);
    window.addEventListener('resize', handleResize);
    return () => window.removeEventListener('resize', handleResize);
  }, []);

  const handleOnboardingComplete = useCallback((profile: any) => {
    const newProfile: ChildProfile = {
      ...MOCK_PROFILE,
      id: Date.now().toString(),
      name: profile.name,
      age: profile.age,
    };
    setChildProfile(newProfile);
    setMode('child');
    // Force direct state update to prevent blank screen
    setTimeout(() => setChildScreen('home'), 10);
  }, []);

  const handleParentAccess = () => {
    setIsVerifyingParent(true);
  };

  const handlePinSubmit = (val: string) => {
    if (val === '1234') {
      setMode('parent');
      setIsVerifyingParent(false);
      setPin('');
    } else {
      setPin('');
      alert('Hatalı PIN!');
    }
  };

  const debugData = {
    mode,
    screen: mode === 'child' ? childScreen : parentScreen,
    isIPad,
    profileName: childProfile?.name || 'None',
    hasProfile: !!childProfile
  };

  return (
    <ErrorBoundary>
      <DebugOverlay data={debugData} />
      
      {mode === 'onboarding' ? (
        <Onboarding onComplete={handleOnboardingComplete} />
      ) : (
        <div className={`h-screen flex flex-col md:flex-row bg-background overflow-hidden`}>
          {/* Sidebar - iPad Layout */}
          {isIPad && (
            <aside className="w-72 h-full bg-sand border-r border-clay flex flex-col p-8 z-20">
              <div className="mb-14 flex items-center gap-4">
                <div className="w-12 h-12 bg-accent rounded-2xl flex items-center justify-center text-white font-bold text-2xl italic shadow-montessori">S</div>
                <div>
                  <h1 className="text-2xl font-bold tracking-tight text-text">Minik Saye</h1>
                  <div className="h-0.5 w-10 bg-accent/30 mt-1"></div>
                </div>
              </div>
              
              <nav className="flex-1 space-y-2">
                {(mode === 'child' ? CHILD_NAV : PARENT_NAV).map((item) => (
                  <button
                    key={item.id}
                    onClick={() => mode === 'child' ? setChildScreen(item.id as ChildScreen) : setParentScreen(item.id as ParentScreen)}
                    className={`w-full flex items-center gap-4 px-5 py-4 rounded-[20px] transition-all duration-400 group ${
                      (mode === 'child' ? childScreen : parentScreen) === item.id 
                        ? 'bg-secondary text-white shadow-montessori translate-x-1' 
                        : 'text-muted hover:bg-clay/20'
                    }`}
                  >
                    <item.icon size={22} strokeWidth={2} />
                    <span className="font-semibold text-base">{item.label}</span>
                  </button>
                ))}
              </nav>

              <div className="mt-auto space-y-6">
                {mode === 'child' ? (
                  <button 
                    onClick={handleParentAccess}
                    className="w-full flex items-center gap-4 py-4 px-6 rounded-[24px] bg-clay/20 border border-clay text-text font-bold text-sm transition-all hover:bg-clay/30"
                  >
                    <div className="w-8 h-8 rounded-full bg-clay flex items-center justify-center">
                      <LockIcon size={14} className="text-text" />
                    </div>
                    <span>Veli Paneli</span>
                  </button>
                ) : (
                  <Button variant="secondary" fullWidth onClick={() => setMode('child')} className="gap-2 !rounded-[24px]">
                    <LogOut size={18} />
                    Çocuk Modu
                  </Button>
                )}
                
                <div className="flex items-center gap-4 p-2 bg-white/40 rounded-[28px] border border-clay/50">
                  <img src={childProfile?.avatar || MOCK_PROFILE.avatar} className="w-11 h-11 rounded-full border-2 border-white shadow-sm" alt="profile" />
                  <div className="flex-1 min-w-0">
                    <p className="text-sm font-bold text-text truncate">{childProfile?.name || 'Misafir'}</p>
                    <p className="text-[10px] text-muted font-bold uppercase tracking-widest">{childProfile?.level || 'Başlangıç'}</p>
                  </div>
                </div>
              </div>
            </aside>
          )}

          {/* Main Content Area */}
          <main className="flex-1 relative flex flex-col h-full overflow-hidden safe-area-top">
            {!isIPad && (
              <header className="px-6 py-5 flex items-center justify-between bg-background/80 backdrop-blur-md border-b border-clay sticky top-0 z-10">
                <div className="flex items-center gap-3">
                  <div className="w-9 h-9 bg-accent rounded-xl flex items-center justify-center text-white font-bold italic">S</div>
                  <span className="font-bold text-lg text-text tracking-tight">
                    {mode === 'child' ? CHILD_NAV.find(n => n.id === childScreen)?.label : PARENT_NAV.find(n => n.id === parentScreen)?.label}
                  </span>
                </div>
                <div className="flex items-center gap-3">
                  <div className="relative" onClick={() => setChildScreen('profile')}>
                     <img src={childProfile?.avatar || MOCK_PROFILE.avatar} className="w-9 h-9 rounded-full border border-clay shadow-sm" />
                     <Sparkles size={12} className="absolute -top-1 -right-1 text-accent fill-accent" />
                  </div>
                  <button onClick={handleParentAccess} className="p-2.5 rounded-xl bg-sand text-muted border border-clay">
                    <LockIcon size={18} />
                  </button>
                </div>
              </header>
            )}

            <section className="flex-1 overflow-y-auto no-scrollbar pb-28 md:pb-12 px-6">
              <div className="max-w-4xl mx-auto py-8">
                {mode === 'child' ? (
                  <>
                    {childScreen === 'home' && <ChildHome profile={childProfile || MOCK_PROFILE} onNavigate={setChildScreen} onParentAccess={handleParentAccess} />}
                    {childScreen === 'letters' && <LettersModule />}
                    {childScreen === 'values' && <ValuesModule />}
                    {childScreen === 'stories' && <StoriesModule />}
                    {childScreen === 'badges' && <BadgesModule />}
                  </>
                ) : (
                  <ParentDashboard activeScreen={parentScreen} onNavigate={setParentScreen} />
                )}
              </div>
            </section>

            {!isIPad && mode === 'child' && (
              <nav className="fixed bottom-6 left-6 right-6 bg-white border border-clay rounded-[32px] shadow-montessori flex justify-around items-center px-4 py-3 z-50">
                {CHILD_NAV.map((item) => (
                  <button
                    key={item.id}
                    onClick={() => setChildScreen(item.id as ChildScreen)}
                    className={`flex flex-col items-center gap-1 transition-all duration-300 ${
                      childScreen === item.id ? 'text-accent' : 'text-muted/60'
                    }`}
                  >
                    <item.icon size={22} strokeWidth={childScreen === item.id ? 2.5 : 2} />
                    <span className={`text-[9px] font-bold uppercase tracking-wider ${childScreen === item.id ? 'opacity-100' : 'opacity-0'}`}>
                      {item.label}
                    </span>
                  </button>
                ))}
              </nav>
            )}
          </main>

          <Modal 
            isOpen={isVerifyingParent} 
            onClose={() => { setIsVerifyingParent(false); setPin(''); }}
            title="Güvenlik Girişi"
          >
            <div className="space-y-8 text-center">
              <p className="text-sm text-muted font-medium">Lütfen 4 haneli PIN şifresini giriniz.</p>
              <div className="flex justify-center gap-3">
                {[0, 1, 2, 3].map((i) => (
                  <div key={i} className={`w-14 h-16 rounded-[20px] border-2 flex items-center justify-center text-2xl font-bold transition-all ${pin.length > i ? 'border-accent bg-accent/5 text-accent' : 'border-clay'}`}>
                    {pin.length > i ? '•' : ''}
                  </div>
                ))}
              </div>
              <div className="grid grid-cols-3 gap-4">
                {[1, 2, 3, 4, 5, 6, 7, 8, 9].map((n) => (
                  <button 
                    key={n}
                    onClick={() => pin.length < 4 && setPin(prev => prev + n)}
                    className="h-14 bg-sand border border-clay/50 rounded-2xl text-xl font-bold text-text active:scale-90 transition-transform"
                  >
                    {n}
                  </button>
                ))}
                <div />
                <button onClick={() => pin.length < 4 && setPin(prev => prev + '0')} className="h-14 bg-sand border border-clay/50 rounded-2xl text-xl font-bold text-text active:scale-90">0</button>
                <button onClick={() => setPin(prev => prev.slice(0, -1))} className="h-14 bg-clay/30 border border-clay/50 rounded-2xl text-sm font-bold text-muted active:scale-90">Sil</button>
              </div>
              <Button fullWidth variant="primary" onClick={() => handlePinSubmit(pin)} disabled={pin.length < 4} className="!rounded-2xl">
                Doğrula
              </Button>
            </div>
          </Modal>
        </div>
      )}
    </ErrorBoundary>
  );
};

export default App;
