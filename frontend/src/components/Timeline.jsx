// src/components/Timeline.jsx
import { useApi } from '../hooks/useApi';
import { api }   from '../utils/api';

const TYPE_CONFIG = {
  work:          { label: 'Work',          color: '#5eead4', icon: '💼' },
  education:     { label: 'Education',     color: '#818cf8', icon: '🎓' },
  certification: { label: 'Certification', color: '#fb923c', icon: '📜' },
};

function formatDate(dateStr) {
  if (!dateStr) return '';
  const d = new Date(dateStr);
  return d.toLocaleDateString('en-US', { month: 'short', year: 'numeric' });
}

export default function Timeline() {
  const { data: items, loading, error } = useApi(api.getExperience);

  return (
    <div style={{ background: 'var(--bg-subtle)' }}>
      <div className="container">
        <p className="section-label" style={{ paddingTop:20 }}>My journey</p>
        <h2 className="section-title">Experience & Education</h2>
        <p style={{ color: 'var(--muted)', maxWidth: 520, marginBottom: 60 }}>
          A timeline of my professional experience, academic background, and certifications.
        </p>

        {loading && (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
            {[1,2,3,4].map(i => (
              <div key={i} className="skeleton" style={{ height: 110, borderRadius: 16 }} />
            ))}
          </div>
        )}

        {error && (
          <p style={{ color: 'var(--accent3)' }}>Could not load experience. Is the PHP server running?</p>
        )}

        {items && (
          <div style={{ position: 'relative' }}>
            {/* Vertical line */}
            <div style={{
              position: 'absolute', left: 19, top: 8, bottom: 8,
              width: 1, background: 'var(--border)',
            }} />

            <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
              {items.map((item, i) => {
                const cfg = TYPE_CONFIG[item.type] || TYPE_CONFIG.education;
                return (
                  <div key={item.id} className="fade-up" style={{
                    display: 'flex', gap: 28,
                    animationDelay: `${i * 0.08}s`,
                  }}>
                    {/* Dot */}
                    <div style={{
                      width: 40, height: 40, minWidth: 40,
                      borderRadius: '50%',
                      background: `${cfg.color}18`,
                      border: `1px solid ${cfg.color}40`,
                      display: 'flex', alignItems: 'center', justifyContent: 'center',
                      fontSize: 16, zIndex: 1,
                    }}>{cfg.icon}</div>

                    {/* Card */}
                    <div className="card" style={{
                      flex: 1, padding: '20px 24px',
                      borderLeft: `2px solid ${cfg.color}`,
                    }}>
                      <div style={{ display: 'flex', justifyContent: 'space-between', flexWrap: 'wrap', gap: 8, marginBottom: 8 }}>
                        <div>
                          <h3 style={{
                            fontFamily: 'var(--font-body)', fontWeight: 600,
                            fontSize: 16, color: 'var(--text)', marginBottom: 4,
                          }}>{item.title}</h3>
                          <p style={{ fontSize: 14, color: cfg.color }}>{item.organization}</p>
                        </div>
                        <div style={{ textAlign: 'right' }}>
                          <span style={{
                            fontSize: 12, color: 'var(--muted)',
                            background: 'var(--bg-subtle)',
                            padding: '3px 10px', borderRadius: 20,
                            border: '1px solid var(--border)',
                          }}>
                            {formatDate(item.start_date)}
                            {item.end_date ? ` – ${formatDate(item.end_date)}` : ' – Present'}
                          </span>
                          {item.location && (
                            <p style={{ fontSize: 12, color: 'var(--faint)', marginTop: 6 }}>
                              📍 {item.location}
                            </p>
                          )}
                        </div>
                      </div>
                      {item.description && (
                        <p style={{ fontSize: 14, color: 'var(--muted)', lineHeight: 1.7, marginTop: 8 }}>
                          {item.description}
                        </p>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
