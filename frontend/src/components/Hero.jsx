// src/components/Hero.jsx
import { useApi } from "../hooks/useApi";
import { api } from "../utils/api";
import  pic  from "../assets/toukir_pro.png";

export default function Hero() {
  const { data: profile, loading } = useApi(api.getProfile);

  return (
    <div
      style={{
        minHeight: "100vh",
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
        padding: "100px 5% 60px",
        background:
          "radial-gradient(ellipse 80% 50% at 50% -10%, rgba(94,234,212,0.08) 0%, transparent 60%)",
      }}
    >
      <div
        className="container fade-up"
        style={{ textAlign: "center", maxWidth: 780 }}
      >
        {/* Avatar */}
        <div
          style={{
            width: 288,
            height: 300,
            borderRadius: "50%",
            background:
              "linear-gradient(135deg, var(--accent), var(--accent2))",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            margin: "0 auto 32px",
            fontSize: 150,
            fontWeight: 700,
            color: "#06080f",
            boxShadow: "0 0 0 6px rgba(94,234,212,0.12)",
          }}
        >
          <img
            style={{ width: 288, height: 300, borderRadius: "50%" }}
            src={pic}
            alt="TA"
          />
        </div>

        <p className="section-label">Available for opportunities</p>

        <h1
          style={{
            fontSize: "clamp(42px, 8vw, 80px)",
            fontFamily: "var(--font-head)",
            fontWeight: 400,
            color: "var(--text)",
            marginBottom: 20,
            lineHeight: 1.1,
          }}
        >
          {loading ? (
            <span
              className="skeleton"
              style={{
                display: "block",
                height: 80,
                width: "70%",
                margin: "0 auto",
              }}
            />
          ) : (
            <>{profile?.name ?? "Md Toukir Ahmed"}</>
          )}
        </h1>

        <p
          style={{
            fontSize: 20,
            fontWeight: 300,
            color: "var(--accent)",
            marginBottom: 20,
            fontStyle: "italic",
            fontFamily: "var(--font-head)",
          }}
        >
          {loading ? "..." : (profile?.title ?? "Software Developer")}
        </p>

        <p
          style={{
            fontSize: 17,
            color: "var(--muted)",
            lineHeight: 1.8,
            maxWidth: 580,
            margin: "0 auto 40px",
          }}
        >
          {loading ? (
            <>
              <span
                className="skeleton"
                style={{ display: "block", height: 18, marginBottom: 8 }}
              />
              <span
                className="skeleton"
                style={{
                  display: "block",
                  height: 18,
                  width: "80%",
                  margin: "0 auto",
                }}
              />
            </>
          ) : (
            (profile?.bio ??
            "BSc CSE Graduate. Building modern web applications with React, PHP, and Spring Boot.")
          )}
        </p>

        {/* CTA */}
        <div
          style={{
            display: "flex",
            gap: 14,
            justifyContent: "center",
            flexWrap: "wrap",
          }}
        >
          <a href="#projects" className="btn btn-primary">
            View My Work
          </a>
          <a href="#contact" className="btn btn-ghost">
            Get In Touch
          </a>
        </div>

        {/* Social links */}
        {!loading && profile && (
          <div
            style={{
              display: "flex",
              gap: 28,
              justifyContent: "center",
              marginTop: 48,
            }}
          >
            {[
              { label: "GitHub", href: profile.github },
              { label: "LinkedIn", href: profile.linkedin },
              { label: profile.email, href: `mailto:${profile.email}` },
            ]
              .filter((s) => s.href)
              .map((s) => (
                <a
                  key={s.label}
                  href={s.href}
                  target="_blank"
                  rel="noreferrer"
                  style={{
                    fontSize: 13,
                    color: "var(--faint)",
                    borderBottom: "1px solid var(--faint)",
                    paddingBottom: 2,
                    transition: "color 0.2s, border-color 0.2s",
                  }}
                  onMouseEnter={(e) => {
                    e.target.style.color = "var(--accent)";
                    e.target.style.borderColor = "var(--accent)";
                  }}
                  onMouseLeave={(e) => {
                    e.target.style.color = "var(--faint)";
                    e.target.style.borderColor = "var(--faint)";
                  }}
                >
                  {s.label}
                </a>
              ))}
          </div>
        )}

        {/* Scroll indicator */}
        <div
          style={{
            marginTop: 64,
            display: "flex",
            flexDirection: "column",
            alignItems: "center",
            gap: 6,
          }}
        >
          <span
            style={{
              fontSize: 11,
              color: "var(--faint)",
              letterSpacing: 2,
              textTransform: "uppercase",
              // color: "linear-gradient(to bottom, var(--faint), blue)",
              animation: "fadeUp 1.5s ease infinite alternate",
            }}
          >
            Scroll
          </span>
          <div
            style={{
              width: 1,
              height: 48,
              background: "linear-gradient(to bottom, var(--faint), blue)",
              animation: "fadeUp 1.5s ease infinite alternate",
            }}
          />
        </div>
      </div>
    </div>
  );
}
