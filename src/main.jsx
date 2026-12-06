import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import Home from './pages/Home.jsx'
import About from './pages/About.jsx'
import Announcements from './pages/Announcements.jsx'
import Calendar from './pages/Calendar.jsx'
import Admin from './pages/admin/Admin.jsx'
import Maintenance from './pages/Maintenance.jsx'
import './index.css'

// Set in .env.production on the prod branch while the site isn't live yet.
const MAINTENANCE = import.meta.env.VITE_MAINTENANCE === 'true'

// The admin page only exists on the real site and on a local dev server, not on
// the dev preview (its API is switched off there too, see wrangler.jsonc).
const ADMIN_HOSTS = ['grusiber.com', 'www.grusiber.com', 'localhost', '127.0.0.1']
const ADMIN = ADMIN_HOSTS.includes(window.location.hostname)

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <BrowserRouter>
      {MAINTENANCE ? (
        <Routes>
          <Route path="*" element={<Maintenance />} />
        </Routes>
      ) : (
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/about" element={<About />} />
          <Route path="/duyurular" element={<Announcements />} />
          <Route path="/takvim" element={<Calendar />} />
          {ADMIN && <Route path="/the-grand-mythical-toad" element={<Admin />} />}
          <Route path="/maintenance" element={<Maintenance />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
      )}
    </BrowserRouter>
  </StrictMode>,
)
