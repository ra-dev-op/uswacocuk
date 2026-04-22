
import React from 'react';
import { LucideIcon, ChevronRight } from 'lucide-react';

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: 'primary' | 'secondary' | 'tertiary' | 'terracotta' | 'sage';
  size?: 'sm' | 'md' | 'lg';
  fullWidth?: boolean;
}

export const Button: React.FC<ButtonProps> = ({ 
  children, 
  variant = 'primary', 
  size = 'md', 
  fullWidth, 
  className = '', 
  ...props 
}) => {
  const baseStyles = "btn-matte inline-flex items-center justify-center font-semibold rounded-2xl shadow-montessori";
  
  const variants = {
    primary: "bg-primary text-white hover:opacity-90", // Dusty Blue
    secondary: "bg-sand text-text border border-clay hover:bg-clay/20", // Warm Sand
    sage: "bg-secondary text-white hover:opacity-90", // Muted Sage
    terracotta: "bg-terracotta text-white hover:opacity-90", // Terracotta
    tertiary: "bg-transparent text-muted border-b-2 border-accent/20 hover:border-accent/50 shadow-none rounded-none px-1"
  };

  const sizes = {
    sm: "px-4 py-2 text-sm",
    md: "px-6 py-3 text-base",
    lg: "px-8 py-4 text-lg rounded-[24px]"
  };

  return (
    <button 
      className={`${baseStyles} ${variants[variant]} ${sizes[size]} ${fullWidth ? 'w-full' : ''} ${className}`}
      {...props}
    >
      {children}
    </button>
  );
};

export const Card: React.FC<{
  children: React.ReactNode;
  className?: string;
  onClick?: () => void;
  variant?: 'white' | 'sand' | 'locked' | 'arch';
}> = ({ children, className = '', onClick, variant = 'white' }) => {
  const variants = {
    white: "bg-white border-border shadow-montessori",
    sand: "bg-sand border-clay/50 shadow-none",
    arch: "bg-white border-accent/10 shadow-montessori arch-top",
    locked: "bg-[#F5F2ED] border-border/50 opacity-60 grayscale-[0.3]"
  };

  return (
    <div 
      onClick={onClick}
      className={`rounded-3xl border transition-all duration-300 ${onClick ? 'cursor-pointer active:scale-[0.98] hover:border-accent/30' : ''} ${variants[variant]} ${className}`}
    >
      {children}
    </div>
  );
};

export const ProgressBar: React.FC<{ progress: number; color?: string; label?: string }> = ({ 
  progress, 
  color = 'bg-secondary',
  label 
}) => (
  <div className="w-full">
    {label && (
      <div className="flex justify-between text-xs mb-2 font-medium text-muted uppercase tracking-wider">
        <span>{label}</span>
        <span className="text-accent">%{progress}</span>
      </div>
    )}
    <div className="h-2.5 w-full bg-sand rounded-full overflow-hidden border border-clay/30">
      <div 
        className={`h-full ${color} transition-all duration-1000 rounded-full`} 
        style={{ width: `${progress}%` }} 
      />
    </div>
  </div>
);

export const Badge: React.FC<{ type: 'new' | 'premium' | 'completed' | 'locked' }> = ({ type }) => {
  const styles = {
    new: "bg-accent/15 text-accent border border-accent/20",
    premium: "bg-terracotta text-white",
    completed: "bg-secondary/15 text-olive border border-secondary/20",
    locked: "bg-muted/10 text-muted"
  };
  
  const labels = {
    new: "Yeni",
    premium: "Özel",
    completed: "Tamam",
    locked: "Kilitli"
  };

  return (
    <span className={`text-[10px] font-bold px-2.5 py-1 rounded-full tracking-wide ${styles[type]}`}>
      {labels[type]}
    </span>
  );
};

export const ListItem: React.FC<{
  icon?: LucideIcon;
  title: string;
  description?: string;
  rightElement?: React.ReactNode;
  onClick?: () => void;
  className?: string;
}> = ({ icon: Icon, title, description, rightElement, onClick, className = '' }) => (
  <div 
    onClick={onClick}
    className={`flex items-center gap-4 p-5 bg-white/50 border-b border-border/50 last:border-0 active:bg-sand/30 transition-colors ${onClick ? 'cursor-pointer' : ''} ${className}`}
  >
    {Icon && (
      <div className="w-11 h-11 rounded-2xl bg-sand flex items-center justify-center text-accent border border-accent/10">
        <Icon size={20} />
      </div>
    )}
    <div className="flex-1 min-w-0">
      <h4 className="text-base font-semibold text-text truncate">{title}</h4>
      {description && <p className="text-sm text-muted truncate">{description}</p>}
    </div>
    {rightElement || <ChevronRight size={18} className="text-clay" />}
  </div>
);

export const Modal: React.FC<{
  isOpen: boolean;
  onClose: () => void;
  title: string;
  children: React.ReactNode;
}> = ({ isOpen, onClose, title, children }) => {
  if (!isOpen) return null;
  return (
    <div className="fixed inset-0 z-[100] flex items-center justify-center p-6 bg-text/20 backdrop-blur-[2px]">
      <div className="bg-background w-full max-w-sm rounded-[32px] overflow-hidden shadow-2xl border border-clay animate-in zoom-in-95 duration-300">
        <div className="p-8 border-b border-clay/50 flex items-center justify-between bg-sand/30">
          <h3 className="text-xl font-bold text-text tracking-tight">{title}</h3>
          <button onClick={onClose} className="p-2 -mr-2 text-muted hover:text-text">&times;</button>
        </div>
        <div className="p-8">{children}</div>
      </div>
    </div>
  );
};
