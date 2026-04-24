// src/components/Navbar.jsx
import { useState, useEffect } from 'react';
import { useApi } from '../hooks/useApi';
import { api }   from '../utils/api';

const LINKS = [
  { label: 'Home',       href: '#home' },
  { label: 'Skills',     href: '#skills' },
  { label: 'Projects',   href: '#projects' },
  { label: 'Experience', href: '#experience' },
  { label: 'Contact',    href: '#contact' },
];

export default function Navbar({ active }) {
  const [scrolled, setScrolled] = useState(false);
  const [open,     setOpen]     = useState(false);
  const { data: profile } = useApi(api.getProfile);

  useEffect(() => {
    const fn = () => setScrolled(window.scrollY > 50);
    window.addEventListener('scroll', fn);
    return () => window.removeEventListener('scroll', fn);
  }, []);

  return (
    <nav style={{
      position: 'fixed', top: 0, left: 0, right: 0, zIndex: 200,
      padding: '0 5%',
      background: scrolled ? 'rgba(6,8,15,0.92)' : 'transparent',
      backdropFilter: scrolled ? 'blur(14px)' : 'none',
      borderBottom: scrolled ? '1px solid rgba(255,255,255,0.05)' : 'none',
      transition: 'all 0.3s',
    }}>
      <div className="container" style={{
        display: 'flex', alignItems: 'center',
        justifyContent: 'space-between', height: 68, padding: 0,
      }}>
        {/* Logo */}
        <a href="#home" style={{
          fontFamily: 'var(--font-head)', fontSize: 22,
          background: 'linear-gradient(90deg, var(--accent), var(--accent2))',
          WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent',
        }}>
          {profile?.name?.split(' ').slice(-1)[0] ?? 'Toukir'}
        </a>

        {/* Desktop links */}
        <div style={{ display: 'flex', gap: 32, alignItems: 'center' }}>
          {LINKS.map(l => (
            <a key={l.label} href={l.href} style={{
              fontSize: 14,
              color: active === l.label.toLowerCase() ? 'var(--accent)' : 'var(--muted)',
              fontWeight: active === l.label.toLowerCase() ? 500 : 400,
              transition: 'color 0.2s',
            }}>{l.label}</a>
          ))}
          <a href="#contact" className="btn btn-primary" style={{ padding: '8px 20px', fontSize: 13 }}>
            Hire Me
          </a>
        </div>
      </div>
    </nav>
  );
}
