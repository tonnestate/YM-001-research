// D50: Temple lower bound for eps_{1,1}: lowest eigenvalue of h = -d^2/dr^2 + 2/r^2 + r on (0,inf), u(0)=0.
// Temple: eps_1 >= E - sigma^2/(beta - E) if E < beta <= eps_2, E = <u,hu>/<u,u>, sigma^2 = <hu,hu>/<u,u> - E^2.
// beta = a_2 = 4.087949444130970 (2nd Airy zero) <= eps_{2,0} <= eps_{2,1} (adding 2/r^2 >= 0 raises every eigenvalue: min-max).
// Trial (d >= 0 so u is in the domain on (0,inf); integrals truncated at r=30 where u ~ e^{-110}) u = r^2 (1 + p1 r + p2 r^2 + p3 r^3) exp(-c r^{3/2} - d r^2) -- variance minimised by coordinate search.
fn gl() -> (Vec<f64>, Vec<f64>) { // 32-point Gauss-Legendre via Newton
  let n = 32; let mut x = vec![0.0; n]; let mut w = vec![0.0; n];
  for i in 0..n { let mut z = (std::f64::consts::PI * (i as f64 + 0.75) / (n as f64 + 0.5)).cos();
    for _ in 0..100 { let (mut p0, mut p1) = (1.0, z); for k in 2..=n { let p2 = ((2 * k - 1) as f64 * z * p1 - (k - 1) as f64 * p0) / k as f64; p0 = p1; p1 = p2; }
      let dp = n as f64 * (z * p1 - p0) / (z * z - 1.0); let dz = p1 / dp; z -= dz; if dz.abs() < 1e-16 { break } }
    let (mut p0, mut p1) = (1.0, z); for k in 2..=n { let p2 = ((2 * k - 1) as f64 * z * p1 - (k - 1) as f64 * p0) / k as f64; p0 = p1; p1 = p2; }
    let dp = n as f64 * (z * p1 - p0) / (z * z - 1.0); x[i] = z; w[i] = 2.0 / ((1.0 - z * z) * dp * dp); } (x, w) }
fn moments(p: &[f64; 5], panels: usize, g: &(Vec<f64>, Vec<f64>)) -> (f64, f64, f64) { // <u,u>, <u,hu>, <hu,hu>
  let (p1, p2, p3, c, d) = (p[0], p[1], p[2], p[3], p[4]); let rmax = 30.0; let (mut a, mut b, mut cc) = (0.0, 0.0, 0.0);
  for k in 0..panels { // panels graded towards 0 (r = rmax t^2) to resolve r^{3/2}
    let t0 = k as f64 / panels as f64; let t1 = (k + 1) as f64 / panels as f64;
    for (xi, wi) in g.0.iter().zip(g.1.iter()) { let t = 0.5 * (t0 + t1) + 0.5 * (t1 - t0) * xi; let r = rmax * t * t; let jac = 2.0 * rmax * t * 0.5 * (t1 - t0) * wi;
      let pp = r * r * (1.0 + p1 * r + p2 * r * r + p3 * r * r * r); let dpp = 2.0 * r + 3.0 * p1 * r * r + 4.0 * p2 * r.powi(3) + 5.0 * p3 * r.powi(4);
      let ddpp = 2.0 + 6.0 * p1 * r + 12.0 * p2 * r * r + 20.0 * p3 * r.powi(3);
      let q = c * r.powf(1.5) + d * r * r; let dq = 1.5 * c * r.sqrt() + 2.0 * d * r; let ddq = 0.75 * c / r.sqrt().max(1e-300) + 2.0 * d;
      let e = (-q).exp(); let u = pp * e; let upp = e * (ddpp - 2.0 * dpp * dq + pp * (dq * dq - ddq));
      let hu = -upp + (2.0 / (r * r) + r) * u; a += jac * u * u; b += jac * u * hu; cc += jac * hu * hu; } } (a, b, cc) }
fn temple(p: &[f64; 5], panels: usize, g: &(Vec<f64>, Vec<f64>)) -> (f64, f64, f64) { let beta = 4.087949444130970; let (a, b, c) = moments(p, panels, g);
  let e = b / a; let s2 = c / a - e * e; (e, s2, if e < beta - 0.05 { e - s2 / (beta - e) } else { f64::NEG_INFINITY }) }
fn main() { let g = gl(); let mut p = [0.0, 0.0, 0.0, 0.6, 0.0]; let mut best = temple(&p, 400, &g).2; let mut step = 0.1;
  for _ in 0..4000 { let mut improved = false; for i in 0..5 { for sgn in [1.0, -1.0] { let mut q = p; q[i] += sgn * step; if q[3] <= 0.0 || q[4] < 0.0 { continue } let t = temple(&q, 400, &g).2; if t > best { best = t; p = q; improved = true; } } } if !improved { step *= 0.5; if step < 1e-7 { break } } }
  for &np in &[200usize, 400, 800, 1600] { let (e, s2, t) = temple(&p, np, &g); println!("panels {np:5}: E = {e:.12}  sigma^2 = {s2:.3e}  Temple lower bound eps_11 >= {t:.12}"); }
  println!("trial params p1,p2,p3,c,d = {:?}", p); println!("needed for D49.2: eps_11 > 3.2130 (margin {:.4})", best - 3.2130); }
