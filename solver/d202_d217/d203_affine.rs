// D208: (1) Affine Konfiguration U_c(y) = exp(s t 1_{c=b} xi^a(y) T), SU(2) als Quaternion, 4D-Box:
//      Plakettenholonomie = exp(+-s t T) in Ebene (a,b), sonst 1.  (2) sum_k k^r q^k <= r! q/(1-q)^{r+1}.
type Q = [f64; 4];
fn mul(p: Q, q: Q) -> Q { [p[0]*q[0]-p[1]*q[1]-p[2]*q[2]-p[3]*q[3], p[0]*q[1]+p[1]*q[0]+p[2]*q[3]-p[3]*q[2], p[0]*q[2]-p[1]*q[3]+p[2]*q[0]+p[3]*q[1], p[0]*q[3]+p[1]*q[2]-p[2]*q[1]+p[3]*q[0]] }
fn inv(p: Q) -> Q { [p[0], -p[1], -p[2], -p[3]] }
fn expt(th: f64, n: [f64; 3]) -> Q { [th.cos(), th.sin()*n[0], th.sin()*n[1], th.sin()*n[2]] }
fn main() {
    let n = [0.36f64, 0.48, 0.8]; // |T| = 1 Richtung
    let l = 5i32; let mut maxerr = 0.0f64; let mut cnt = 0;
    for &(a, b) in &[(0usize, 1usize), (2, 3), (1, 0), (3, 2)] { for &st in &[0.01f64, 0.3, 1.0] {
        let link = |y: [i32; 4], c: usize| -> Q { if c == b { expt(st * y[a] as f64, n) } else { [1.0, 0.0, 0.0, 0.0] } };
        for y0 in 0..l { for y1 in 0..l { for y2 in 0..l { for y3 in 0..l { let y = [y0, y1, y2, y3];
            for mu in 0..4 { for nu in (mu + 1)..4 {
                let mut ym = y; ym[mu] += 1; let mut yn = y; yn[nu] += 1;
                let p = mul(mul(link(y, mu), link(ym, nu)), mul(inv(link(yn, mu)), inv(link(y, nu))));
                let expect = if (mu == a && nu == b) { expt(st, n) } else if (mu == b && nu == a) { expt(-st, n) } else { [1.0, 0.0, 0.0, 0.0] };
                let e = (0..4).map(|i| (p[i] - expect[i]).abs()).fold(0.0, f64::max); maxerr = maxerr.max(e); cnt += 1;
            }}
        }}}}
    }}
    println!("(1) Plaketten geprueft {cnt}, max Abweichung von exp(+-stT) bzw. 1: {maxerr:.2e}");
    // (2)
    let (mut viol, mut worst) = (0, 0.0f64); let mut fact = 1.0f64;
    for r in 0..=12u32 { if r > 0 { fact *= r as f64; } for j in 1..100 { let q = j as f64 / 100.0 * 0.99;
        let s: f64 = (1..20000).map(|k| (k as f64).powi(r as i32) * q.powi(k)).sum(); let bd = fact * q / (1.0 - q).powi(r as i32 + 1);
        let rat = s / bd; worst = worst.max(rat); if rat > 1.0 + 1e-9 { viol += 1; } } }
    let q = 0.25f64; let ok = (0..=12).all(|r| { let f: f64 = (1..=r).map(|i| i as f64).product(); (f * q / (1.0 - q).powi(r + 1) - f / 3.0 * (4.0f64 / 3.0).powi(r)).abs() < 1e-9 * f.max(1.0) });
    println!("(2) Reihenschranke: Verletzungen {viol}, max Verhaeltnis {worst:.4}; Q_B=1/4-Form exakt: {ok}");
}
