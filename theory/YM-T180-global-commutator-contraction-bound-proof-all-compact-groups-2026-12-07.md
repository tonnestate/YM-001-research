# YM-T180 — Globale Kommutator-Kontraktionsschranke: Beweis für alle kompakten Gruppen (2026-12-07)

Status: Satz 141 BEWIESEN (eigene Herleitung, Refuter 2026-12-07: confirmed, Konfidenz 0.95; unabhängige MC: SU(2) j≤3/2, SU(3)-fund.). Schließt die in T172 als OFFEN geführte Owner-Vermutung Γ_R ≥ (1−1/d²)(1−e^{−sc*/2})² (Korrektur der Rate: c_* unten).

## Setting
G kompakte Lie-Gruppe (Zusammenhang nicht nötig), R über ℂ irreduzible unitäre Darstellung, d = dim R. U, V unabhängig, verteilt wie Brownsche Bewegung auf G zur Zeit s (Heat-Kernel), so dass E[π(U)] = Σ_λ x_λ P_λ für jede Darstellung π = ⊕λ (Isotypen-Projektoren P_λ), x_λ = e^{−s c_λ}, c_λ ≥ 0 Casimir-Eigenwert (c_0 = 0 nur für die triviale Darstellung bei zusammenhängendem G). Γ_R(s) := 1 − E Re χ_R(UVU⁻¹V⁻¹)/d.

## Satz 141 — BEWIESEN
Sei c_* := min{c_λ : λ ≠ 0 kommt in R⊗R̄ vor} und y_* := 1 − e^{−s c_*}. Dann für alle s ≥ 0:
  Γ_R(s) ≥ (1 − 1/d²)·y_*².
Gleichheit genau wenn R⊗R̄ = 1 ⊕ (eine Casimir-Klasse), z.B. SU(2) j=½ (Lemma 120) und SU(N) fundamental (N⊗N̄ = 1⊕adj; MC SU(3) bestätigt). Hat ein nichttrivialer Summand c_λ = 0 (nicht zusammenhängendes G), ist die Schranke trivial (y_*=0), nicht falsch.

*Beweis.*
1. Für feste Matrizen A, B: tr(R(U) A R(U)⁻¹ B) = Σ (R(U)⊗R̄(U))_{(a,d),(b,c)} A_{bc} B_{da}. Mit A = R(V), B = R(V)⁻¹ = R(V)^†: E_U χ_R(UVU⁻¹V⁻¹) = ⟨v, M v⟩, v := vec R(V) ∈ V⊗V̄, ‖v‖² = tr(R(V)R(V)^†) = d, M := E[R(U)⊗R̄(U)] = Σ_λ x_λ P_λ.
2. Da R irreduzibel, ist die triviale Komponente von R⊗R̄ einfach, P_0 = |Ω⟩⟨Ω|, Ω = d^{−1/2}Σ e_a⊗ē_a, ⟨Ω,v⟩ = χ_R(V)/√d ⇒ ‖P_0v‖² = |χ_R(V)|²/d.
3. d − ⟨v,Mv⟩ = Σ_{λ≠0}(1−x_λ)‖P_λv‖² ≥ y_*(d − |χ_R(V)|²/d) (da 1−x_λ ≥ y_* für alle nichttrivialen λ ⊂ R⊗R̄). Insbesondere ist E_Uχ reell.
4. E_V|χ_R(V)|² = E_V χ_{R⊗R̄}(V) = Σ_λ m_λ d_λ x_λ (m_λ Vielfachheiten, Σ m_λ d_λ = d², m_0 = 1) ⇒ 1 − E|χ_R|²/d² = d^{−2}Σ_{λ≠0} m_λ d_λ (1−x_λ) ≥ y_*(d²−1)/d².
5. Γ_R = E_V[d − ⟨v,Mv⟩]/d ≥ y_*·(1 − E|χ_R|²/d²) ≥ (1−1/d²)y_*². ∎

## Folgerungen und Kontrollen
- s→∞: Schranke → 1−1/d² = Lemma 118 (Haar-Grenzwert); scharf im Limes.
- s→0: Schranke ~ (1−1/d²)c_*²s²; exakter Koeffizient (Lemma 119) ist größer (SU(2): Verhältnis (2j+1)²/4).
- U(1)/abelsch: d = 1 ⇒ Schranke 0, konsistent mit Γ ≡ 0.
- Rate c_*: für SU(N), R fundamental, ist c_* der Adjungierten-Casimir; für G₂, R = 7: 7⊗7 = 1⊕7⊕14⊕27 ⇒ c_* = c(7) < c(14) = c(adj). Die Owner-Form mit Adjungierten-Rate ist für G₂ WIDERLEGT durch eigene Daten (results/comm_contraction_2026-12-06.txt, s=1: Vorhersage ≥0.944, gemessen 0.9266±0.0029, ~6σ); korrigierte Rate c(7) konsistent (s=0.3/1/2.5).
- Numerik (EMPIRISCH, results/comm_bound_2026-12-07.txt): SU(2) j = ½…5, s ∈ (0,2]: Γ/Schranke ≥ 1 (=1 nur j=½); Quadratform-Identität Γ = −d⁻¹Σ_{L,L'≥1}T_{LL'}y_Ly_{L'} mit Σ(−T/d) = 1−1/d² bestätigt; Einträge −T_{LL'} haben gemischte Vorzeichen (naiver Beweis scheitert, Satz 141 umgeht das durch Bedingen auf V).
- Grenze: nur unabhängige U, V (U = V ⇒ Γ = 0). Für K1 ist zusätzlich eine gemeinsame Minorisierung (Unabhängigkeit/Unordnung der Holonomien in ν★) nötig — Frage 4 aus T172, OFFEN.
Provenienz: Bausteine Standard (Heat-Kernel-Isotypie, Frobenius-Typ-Mittelung, Magee–Puder für s=∞); keine Quelle für die Schranke gesucht (ungesucht); vermutlich kurze Folgerung der Fourier-Entwicklung im Lévy/Sengupta-Rahmen (einfach gelochter Torus) — kein Neuheitsanspruch. Nächste Probe: Literatursuche Lévy 2010 / Magee–Puder.

## Reproduce
cd compute/ym_barrier && cargo run -q --release --bin comm_bound (rustc stable, 2026-12-07).
