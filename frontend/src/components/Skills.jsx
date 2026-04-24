// src/components/Skills.jsx
import { useApi } from '../hooks/useApi';
import { api }   from '../utils/api';

export default function Skills() {
  const { data: categories, loading, error } = useApi(api.getSkills);

  return (
    <div style={{ background: 'var(--bg-subtle)', paddingTop: 30 }}>
      <div className="container">
        <p className="section-label ">What I know</p>
        <h2 className="section-title">Technical Skills</h2>
        <p style={{ color: 'var(--muted)', maxWidth: 520, marginBottom: 52 }}>
          A toolkit built through projects, coursework, and hands-on internship experience.
        </p>

        {loading && (
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit,minmax(220px,1fr))', gap: 20 }}>
            {[1,2,3,4].map(i => (
              <div key={i} className="skeleton" style={{ height: 160, borderRadius: 20 }} />
            ))}
          </div>
        )}

        {error && (
          <p style={{ color: 'var(--accent3)' }}>Could not load skills. Is the PHP server running?</p>
        )}

        {categories && (
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit,minmax(220px,1fr))', gap: 20 }}>
            {categories.map((cat, ci) => (
              <div key={cat.id} className="card fade-up" style={{
                padding: '24px 22px',
                animationDelay: `${ci * 0.08}s`,
              }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 18 }}>
                  <span style={{ fontSize: 18 }}>{cat.icon}</span>
                  <p style={{
                    fontSize: 11, fontWeight: 600, letterSpacing: 2,
                    textTransform: 'uppercase', color: 'var(--accent)',
                  }}>{cat.name}</p>
                </div>

                <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                  {cat.skills?.map(skill => (
                    <div key={skill.id}>
                      <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 5 }}>
                        <span style={{ fontSize: 13, color: 'var(--text)' }}>{skill.name}</span>
                        <span style={{ fontSize: 11, color: 'var(--muted)' }}>{skill.level}%</span>
                      </div>
                      <div style={{
                        height: 3, borderRadius: 2,
                        background: 'rgba(255,255,255,0.06)',
                        overflow: 'hidden',
                      }}>
                        <div style={{
                          height: '100%',
                          width: `${skill.level}%`,
                          borderRadius: 2,
                          background: 'linear-gradient(90deg, var(--accent), var(--accent2))',
                          transition: 'width 0.8s ease',
                        }} />
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}
