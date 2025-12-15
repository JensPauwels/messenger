package main

import (
	"context"
	"time"

	"github.com/wailsapp/wails/v2/pkg/runtime"
)

// App struct
type App struct {
	ctx context.Context
}

// NewApp creates a new App application struct
func NewApp() *App {
	return &App{}
}

// startup is called when the app starts. The context is saved
// so we can call the runtime methods
func (a *App) startup(ctx context.Context) {
	a.ctx = ctx
	// Navigate to Messenger after startup
	runtime.WindowExecJS(ctx, "window.location.href = 'https://www.messenger.com'")

	// Add padding after page loads
	go func() {
		time.Sleep(2 * time.Second)
		runtime.WindowExecJS(ctx, `
			(function() {
				const style = document.createElement('style');
				style.textContent = 'body { padding: 8px !important; background: #1c1e21 !important; box-sizing: border-box !important; }';
				document.head.appendChild(style);
			})();
		`)
	}()
}
