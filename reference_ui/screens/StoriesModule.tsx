
import React, { useState } from 'react';
import { Card, Badge, Button } from '../components/UI';
import { Music, Clock, User, Filter, PlayCircle, MoreHorizontal } from 'lucide-react';

const categories = ['Tümü', 'Uykudan Önce', 'Değerler', 'Eğitici', 'Eğlenceli'];

const STORIES = [
  { id: 1, title: 'Cesur Tavşan Tobi', duration: '5 dk', age: '3-5', category: 'Uykudan Önce', premium: false },
  { id: 2, title: 'Bulutların Üstünde', duration: '8 dk', age: '5-7', category: 'Eğlenceli', premium: true },
  { id: 3, title: 'Küçük Elif\'in Bahçesi', duration: '12 dk', age: '4-6', category: 'Değerler', premium: false },
  { id: 4, title: 'Yıldızlara Yolculuk', duration: '6 dk', age: '3-7', category: 'Eğitici', premium: true },
  { id: 5, title: 'Bilge Kaplumbağa', duration: '10 dk', age: '5-7', category: 'Değerler', premium: false },
  { id: 6, title: 'Rüzgarın Şarkısı', duration: '4 dk', age: '3-5', category: 'Uykudan Önce', premium: false },
];

const StoriesModule: React.FC = () => {
  const [selectedCategory, setSelectedCategory] = useState('Tümü');

  return (
    <div className="space-y-6">
      <div className="flex items-center gap-2 overflow-x-auto no-scrollbar pb-2">
        {categories.map(cat => (
          <button
            key={cat}
            onClick={() => setSelectedCategory(cat)}
            className={`px-4 py-2 rounded-xl text-sm font-bold whitespace-nowrap transition-all ${
              selectedCategory === cat ? 'bg-primary text-white shadow-lg shadow-primary/20' : 'bg-white border border-border text-muted'
            }`}
          >
            {cat}
          </button>
        ))}
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        {STORIES.filter(s => selectedCategory === 'Tümü' || s.category === selectedCategory).map(story => (
          <Card key={story.id} className="group overflow-hidden p-0 relative border-2 border-transparent hover:border-primary/10">
            <div className="flex gap-4 p-4">
              <div className="w-24 h-24 bg-gray-100 rounded-2xl flex items-center justify-center relative overflow-hidden flex-shrink-0">
                <img src={`https://picsum.photos/seed/${story.id}/200/200`} className="w-full h-full object-cover opacity-80 group-hover:scale-110 transition-transform duration-500" />
                <div className="absolute inset-0 flex items-center justify-center bg-black/10 group-active:bg-black/30">
                  <PlayCircle size={32} className="text-white drop-shadow-lg" />
                </div>
              </div>
              <div className="flex-1 space-y-2 min-w-0">
                <div className="flex justify-between items-start gap-2">
                  <h4 className="font-bold text-text truncate leading-tight">{story.title}</h4>
                  {story.premium && <Badge type="premium" />}
                </div>
                <div className="flex flex-wrap gap-x-4 gap-y-1 text-xs text-muted font-medium">
                  <div className="flex items-center gap-1"><Clock size={12} /> {story.duration}</div>
                  <div className="flex items-center gap-1"><User size={12} /> {story.age} Yaş</div>
                </div>
                <div className="pt-2 flex items-center justify-between">
                  <span className="text-[10px] font-bold text-primary uppercase tracking-wider">{story.category}</span>
                  <button className="text-muted"><MoreHorizontal size={18} /></button>
                </div>
              </div>
            </div>
          </Card>
        ))}
      </div>

      <Card variant="highlight" className="p-6 border-none bg-gradient-to-br from-accent/10 to-accent/5">
        <div className="flex items-center justify-between">
          <div className="space-y-1">
            <h3 className="font-bold">Yeni Hikaye Paketi</h3>
            <p className="text-sm text-muted">"Doğa Dostları" serisi artık yayında!</p>
          </div>
          <Button size="sm" variant="tertiary" className="!bg-white">Göz At</Button>
        </div>
      </Card>
    </div>
  );
};

export default StoriesModule;
