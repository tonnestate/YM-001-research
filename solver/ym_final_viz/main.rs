// YM-FINAL-COMPUTATION physical visualisation (2026-12-10).
// Same reduced Wilson system as T196: S = beta * sum_p (1 - 1/2 tr U_p), d = 4, periodic L^4.
// G = SU(2) (quaternions) or compact U(1) embedded as diag(e^{i th}, e^{-i th}) (so 1/2 tr = cos th): Maxwell control.
// Exact heat bath (SU(2): x0 ~ sqrt(1-x0^2) e^{k x0}; U(1): von Mises by rejection) + 3 overrelaxation sweeps (SU(2)).
// No mass terms. Monte Carlo = EMPIRICAL evidence only. Outputs: data tables + SVG plots in results/ym_final_viz.
use std::fmt::Write as _;
type Q = [f64; 4];
fn qm(a: &Q, b: &Q) -> Q {
    [a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3], a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],
     a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1], a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]]
}
fn qc(a: &Q) -> Q { [a[0], -a[1], -a[2], -a[3]] }
fn qadd(a: &mut Q, b: &Q) { for i in 0..4 { a[i] += b[i]; } }
fn qn(a: &Q) -> f64 { (a[0]*a[0]+a[1]*a[1]+a[2]*a[2]+a[3]*a[3]).sqrt() }
struct Rng(u64);
impl Rng { fn u(&mut self) -> f64 { self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let mut z = self.0;
    z = (z ^ (z >> 30)).wrapping_mul(0xBF58476D1CE4E5B9); z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
    ((z ^ (z >> 31)) >> 11) as f64 / (1u64 << 53) as f64 } }
struct Lat { l: usize, v: usize, u: Vec<Q>, su2: bool, nb: Vec<usize> }
impl Lat {
    fn site(&self, c: [usize; 4]) -> usize { ((c[0]*self.l + c[1])*self.l + c[2])*self.l + c[3] }
    fn coord(&self, s: usize) -> [usize; 4] { let l = self.l; [s/(l*l*l), (s/(l*l))%l, (s/l)%l, s%l] }
    fn sh(&self, s: usize, mu: usize, d: isize) -> usize { self.nb[s*8 + mu*2 + if d > 0 { 0 } else { 1 }] }
    fn sh0(&self, s: usize, mu: usize, d: isize) -> usize { let mut c = self.coord(s); c[mu] = ((c[mu] as isize + d).rem_euclid(self.l as isize)) as usize; self.site(c) }
    fn lk(&self, s: usize, mu: usize) -> &Q { &self.u[s*4+mu] }
    fn staple(&self, s: usize, mu: usize) -> Q {
        let mut a = [0.0; 4]; let sp = self.sh(s, mu, 1);
        for nu in 0..4 { if nu == mu { continue; }
            let sn = self.sh(s, nu, 1); let x = qm(&qm(self.lk(sp, nu), &qc(self.lk(sn, mu))), &qc(self.lk(s, nu))); qadd(&mut a, &x);
            let sm = self.sh(s, nu, -1); let spm = self.sh(sp, nu, -1);
            let y = qm(&qm(&qc(self.lk(spm, nu)), &qc(self.lk(sm, mu))), self.lk(sm, nu)); qadd(&mut a, &y); }
        a
    }
    fn plaq(&self, s: usize, mu: usize, nu: usize) -> Q { // U_mu(x) U_nu(x+mu) U_mu(x+nu)^+ U_nu(x)^+
        let a = qm(self.lk(s, mu), self.lk(self.sh(s, mu, 1), nu)); let b = qm(&a, &qc(self.lk(self.sh(s, nu, 1), mu))); qm(&b, &qc(self.lk(s, nu)))
    }
    fn update(&mut self, beta: f64, r: &mut Rng, or: bool) {
        for s in 0..self.v { for mu in 0..4 {
            let v = self.staple(s, mu); let k = qn(&v); if k < 1e-14 { continue; }
            let vh = [v[0]/k, v[1]/k, v[2]/k, v[3]/k];
            let x: Q = if or { let t = qm(&qc(&vh), &qc(self.lk(s, mu))); qm(&t, &qc(&vh)) } else if self.su2 {
                let kk = beta * k;
                let x0 = loop { let x0 = if kk < 1e-8 { 2.0*r.u()-1.0 } else { 1.0 + (1.0 - r.u()*(1.0 - (-2.0*kk).exp())).ln()/kk };
                    if r.u() <= (1.0 - x0*x0).max(0.0).sqrt() { break x0; } };
                let ct = 2.0*r.u()-1.0; let ph = 2.0*std::f64::consts::PI*r.u(); let st = (1.0-ct*ct).sqrt(); let rr = (1.0-x0*x0).max(0.0).sqrt();
                let xx = [x0, rr*st*ph.cos(), rr*st*ph.sin(), rr*ct]; qm(&xx, &qc(&vh))
            } else {
                let kk = beta * k;
                let ph = loop { let ph = (2.0*r.u()-1.0)*std::f64::consts::PI; if r.u() <= (kk*(ph.cos()-1.0)).exp() { break ph; } };
                qm(&[ph.cos(), 0.0, 0.0, ph.sin()], &qc(&vh))
            };
            let n = qn(&x); self.u[s*4+mu] = [x[0]/n, x[1]/n, x[2]/n, x[3]/n];
        } }
    }
    fn wloop(&self, s: usize, mu: usize, nu: usize, r: usize, t: usize) -> f64 {
        let mut p = [1.0, 0.0, 0.0, 0.0]; let mut c = s;
        for _ in 0..r { p = qm(&p, self.lk(c, mu)); c = self.sh(c, mu, 1); }
        for _ in 0..t { p = qm(&p, self.lk(c, nu)); c = self.sh(c, nu, 1); }
        for _ in 0..r { c = self.sh(c, mu, -1); p = qm(&p, &qc(self.lk(c, mu))); }
        for _ in 0..t { c = self.sh(c, nu, -1); p = qm(&p, &qc(self.lk(c, nu))); }
        p[0]
    }
}
struct Run { name: String, su2: bool, beta: f64, l: usize, sweeps: usize, seed: u64 }
struct Res { name: String, su2: bool, beta: f64, l: usize, es: Vec<f64>, et: Vec<f64>, cm: Vec<f64>, ot: Vec<Vec<f64>>, ox: Vec<Vec<f64>>, w: Vec<[f64; 9]>, snap: Vec<f64>, snapc: Vec<f64>, pr: Vec<Vec<f64>>, pi: Vec<Vec<f64>> }
fn simulate(run: &Run) -> Res {
    let l = run.l; let v = l*l*l*l; let mut r = Rng(run.seed);
    let mut lat = Lat { l, v, u: vec![[1.0, 0.0, 0.0, 0.0]; v*4], su2: run.su2, nb: vec![] };
    let mut nb = vec![0; v*8]; for s in 0..v { for mu in 0..4 { nb[s*8+mu*2] = lat.sh0(s, mu, 1); nb[s*8+mu*2+1] = lat.sh0(s, mu, -1); } } lat.nb = nb;
    let nor = if run.su2 && run.beta > 0.5 { 3 } else { 0 };
    for _ in 0..300 { lat.update(run.beta, &mut r, false); for _ in 0..nor { lat.update(run.beta, &mut r, true); } }
    let mut res = Res { name: run.name.clone(), su2: run.su2, beta: run.beta, l, es: vec![], et: vec![], cm: vec![], ot: vec![], ox: vec![], w: vec![], snap: vec![], snapc: vec![], pr: vec![], pi: vec![] };
    for sw in 0..run.sweeps {
        lat.update(run.beta, &mut r, false); for _ in 0..nor { lat.update(run.beta, &mut r, true); }
        let (mut es, mut et, mut cm) = (0.0, 0.0, 0.0); let mut ot = vec![0.0; l]; let mut ox = vec![0.0; l]; let mut pr = vec![0.0; l]; let mut pi = vec![0.0; l];
        let kp = 2.0*std::f64::consts::PI/l as f64; let cosop = std::env::var("YM_U1_COS").is_ok();
        for s in 0..v { let c = lat.coord(s); let mut p = [[0.0f64; 4]; 6]; let mut k = 0;
            for mu in 0..4 { for nu in mu+1..4 { p[k] = lat.plaq(s, mu, nu); let a = 1.0 - p[k][0];
                if mu == 0 { et += a; } else { es += a; ot[c[0]] += p[k][0]; }
                if mu == 1 && nu == 2 { let o = if run.su2 || cosop { p[k][0] } else { p[k][3] }; let ph = kp*c[1] as f64; pr[c[0]] += o*ph.cos(); pi[c[0]] += o*ph.sin(); }
                if mu != 3 && nu != 3 { ox[c[3]] += p[k][0]; }
                k += 1; } }
            // planes order: 01,02,03,12,13,23 ; disjoint pairs (01,23),(02,13),(03,12); |[P,R]| ~ |vecP x vecR| (gauge invariant)
            for (a, b) in [(0usize, 5usize), (1, 4), (2, 3)] { let (x, y) = (&p[a], &p[b]);
                let cr = [x[2]*y[3]-x[3]*y[2], x[3]*y[1]-x[1]*y[3], x[1]*y[2]-x[2]*y[1]]; cm += (cr[0]*cr[0]+cr[1]*cr[1]+cr[2]*cr[2]).sqrt(); }
            if sw + 1 == run.sweeps && c[0] == 0 && c[1] == 0 { let mut d = 0.0; for q in &p { d += 1.0 - q[0]; } res.snap.push(d / 6.0);
                let mut e = 0.0; for (a, b) in [(0usize, 5usize), (1, 4), (2, 3)] { let (x, y) = (&p[a], &p[b]);
                    let cr = [x[2]*y[3]-x[3]*y[2], x[3]*y[1]-x[1]*y[3], x[1]*y[2]-x[2]*y[1]]; e += (cr[0]*cr[0]+cr[1]*cr[1]+cr[2]*cr[2]).sqrt(); } res.snapc.push(e / 3.0); }
        }
        let nv = v as f64; res.es.push(es / (3.0*nv)); res.et.push(et / (3.0*nv)); res.cm.push(cm / (3.0*nv)); res.ot.push(ot); res.ox.push(ox); res.pr.push(pr); res.pi.push(pi);
        if sw % 10 == 0 { let mut w = [0.0; 9]; let mut n = 0.0;
            for s in (0..v).step_by(3) { for mu in 0..4 { for nu in 0..4 { if mu == nu { continue; }
                for rr in 1..4 { for tt in 1..4 { w[(rr-1)*3+tt-1] += lat.wloop(s, mu, nu, rr, tt); } } } } n += 12.0; }
            for x in w.iter_mut() { *x /= n; } res.w.push(w); }
    }
    res
}
fn mean(x: &[f64]) -> f64 { x.iter().sum::<f64>() / x.len() as f64 }
/// jackknife over nb blocks of f(indices-subset-mean-function)
fn jack<F: Fn(&[usize]) -> f64>(n: usize, nb: usize, f: F) -> (f64, f64) {
    let bs = n / nb; let all: Vec<usize> = (0..bs*nb).collect(); let full = f(&all);
    let mut js = vec![]; for b in 0..nb { let idx: Vec<usize> = all.iter().cloned().filter(|i| i / bs != b).collect(); js.push(f(&idx)); }
    let m = mean(&js); let var = js.iter().map(|x| (x-m)*(x-m)).sum::<f64>() * (nb as f64 - 1.0) / nb as f64; (full, var.sqrt())
}
fn corr(o: &[Vec<f64>], idx: &[usize], dt: usize) -> f64 {
    let l = o[0].len(); let n = idx.len() as f64; let mut m = 0.0; for &i in idx { m += mean(&o[i]); } m /= n;
    let mut c = 0.0; for &i in idx { for t in 0..l { c += (o[i][t]-m) * (o[i][(t+dt)%l]-m); } } c / (n * l as f64)
}
fn svg_lines(path: &str, title: &str, xl: &str, yl: &str, logy: bool, series: &[(String, Vec<(f64, f64, f64)>)], bands: &[(String, f64, f64)]) {
    let (w, h, m) = (760.0, 480.0, 70.0); let mut pts: Vec<(f64, f64)> = vec![];
    for (_, s) in series { for &(x, y, e) in s { if !logy || y - e > 0.0 { pts.push((x, y - e)); } pts.push((x, y + e)); } }
    for (_, a, b) in bands { pts.push((0.0, *a)); pts.push((0.0, *b)); }
    let tf = |y: f64| if logy { y.max(1e-12).log10() } else { y };
    let (x0, x1) = pts.iter().fold((f64::MAX, f64::MIN), |a, p| (a.0.min(p.0), a.1.max(p.0)));
    let (y0, y1) = pts.iter().fold((f64::MAX, f64::MIN), |a, p| (a.0.min(tf(p.1)), a.1.max(tf(p.1))));
    let (x1, y1) = (if x1 > x0 { x1 } else { x0 + 1.0 }, if y1 > y0 { y1 } else { y0 + 1.0 });
    let px = |x: f64| m + (x - x0) / (x1 - x0) * (w - 2.0*m); let py = |y: f64| h - m - (tf(y) - y0) / (y1 - y0) * (h - 2.0*m);
    let cols = ["#1f77b4", "#d62728", "#2ca02c", "#9467bd", "#ff7f0e", "#8c564b", "#17becf", "#7f7f7f"];
    let mut s = String::new();
    let _ = write!(s, "<svg xmlns='http://www.w3.org/2000/svg' width='{w}' height='{h}' font-family='sans-serif' font-size='12'><rect width='100%' height='100%' fill='white'/>");
    let _ = write!(s, "<text x='{}' y='22' text-anchor='middle' font-size='14'>{title}</text><text x='{}' y='{}' text-anchor='middle'>{xl}</text><text x='16' y='{}' transform='rotate(-90 16 {})' text-anchor='middle'>{yl}{}</text>", w/2.0, w/2.0, h-20.0, h/2.0, h/2.0, if logy { " (log10)" } else { "" });
    let _ = write!(s, "<rect x='{m}' y='{m}' width='{}' height='{}' fill='none' stroke='black'/>", w-2.0*m, h-2.0*m);
    for i in 0..=4 { let fx = x0 + (x1-x0)*i as f64/4.0; let fy = y0 + (y1-y0)*i as f64/4.0;
        let _ = write!(s, "<text x='{}' y='{}' text-anchor='middle'>{:.3}</text>", px(fx), h-m+16.0, fx);
        let yy = h - m - (fy - y0)/(y1 - y0)*(h - 2.0*m); let _ = write!(s, "<text x='{}' y='{}' text-anchor='end'>{:.3}</text>", m-4.0, yy+4.0, fy); }
    for (k, (lab, a, b)) in bands.iter().enumerate() { let _ = write!(s, "<rect x='{m}' y='{}' width='{}' height='{}' fill='#2ca02c' opacity='0.18'/><text x='{}' y='{}' fill='#2ca02c'>{lab}</text>", py(*b), w-2.0*m, (py(*a)-py(*b)).abs().max(1.0), m+6.0, py(*b)+14.0+14.0*k as f64); }
    for (k, (lab, ser)) in series.iter().enumerate() { let c = cols[k % cols.len()]; let mut d = String::new();
        for (j, &(x, y, e)) in ser.iter().enumerate() { let _ = write!(d, "{}{:.1},{:.1}", if j == 0 { "M" } else { " L" }, px(x), py(y));
            let lo = if logy { (y - e).max(y*1e-3) } else { y - e };
            let _ = write!(s, "<line x1='{0:.1}' x2='{0:.1}' y1='{1:.1}' y2='{2:.1}' stroke='{c}'/><circle cx='{0:.1}' cy='{3:.1}' r='3' fill='{c}'/>", px(x), py(lo), py(y+e), py(y)); }
        let _ = write!(s, "<path d='{d}' fill='none' stroke='{c}'/><text x='{}' y='{}' fill='{c}'>{lab}</text>", w-m-230.0, m+16.0+15.0*k as f64); }
    s.push_str("</svg>"); std::fs::write(path, s).unwrap();
}
fn svg_heat(path: &str, title: &str, l: usize, d: &[f64]) {
    let c = 36.0; let (mx, mn) = d.iter().fold((f64::MIN, f64::MAX), |a, &x| (a.0.max(x), a.1.min(x)));
    let mut s = String::new(); let w = c*l as f64 + 140.0;
    let _ = write!(s, "<svg xmlns='http://www.w3.org/2000/svg' width='{w}' height='{}' font-family='sans-serif' font-size='12'><rect width='100%' height='100%' fill='white'/><text x='10' y='20'>{title}</text>", c*l as f64 + 60.0);
    for i in 0..l { for j in 0..l { let v = (d[i*l+j]-mn)/(mx-mn).max(1e-12); let r = (255.0*v) as u8; let b = (255.0*(1.0-v)) as u8;
        let _ = write!(s, "<rect x='{}' y='{}' width='{c}' height='{c}' fill='rgb({r},60,{b})'/>", 10.0 + c*j as f64, 35.0 + c*i as f64); } }
    let _ = write!(s, "<text x='{}' y='50'>max {:.3}</text><text x='{}' y='70'>min {:.3}</text><text x='{}' y='90'>rows: z, cols: x</text><text x='{}' y='110'>(t = y = 0)</text></svg>", c*l as f64+20.0, mx, c*l as f64+20.0, mn, c*l as f64+20.0, c*l as f64+20.0);
    std::fs::write(path, s).unwrap();
}
fn main() {
    let out = std::env::args().nth(1).unwrap_or("results/ym_final_viz".into()); std::fs::create_dir_all(&out).unwrap();
    let sw: usize = std::env::args().nth(2).map(|s| s.parse().unwrap()).unwrap_or(4000);
    let mode = std::env::args().nth(3).unwrap_or("main".into());
    let mut runs = vec![];
    if mode == "control" { for (i, &l) in [6usize, 8, 10, 12].iter().enumerate() {
        runs.push(Run { name: format!("SU2_b2.4_L{l}"), su2: true, beta: 2.4, l, sweeps: sw, seed: 91 + i as u64 });
        runs.push(Run { name: format!("U1_b1.5_L{l}"), su2: false, beta: 1.5, l, sweeps: sw, seed: 191 + i as u64 }); }
        let res: Vec<Res> = std::thread::scope(|sc| { let hs: Vec<_> = runs.iter().map(|r| sc.spawn(move || simulate(r))).collect(); hs.into_iter().map(|h| h.join().unwrap()).collect() });
        let nb = 20; let mut tab = String::from("# Maxwell control: lowest-momentum p=2pi/L transverse channel. U(1): O=sum sin(th_12) e^{ipx_1} (B_3, single photon); SU(2): O=sum 1/2tr P_12 e^{ipx_1}. EMPIRICAL.\nrun | L | free-photon prediction 2 sin(pi/L) | a*E_eff(t)=ln C(t)/C(t+1)\n");
        let mut ser = vec![];
        for r in &res { let n = r.pr.len(); let l = r.l;
            let cc = |ix: &[usize], dt: usize| -> f64 { let mut m = (0.0, 0.0); for &i in ix { m.0 += mean(&r.pr[i]); m.1 += mean(&r.pi[i]); } let nn = ix.len() as f64; m.0 /= nn; m.1 /= nn;
                let mut c = 0.0; for &i in ix { for t in 0..l { let t2 = (t+dt)%l; c += (r.pr[i][t]-m.0)*(r.pr[i][t2]-m.0) + (r.pi[i][t]-m.1)*(r.pi[i][t2]-m.1); } } c/(nn*l as f64) };
            let mut line = format!("{} | {l} | {:.4} |", r.name, 2.0*(std::f64::consts::PI/l as f64).sin()); let mut pts = vec![];
            for dt in 0..l/2 { let (m, e) = jack(n, nb, |ix| { let a = cc(ix, dt); let b = cc(ix, dt+1); if a > 0.0 && b > 0.0 { (a/b).ln() } else { f64::NAN } });
                let (cb, cbe) = jack(n, nb, |ix| cc(ix, dt+1));
                if m.is_finite() && e.is_finite() && cb > 2.0*cbe { line += &format!(" {dt}:{m:.3}({e:.3})"); pts.push((dt as f64, m, e)); } else { line += &format!(" {dt}:noise"); } }
            tab += &line; tab += "\n"; ser.push((format!("{} L={l}", if r.su2 { "SU2 b=2.4" } else { "U1 b=1.5" }), pts)); }
        std::fs::write(format!("{out}/maxwell_control{}.txt", if std::env::var("YM_U1_COS").is_ok() { "_cos" } else { "" }), &tab).unwrap(); print!("{tab}");
        svg_lines(&format!("{out}/maxwell_control_meff{}.svg", if std::env::var("YM_U1_COS").is_ok() { "_cos" } else { "" }), "Lowest-momentum transverse channel: U(1) photon E->0 as L grows vs SU(2) (EMPIRICAL)", "t/a", "a*E_eff", false, &ser, &[]);
        return; }
    for (i, &b) in [0.05f64, 1.0, 1.8, 2.2, 2.4, 2.5].iter().enumerate() { runs.push(Run { name: format!("SU2_b{b}_L8"), su2: true, beta: b, l: 8, sweeps: sw, seed: 11 + i as u64 }); }
    for (i, &l) in [6usize, 10].iter().enumerate() { runs.push(Run { name: format!("SU2_b2.4_L{l}"), su2: true, beta: 2.4, l, sweeps: sw, seed: 31 + i as u64 }); }
    for (i, &b) in [0.05f64, 0.8, 1.5].iter().enumerate() { runs.push(Run { name: format!("U1_b{b}_L8"), su2: false, beta: b, l: 8, sweeps: sw, seed: 51 + i as u64 }); }
    for (i, &l) in [6usize, 10].iter().enumerate() { runs.push(Run { name: format!("U1_b1.5_L{l}"), su2: false, beta: 1.5, l, sweeps: sw, seed: 71 + i as u64 }); }
    let t0 = std::time::Instant::now();
    let res: Vec<Res> = std::thread::scope(|sc| { let hs: Vec<_> = runs.iter().map(|r| sc.spawn(move || simulate(r))).collect(); hs.into_iter().map(|h| h.join().unwrap()).collect() });
    let mut tab = String::new(); let nb = 20;
    let _ = writeln!(tab, "# YM-FINAL-COMPUTATION visualisation data. sweeps={sw} per run (after 300 thermalisation), jackknife nb={nb}. EMPIRICAL (Monte Carlo).\n# wall time {:.1}s", t0.elapsed().as_secs_f64());
    let _ = writeln!(tab, "run | beta | L | s_B=<1-1/2trP>_spatial | s_E=<..>_temporal | |[P,P']| commutator | chi(2,2) Creutz | a*m_eff(t=0..), temporal | a*m_eff(r), spatial");
    let mut meff_t = vec![]; let mut corr_t = vec![]; let mut corr_x = vec![]; let mut eb = vec![]; let mut com = vec![];
    for r in &res {
        let n = r.es.len(); let (sb, sbe) = jack(n, nb, |ix| ix.iter().map(|&i| r.es[i]).sum::<f64>()/ix.len() as f64);
        let (se, see) = jack(n, nb, |ix| ix.iter().map(|&i| r.et[i]).sum::<f64>()/ix.len() as f64);
        let (cm, cme) = jack(n, nb, |ix| ix.iter().map(|&i| r.cm[i]).sum::<f64>()/ix.len() as f64);
        let nw = r.w.len(); let wm = |ix: &[usize], k: usize| ix.iter().map(|&i| r.w[i][k]).sum::<f64>()/ix.len() as f64;
        let (chi, chie) = jack(nw, nb.min(nw), |ix| { let w11 = wm(ix, 0); let w12 = (wm(ix, 1)+wm(ix, 3))/2.0; let w22 = wm(ix, 4); -(w22*w11/(w12*w12)).ln() });
        let mut mt = String::new(); let mut ms = String::new(); let mut sm = vec![]; let mut ct = vec![]; let mut cx = vec![];
        for (o, buf, cv, isspace) in [(&r.ot, &mut mt, &mut ct, false), (&r.ox, &mut ms, &mut cx, true)] {
            for dt in 0..=r.l/2 { let (c, e) = jack(n, nb, |ix| corr(o, ix, dt)); cv.push((dt as f64, c, e)); }
            for dt in 0..r.l/2 { let (m, e) = jack(n, nb, |ix| { let a = corr(o, ix, dt); let b = corr(o, ix, dt+1); if a > 0.0 && b > 0.0 { (a/b).ln() } else { f64::NAN } });
                if m.is_finite() && e.is_finite() && cv[dt+1].1 > 2.0*cv[dt+1].2 { let _ = write!(buf, " {dt}:{m:.3}({e:.3})"); if !isspace { sm.push((dt as f64, m, e)); } } else { let _ = write!(buf, " {dt}:noise"); } }
        }
        let _ = writeln!(tab, "{} | {} | {} | {sb:.5}({sbe:.5}) | {se:.5}({see:.5}) | {cm:.5}({cme:.5}) | {chi:.4}({chie:.4}) |{mt} |{ms}", r.name, r.beta, r.l);
        let lab = format!("{} b={} L={}", if r.su2 { "SU2" } else { "U1" }, r.beta, r.l);
        if !sm.is_empty() { meff_t.push((lab.clone(), sm)); }
        let c0 = ct[0].1; corr_t.push((lab.clone(), ct.iter().map(|&(x, c, e)| (x, c/c0, e/c0)).collect::<Vec<_>>()));
        let c0 = cx[0].1; corr_x.push((lab.clone(), cx.iter().map(|&(x, c, e)| (x, c/c0, e/c0)).collect::<Vec<_>>()));
        if r.l == 8 { eb.push((r.su2, r.beta, sb, sbe, se, see)); com.push((r.su2, r.beta, cm, cme)); }
        if r.name == "SU2_b2.4_L8" { svg_heat(&format!("{out}/snapshot_action_density_SU2_b2.4.svg"), "SU(2) b=2.4 L=8: action density (1/6)sum(1-1/2trP), one config", r.l, &r.snap);
            svg_heat(&format!("{out}/snapshot_commutator_SU2_b2.4.svg"), "SU(2) b=2.4 L=8: |[P,P']| non-abelian density, same config", r.l, &r.snapc); }
        if r.name == "U1_b1.5_L8" { svg_heat(&format!("{out}/snapshot_action_density_U1_b1.5.svg"), "U(1) b=1.5 L=8 (Coulomb/Maxwell): action density, one config", r.l, &r.snap); }
    }
    std::fs::write(format!("{out}/data.txt"), &tab).unwrap(); print!("{tab}");
    let sel = |su: bool| -> Vec<(String, Vec<(f64, f64, f64)>)> { vec![
        (format!("{} magnetic (spatial)", if su { "SU2" } else { "U1" }), eb.iter().filter(|e| e.0 == su).map(|e| (e.1, e.2, e.3)).collect()),
        (format!("{} electric (temporal)", if su { "SU2" } else { "U1" }), eb.iter().filter(|e| e.0 == su).map(|e| (e.1, e.4, e.5)).collect())] };
    let mut s = sel(true); s.extend(sel(false));
    svg_lines(&format!("{out}/energy_density_vs_beta.svg"), "Gauge-invariant action density <1-1/2 tr P>, L=8", "beta", "density", false, &s, &[]);
    svg_lines(&format!("{out}/nonabelian_commutator_vs_beta.svg"), "Non-abelian self-interaction |[P_munu,P_rhosigma]| (U(1) = 0 identically)", "beta", "commutator density", false,
        &[("SU2".into(), com.iter().filter(|c| c.0).map(|c| (c.1, c.2, c.3)).collect()), ("U1".into(), com.iter().filter(|c| !c.0).map(|c| (c.1, c.2, c.3)).collect())], &[]);
    svg_lines(&format!("{out}/corr_temporal.svg"), "Connected temporal correlator C(t)/C(0), 0++ plaquette slice", "t/a", "C(t)/C(0)", true, &corr_t, &[]);
    svg_lines(&format!("{out}/corr_spatial.svg"), "Connected spatial correlator C(r)/C(0)", "r/a", "C(r)/C(0)", true, &corr_x, &[]);
    let cert: Vec<(f64, f64, f64)> = [0.01f64, 0.02, 0.03, 0.04, 0.05, 0.055].iter().map(|&b| (b, (1.0/(18.0*b)).ln(), 0.0)).collect();
    let mc: Vec<(f64, f64, f64)> = res.iter().filter(|r| r.su2 && r.l == 8).filter_map(|r| meff_t.iter().find(|m| m.0 == format!("SU2 b={} L=8", r.beta)).map(|m| (r.beta, m.1[0].1, m.1[0].2))).collect();
    svg_lines(&format!("{out}/spectrum_certified_vs_mc.svg"), "SU(2): certified gap lower bound a*m >= ln(1/(18b)) (RIGOROUS, b<0.0556) vs MC a*m_eff(0) (EMPIRICAL, upper estimate)", "beta", "a*m", false, &[("certified lower bound (Satz 208)".into(), cert), ("MC a*m_eff(t=0), L=8".into(), mc)], &[]);
    svg_lines(&format!("{out}/effective_mass.svg"), "a*m_eff(t)=ln C(t)/C(t+1) (points with signal >2 sigma) — EMPIRICAL", "t/a", "a*m_eff", false, &meff_t, &[]);
}
