// src/components/Contact.jsx
import { useState }  from 'react';
import { useApi }    from '../hooks/useApi';
import { api }       from '../utils/api';

const INITIAL = { name: '', email: '', subject: '', message: '' };

export default function Contact() {
  const { data: profile } = useApi(api.getProfile);
  const [form,    setForm]    = useState(INITIAL);
  const [status,  setStatus]  = useState('idle'); // idle | loading | success | error
  const [errMsg,  setErrMsg]  = useState('');

  const update = (field) => (e) => setForm(f => ({ ...f, [field]: e.target.value }));

  const handleSubmit = async () => {
    if (!form.name || !form.email || !form.message) {
      setErrMsg('Please fill in name, email, and message.');
      setStatus('error');
      return;
    }
    setStatus('loading');
    setErrMsg('');
    try {
      await api.sendContact(form);
      setStatus('success');
      setForm(INITIAL);
    } catch (e) {
      setErrMsg(e.message || 'Something went wrong. Please try again.');
      setStatus('error');
    }
  };

  const inputStyle = {
    width: '100%', padding: '13px 16px', borderRadius: 10,
    background: 'var(--bg-subtle)', border: '1px solid var(--border)',
    color: 'var(--text)', fontFamily: 'var(--font-body)', fontSize: 14,
    outline: 'none', transition: 'border-color 0.2s',
  };

  return (
    <div>
      <div className="container">
        <p className="section-label">Let's talk</p>
        <h2 className="section-title">Get In Touch</h2>
        <p style={{ color: 'var(--muted)', maxWidth: 520, marginBottom: 60 }}>
          Open to internships, full-time roles, freelance projects, and collaboration.
          Drop a message — I usually respond within 24 hours.
        </p>

        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1.5fr', gap: 48 }}>

          {/* Left – contact info */}
          <div>
            <h3 style={{ fontFamily: 'var(--font-body)', fontWeight: 500, fontSize: 18, marginBottom: 28, color: 'var(--text)' }}>
              Contact Details
            </h3>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
              {[
                { label: 'Email',    val: profile?.email,    href: `mailto:${profile?.email}` },
                { label: 'Phone',    val: profile?.phone,    href: `tel:${profile?.phone}` },
                { label: 'LinkedIn', val: 'Connect with me', href: profile?.linkedin },
                { label: 'GitHub',   val: 'View my code',    href: profile?.github },
              ].filter(c => c.val).map(c => (
                <div key={c.label} style={{
                  padding: '16px 18px', borderRadius: 12,
                  background: 'var(--bg-card)', border: '1px solid var(--border)',
                }}>
                  <p style={{ fontSize: 11, color: 'var(--faint)', letterSpacing: 2, textTransform: 'uppercase', marginBottom: 5 }}>
                    {c.label}
                  </p>
                  <a href={c.href} target="_blank" rel="noreferrer"
                    style={{ fontSize: 14, color: 'var(--accent)', wordBreak: 'break-all' }}>
                    {c.val}
                  </a>
                </div>
              ))}
            </div>
          </div>

          {/* Right – form */}
          <div>
            {status === 'success' ? (
              <div style={{
                padding: '40px 32px', borderRadius: 20,
                background: 'rgba(94,234,212,0.06)', border: '1px solid rgba(94,234,212,0.2)',
                textAlign: 'center',
              }}>
                <div style={{ fontSize: 40, marginBottom: 16 }}>✓</div>
                <h3 style={{ fontFamily: 'var(--font-body)', color: 'var(--accent)', marginBottom: 10 }}>
                  Message Sent!
                </h3>
                <p style={{ color: 'var(--muted)', fontSize: 14 }}>
                  Thanks for reaching out. I'll get back to you soon.
                </p>
                <button onClick={() => setStatus('idle')} className="btn btn-ghost"
                  style={{ marginTop: 24 }}>Send Another</button>
              </div>
            ) : (
              <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
                <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 16 }}>
                  <div>
                    <label style={{ fontSize: 12, color: 'var(--muted)', display: 'block', marginBottom: 6 }}>
                      Your Name *
                    </label>
                    <input
                      value={form.name} onChange={update('name')}
                      placeholder="Toukir Ahmed"
                      style={inputStyle}
                      onFocus={e => e.target.style.borderColor = 'var(--accent)'}
                      onBlur={e  => e.target.style.borderColor = 'var(--border)'}
                    />
                  </div>
                  <div>
                    <label style={{ fontSize: 12, color: 'var(--muted)', display: 'block', marginBottom: 6 }}>
                      Email Address *
                    </label>
                    <input
                      type="email" value={form.email} onChange={update('email')}
                      placeholder="you@example.com"
                      style={inputStyle}
                      onFocus={e => e.target.style.borderColor = 'var(--accent)'}
                      onBlur={e  => e.target.style.borderColor = 'var(--border)'}
                    />
                  </div>
                </div>

                <div>
                  <label style={{ fontSize: 12, color: 'var(--muted)', display: 'block', marginBottom: 6 }}>
                    Subject
                  </label>
                  <input
                    value={form.subject} onChange={update('subject')}
                    placeholder="Job opportunity / Project collaboration"
                    style={inputStyle}
                    onFocus={e => e.target.style.borderColor = 'var(--accent)'}
                    onBlur={e  => e.target.style.borderColor = 'var(--border)'}
                  />
                </div>

                <div>
                  <label style={{ fontSize: 12, color: 'var(--muted)', display: 'block', marginBottom: 6 }}>
                    Message *
                  </label>
                  <textarea
                    rows={5} value={form.message} onChange={update('message')}
                    placeholder="Tell me about your project or opportunity..."
                    style={{ ...inputStyle, resize: 'vertical', lineHeight: 1.6 }}
                    onFocus={e => e.target.style.borderColor = 'var(--accent)'}
                    onBlur={e  => e.target.style.borderColor = 'var(--border)'}
                  />
                </div>

                {status === 'error' && (
                  <p style={{ fontSize: 13, color: 'var(--accent3)', padding: '10px 14px', borderRadius: 8, background: 'rgba(251,146,60,0.08)', border: '1px solid rgba(251,146,60,0.2)' }}>
                    {errMsg}
                  </p>
                )}

                <button onClick={handleSubmit} disabled={status === 'loading'} className="btn btn-primary"
                  style={{ alignSelf: 'flex-start', opacity: status === 'loading' ? 0.6 : 1, cursor: status === 'loading' ? 'not-allowed' : 'pointer' }}>
                  {status === 'loading' ? 'Sending...' : 'Send Message →'}
                </button>
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
