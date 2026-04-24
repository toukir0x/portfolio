// src/components/Projects.jsx
import { useState } from 'react';
import { useApi }   from '../hooks/useApi';
import { api }      from '../utils/api';

const ACCENT_COLORS = [
  '#5eead4','#818cf8','#fb923c','#f472b6','#34d399','#60a5fa',
];

export default function Projects() {
  const { data: projects, loading, error } = useApi(api.getProjects);
  const [filter, setFilter] = useState('all');

  const allTags = projects
    ? ['all', ...new Set(projects.flatMap(p => p.tags))]
    : ['all'];

  const visible = !projects ? [] :
    filter === 'all' ? projects :
    projects.filter(p => p.tags.includes(filter));

  return (
    <div>
      <div className="container">
        <p className="section-label">What I've built</p>
        <h2 className="section-title">Projects</h2>

        {/* Filter pills */}
        {projects && (
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8, marginBottom: 48 }}>
            {allTags.map(tag => (
              <button key={tag} onClick={() => setFilter(tag)} style={{
                padding: '6px 16px', borderRadius: 20, cursor: 'pointer',
                fontSize: 13, fontFamily: 'var(--font-body)',
                background: filter === tag ? 'var(--accent)' : 'transparent',
                color: filter === tag ? '#06080f' : 'var(--muted)',
                border: `1px solid ${filter === tag ? 'var(--accent)' : 'var(--border-hover)'}`,
                transition: 'all 0.2s',
              }}>{tag === 'all' ? 'All' : tag}</button>
            ))}
          </div>
        )}

        {loading && (
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit,minmax(300px,1fr))', gap: 24 }}>
            {[1,2,3].map(i => (
              <div key={i} className="skeleton" style={{ height: 260, borderRadius: 20 }} />
            ))}
          </div>
        )}

        {error && (
          <p style={{ color: 'var(--accent3)' }}>Could not load projects. Is the PHP server running?</p>
        )}

        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit,minmax(300px,1fr))', gap: 24 }}>
          {visible.map((proj, i) => (
            <ProjectCard key={proj.id} project={proj} color={ACCENT_COLORS[i % ACCENT_COLORS.length]} delay={i * 0.06} />
          ))}
        </div>
      </div>
    </div>
  );
}

function ProjectCard({ project, color, delay }) {
  return (
    <article className="card fade-up" style={{
      padding: 0, overflow: 'hidden',
      animationDelay: `${delay}s`,
      display: 'flex', flexDirection: 'column',
    }}>
      {/* Color bar */}
      <div style={{ height: 3, background: color }} />

      <div style={{ padding: '24px 24px 20px', flex: 1, display: 'flex', flexDirection: 'column' }}>
        {/* Header */}
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', marginBottom: 12 }}>
          <h3 style={{ fontFamily: 'var(--font-body)', fontSize: 17, fontWeight: 600, color: 'var(--text)' }}>
            {project.title}
          </h3>
          {project.featured === 1 && (
            <span style={{
              fontSize: 10, padding: '2px 8px', borderRadius: 10,
              background: `${color}18`, color, border: `1px solid ${color}40`,
              fontWeight: 600, letterSpacing: 1, textTransform: 'uppercase',
            }}>Featured</span>
          )}
        </div>

        <p style={{ fontSize: 14, color: 'var(--muted)', lineHeight: 1.7, flex: 1, marginBottom: 20 }}>
          {project.description}
        </p>

        {/* Tags */}
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: 6, marginBottom: 20 }}>
          {project.tags?.map(tag => (
            <span key={tag} className="tag">{tag}</span>
          ))}
        </div>

        {/* Links */}
        <div style={{ display: 'flex', gap: 14 }}>
          {project.live_url && project.live_url !== '#' && (
            <a href={project.live_url} target="_blank" rel="noreferrer"
              style={{ fontSize: 13, color: color, borderBottom: `1px solid ${color}60`, paddingBottom: 1 }}>
              Live Demo ↗
            </a>
          )}
          {project.github_url && (
            <a href={project.github_url} target="_blank" rel="noreferrer"
              style={{ fontSize: 13, color: 'var(--muted)', borderBottom: '1px solid var(--faint)', paddingBottom: 1 }}>
              GitHub ↗
            </a>
          )}
        </div>
      </div>
    </article>
  );
}
