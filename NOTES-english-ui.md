# English UI layer (local addition)

`frontend/src/i18n/en.js` adds a runtime English translation for this
Chinese-only app. It is a DOM-level layer (exact dictionary + regex rules +
MutationObserver), so it also translates messages that come from the Go
backend (toasts, dialogs), which a frontend-only i18n could not.

- Default language is English. The **EN / 中** pill (bottom-right) switches
  back to the untouched original UI (persisted in localStorage, applies via
  reload; with `zh` the layer is fully inert).
- Untranslated strings simply stay Chinese — nothing breaks.
- After editing `frontend/src/i18n/en.js`:
  `npm --prefix frontend run build && ./scripts/sync-web.sh && go build -o bin/ipm-server .`
- To remove the layer entirely: delete `frontend/src/i18n/en.js`, remove the
  two `setupEnglish` lines in `frontend/src/main.js`, rebuild.

## Run

    ./bin/ipm-server -config config.json     # http://127.0.0.1:8788/

Go toolchain is installed at `~/sdk/go` (add to PATH for `go run`/`go build`).
