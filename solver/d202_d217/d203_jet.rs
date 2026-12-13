// D209: (1) Jet-Norm ||X||_{q,eps} = sum_J eps^{|J|} ||d_J X||_row submultiplikativ (Leibniz, nilpotente Markierungen e_j^2=0).
// (2) Neumann: ||G||_w<=1/4, eps=min(1,1/(4(1+M_q))) => ||G||_jet<=1/2, sum_k ||G^k||_jet <= 2.
// (3) (1+s)^d <= C_{d,delta} e^{delta s}. (4) zusammenhaengende Mengen mit Ursprung in Z^2 (Delta=4) <= (4 Delta)^{a-1}.
use std::collections::HashSet;
const N: usize = 4; const QQ: usize = 3; // Matrixgroesse, Anzahl Markierungen -> 2^3 Jet-Komponenten
type M = [[f64; N]; N]; type J = Vec<M>; // Index = Bitmaske J
fn mm(a: &M, b: &M) -> M { let mut c = [[0.0; N]; N]; for i in 0..N { for k in 0..N { for j in 0..N { c[i][j] += a[i][k] * b[k][j]; } } } c }
fn row(a: &M) -> f64 { (0..N).map(|i| a[i].iter().map(|x| x.abs()).sum::<f64>()).fold(0.0, f64::max) }
fn jmul(x: &J, y: &J) -> J { let mut z = vec![[[0.0; N]; N]; 1 << QQ]; for j in 0..(1 << QQ) { let mut s = j; loop { let p = mm(&x[s], &y[j ^ s]); for a in 0..N { for b in 0..N { z[j][a][b] += p[a][b]; } } if s == 0 { break; } s = (s - 1) & j; } } z }
fn jnorm(x: &J, eps: f64) -> f64 { (0..(1 << QQ)).map(|j: usize| eps.powi(j.count_ones() as i32) * row(&x[j])).sum() }
fn main() {
    let mut seed: u64 = 99; let mut rnd = || { seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407); (seed >> 11) as f64 / (1u64 << 53) as f64 * 2.0 - 1.0 };
    let mut randj = |sc: f64, dsc: f64| -> J { (0..(1 << QQ)).map(|j| { let s = if j == 0 { sc } else { dsc }; let mut m = [[0.0; N]; N]; for a in 0..N { for b in 0..N { m[a][b] = s * rnd(); } } m }).collect() };
    let (mut v1, mut w1) = (0, 0.0f64);
    for _ in 0..3000 { let x = randj(1.0, 3.0); let y = randj(1.0, 3.0); for &e in &[0.05f64, 0.3, 1.0] { let r = jnorm(&jmul(&x, &y), e) / (jnorm(&x, e) * jnorm(&y, e)); w1 = w1.max(r); if r > 1.0 + 1e-12 { v1 += 1; } } }
    println!("(1) Submultiplikativitaet: Verletzungen {v1}, max {w1:.4}");
    let (mut v2, mut w2) = (0, 0.0f64);
    for _ in 0..500 { let mut g = randj(1.0, 20.0); let r0 = row(&g[0]); for j in 0..(1 << QQ) { for a in 0..N { for b in 0..N { g[j][a][b] *= 0.25 / r0; } } }
        // jetzt ||g_0|| = 1/4, Ableitungen beliebig
        let mq: f64 = (1..(1 << QQ)).map(|j| row(&g[j])).sum(); let eps = 1f64.min(1.0 / (4.0 * (1.0 + mq)));
        let gn = jnorm(&g, eps); if gn > 0.5 + 1e-12 { v2 += 1; }
        let mut p = g.clone(); let mut tot = 1.0; for _ in 1..60 { tot += jnorm(&p, eps); p = jmul(&p, &g); } w2 = w2.max(tot); if tot > 2.0 + 1e-9 { v2 += 1; } }
    println!("(2) Jet-Neumann: Verletzungen {v2}, max sum_k ||G^k||_jet = {w2:.4}");
    let mut v3 = 0; for d in 1..=20 { for &dl in &[0.1f64, 0.5, 1.0, 3.0, 25.0] { let c = if (d as f64) <= dl { 1.0 } else { dl.exp() * (d as f64 / (std::f64::consts::E * dl)).powi(d) };
        for i in 0..20000 { let s = i as f64 * 0.05; if (1.0 + s).powi(d) > c * (dl * s).exp() * (1.0 + 1e-12) { v3 += 1; break; } } } }
    println!("(3) C_(d,delta): Verletzungen {v3}");
    // (4) Tieren in Z^2 mit Ursprung, Groesse a <= 8 (Aufzaehlung via Erweiterung)
    let mut cur: HashSet<Vec<(i32, i32)>> = HashSet::new(); cur.insert(vec![(0, 0)]);
    for a in 1..=8 { println!("(4) a={a}: Mengen mit Ursprung {} <= (16)^(a-1) = {}", cur.len(), 16u64.pow(a - 1));
        let mut nxt = HashSet::new(); for s in &cur { for &(x, y) in s { for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] { let p = (x + dx, y + dy); if !s.contains(&p) { let mut t = s.clone(); t.push(p); t.sort(); nxt.insert(t); } } } } cur = nxt; }
}
