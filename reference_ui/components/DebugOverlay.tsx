
import React from 'react';

interface DebugOverlayProps {
  data: any;
}

export const DebugOverlay: React.FC<DebugOverlayProps> = ({ data }) => {
  const isDebug = new URLSearchParams(window.location.search).get('debug') === '1';
  
  if (!isDebug) return null;

  return (
    <div className="fixed top-4 right-4 z-[9999] max-w-xs w-full bg-black/80 text-white p-4 rounded-2xl font-mono text-[10px] backdrop-blur-md border border-white/20 shadow-2xl pointer-events-none opacity-80 hover:opacity-100 transition-opacity">
      <h3 className="font-bold text-accent mb-2 flex items-center justify-between">
        DEBUG PANEL <span>v1.0.2</span>
      </h3>
      <div className="space-y-1">
        {Object.entries(data).map(([key, value]) => (
          <div key={key} className="flex justify-between gap-4 border-b border-white/10 pb-1">
            <span className="text-gray-400">{key}:</span>
            <span className="text-right truncate max-w-[150px]">
              {typeof value === 'object' ? JSON.stringify(value) : String(value)}
            </span>
          </div>
        ))}
      </div>
    </div>
  );
};
