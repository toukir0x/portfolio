// src/utils/api.js
// ─────────────────────────────────────────────
//  Central API service — all fetch calls go here
//  Change BASE_URL to your PHP server path
// ─────────────────────────────────────────────

export const BASE_URL = 'http://localhost:8081/portfolio/backend/api';
// Production example:
// export const BASE_URL = 'https://yourdomain.com/backend/api';

async function request(endpoint, options = {}) {
  const url = `${BASE_URL}/${endpoint}`;
  const config = {
    headers: { 'Content-Type': 'application/json' },
    ...options,
  };
  const res = await fetch(url, config);
  const json = await res.json();
  if (!json.success) throw new Error(json.error || 'Request failed');
  return json.data;
}

export const api = {
  getProfile:    ()       => request('profile.php'),
  getSkills:     ()       => request('skills.php'),
  getProjects:   (featured = false) =>
                             request(`projects.php${featured ? '?featured=1' : ''}`),
  getExperience: (type)   => request(`experience.php${type ? `?type=${type}` : ''}`),
  sendContact:   (body)   => request('contact.php', { method: 'POST', body: JSON.stringify(body) }),
  trackView:     (page)   => request('analytics.php', { method: 'POST', body: JSON.stringify({ page }) }),
};
