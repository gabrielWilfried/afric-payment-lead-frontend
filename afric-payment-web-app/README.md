# Afric Payment Web App

A modern Vue 3 + TypeScript web application bootstrapped with Vite. It uses Pinia for state management, Vue Router for navigation, Tailwind CSS v4 for styling, and Vitest for unit testing.

## Features
- Vue 3 (Composition API) with TypeScript
- Vite for fast dev/build
- Vue Router (protected and guest routes)
- Pinia stores (`auth`, `transactions`, etc.)
- Tailwind CSS v4 (via `@tailwindcss/vite` + `@theme` tokens)
- ESLint + Prettier
- Vitest + Vue Test Utils

## Tech Stack
- Vue 3, TypeScript
- Vite, @vitejs/plugin-vue, vite-plugin-vue-devtools
- Pinia, Vue Router
- Tailwind CSS v4, PostCSS, Autoprefixer
- ESLint (typescript-eslint, eslint-plugin-vue), Prettier
- Vitest, @vue/test-utils, jsdom

## Prerequisites
- Node.js 20.19+ or 22.12+
- npm 10+

## Getting Started
```bash
# From project root
cd "afric-payment-web-app"

# Install dependencies
npm install

# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

Open the dev server URL printed in the terminal (typically `http://localhost:5173`).

## Project Scripts
- `npm run dev`: Start Vite dev server
- `npm run build`: Type-check and build for production
- `npm run preview`: Preview the production build
- `npm run test:unit`: Run unit tests with Vitest
- `npm run lint`: Lint and auto-fix
- `npm run format`: Format source files with Prettier

## Project Structure
```
src/
  api/               # API facades (mocked in dev)
  assets/            # Global CSS, images, etc.
  components/        # Vue SFC components
  router/            # Vue Router routes & guards
  stores/            # Pinia stores
  index.css          # Tailwind v4 entry with @theme tokens
  main.ts            # App entry
  App.vue            # Root component
```

## Styling (Tailwind v4)
This project uses Tailwind v4 via the Vite plugin. Utilities are available once you import Tailwind in `src/index.css`:
```css
@import "tailwindcss";

@theme {
  --color-primary-50: #eff6ff;
  --color-primary-100: #dbeafe;
  --color-primary-200: #bfdbfe;
  --color-primary-300: #93c5fd;
  --color-primary-400: #60a5fa;
  --color-primary-500: #3b82f6;
  --color-primary-600: #2563eb;
  --color-primary-700: #1d4ed8;
  --color-primary-800: #1e40af;
  --color-primary-900: #1e3a8a;
}
```
Notes:
- In component-scoped styles, add `@reference "tailwindcss";` before using `@apply`.
- Tailwind v4 doesn’t support variant modifiers inside `@apply` (e.g., `focus:`). Use pseudo-selectors in CSS for focus/hover states or inline utilities in templates.

## Linting & Formatting
- ESLint config lives in `eslint.config.ts`.
- Prettier config in `.prettierrc.json`.
- Run `npm run lint` and `npm run format` to keep code consistent.

## Testing
Run unit tests with Vitest:
```bash
npm run test:unit
```
Tests use `@vue/test-utils` and `jsdom` for DOM simulation.

### What’s covered by tests
- Auth store: successful login persistence, failed login error, logout clears state
- Transactions store: fetch success, loading flag toggling, API error path
- Transfer API: response shape, simulated latency, ETA bounds

## Environment & Configuration
- Aliases: `@` → `src/` (see `vite.config.ts`)
- PostCSS: CommonJS config in `postcss.config.cjs`
- TypeScript configs: `tsconfig*.json`

## Error Handling & Notifications
- Centralized Axios instance in `src/api/http.ts` with:
  - Request interceptor: attaches `Authorization` header if a token exists
  - Response interceptor: normalizes errors via `normalizeError(err)` (`src/api/errors.ts`),
    auto-logs out and redirects to `/login` on 401, and surfaces a toast
- Non-blocking toasts via Pinia store `src/stores/notifications.ts` and host `src/components/ToastHost.vue` mounted in `App.vue`
- In feature code, prefer throwing errors and letting the interceptor surface a friendly message. When you need details:
```ts
import { normalizeError } from '@/api/errors'
try {
  // ...
} catch (e) {
  const n = normalizeError(e)
  // custom handling with n.message / n.httpStatus / n.code
}
```

## Design System
- Shared UI utilities in `src/styles/ui.css`:
  - Buttons: `.btn-primary`, `.btn-secondary`, `.btn-ghost`
  - Form fields: `.input`
  - Cards: `.card`, `.card-body`
  - Tables: `.table`, `.th`, `.td`, `.td-right`
- Tailwind v4 theme tokens defined in `src/index.css` under `@theme` provide semantic colors (e.g., `--color-primary-600`).
- In component-scoped styles, add `@reference "tailwindcss";` before using `@apply`.

## Authentication & Routing
- Public routes (e.g., `/login`) use `meta.requiresGuest`.
- Protected routes (e.g., `/dashboard`) use `meta.requiresAuth`.
- A simple global guard in `src/router/index.ts` checks `authStore.isAuthenticated`.

## Troubleshooting
- Vite HMR or stale imports
  - Stop dev server, delete `node_modules/.vite`, then `npm run dev`.
- Tailwind unknown utility (v4)
  - Ensure `src/index.css` imports Tailwind and defines `@theme` tokens if you use semantic colors like `text-primary-700`.
  - In `<style scoped>`, add `@reference "tailwindcss";` before `@apply`.
  - Avoid `@apply` with variants like `focus:`; use pseudo-selectors.
- Windows paths with spaces
  - Rarely, tooling may mis-detect paths. Running from a path without spaces can help if you encounter TypeScript ESLint edge cases.

## License
This project is licensed under the MIT License.

## Contributing
1. Fork the repo
2. Create a feature branch: `git checkout -b feat/your-feature`
3. Commit your changes: `git commit -m "feat: add your feature"`
4. Push branch and open a PR

---
Maintained with ❤️ using Vue 3, Vite, and Tailwind CSS v4.
