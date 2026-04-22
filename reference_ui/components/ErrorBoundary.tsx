
import React, { ErrorInfo, ReactNode } from 'react';

interface Props {
  children: ReactNode;
}

interface State {
  hasError: boolean;
  error: Error | null;
  errorInfo: ErrorInfo | null;
}

/**
 * ErrorBoundary catches JavaScript errors anywhere in their child component tree,
 * logs those errors, and displays a fallback UI instead of the component tree that crashed.
 */
// Fix: Explicitly use React.Component to ensure inherited members like setState and props are correctly resolved by TypeScript
export class ErrorBoundary extends React.Component<Props, State> {
  public state: State = {
    hasError: false,
    error: null,
    errorInfo: null
  };

  public static getDerivedStateFromError(error: Error): State {
    return { hasError: true, error, errorInfo: null };
  }

  public componentDidCatch(error: Error, errorInfo: ErrorInfo) {
    console.error("Uncaught error:", error, errorInfo);
    // Fix: setState is inherited from React.Component
    this.setState({ errorInfo });
  }

  public render() {
    if (this.state.hasError) {
      return (
        <div className="min-h-screen bg-background p-10 flex items-center justify-center text-center">
          <div className="max-w-md w-full space-y-6">
            <div className="w-20 h-20 bg-terracotta/10 text-terracotta rounded-full flex items-center justify-center mx-auto">
              <span className="text-4xl">⚠️</span>
            </div>
            <h1 className="text-2xl font-bold text-text">Bir Şeyler Yanlış Gitti</h1>
            <p className="text-muted">Uygulama yüklenirken teknik bir hata oluştu.</p>
            
            <div className="bg-sand/30 p-4 rounded-xl text-left overflow-auto max-h-60 border border-clay">
              <p className="text-xs font-mono font-bold text-terracotta mb-2">
                {this.state.error?.toString()}
              </p>
              {this.state.errorInfo && (
                <pre className="text-[10px] font-mono text-muted leading-tight">
                  {this.state.errorInfo.componentStack}
                </pre>
              )}
            </div>

            <button 
              onClick={() => window.location.reload()}
              className="px-6 py-3 bg-primary text-white rounded-2xl font-bold shadow-montessori active:scale-95 transition-transform"
            >
              Yeniden Dene
            </button>
          </div>
        </div>
      );
    }

    // Fix: Inherited from React.Component, props contains the children
    return this.props.children;
  }
}
