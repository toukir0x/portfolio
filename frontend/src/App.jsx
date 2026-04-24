// src/App.jsx
import { useState, useEffect } from 'react';
import Navbar   from './components/Navbar';
import Hero     from './components/Hero';
import Skills   from './components/Skills';
import Projects from './components/Projects';
import Timeline from './components/Timeline';
import Contact  from './components/Contact';
import Footer   from './components/Footer';
import { api }  from './utils/api';
import './App.css';

export default function App() {
  const [activeSection, setActiveSection] = useState('home');

  // Track page view on mount
  useEffect(() => {
    api.trackView('home').catch(() => {});
  }, []);

  // Highlight nav link based on scroll position
  useEffect(() => {
    const sections = ['home','skills','projects','experience','contact'];
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach(e => {
          if (e.isIntersecting) setActiveSection(e.target.id);
        });
      },
      { rootMargin: '-40% 0px -55% 0px' }
    );
    sections.forEach(id => {
      const el = document.getElementById(id);
      if (el) observer.observe(el);
    });
    return () => observer.disconnect();
  }, []);

  return (
    <div className="app">
      <Navbar active={activeSection} />
      <main>
        <section id="home">    <Hero />       </section>
        <section id="skills">  <Skills />     </section>
        <section id="projects"><Projects />   </section>
        <section id="experience"><Timeline /> </section>
        <section id="contact"> <Contact />    </section>
      </main>
      <Footer />
    </div>
  );
}
