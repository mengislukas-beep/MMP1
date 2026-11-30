


#table(
  columns: (1fr, 1.5fr, 1.5fr),
  inset: 8pt,
  stroke: 0.5pt,

  [*Funktion $f(x)$*],
  [*Fouriertransformierte $hat(f)(k)$*],
  [*Rücktransformation $cal(F)^(-1)(g)(x)$*],

  [$e^(-a abs(x))$],
  [$frac(2a, a^2+k^2)$],
  [$cal(F)^(-1)(frac(1, a^2+k^2)) = frac(e^(-a abs(x)), 2a)$],

  [$e^(-a x^2)$],
  [$sqrt(frac(pi, a)) e^(-k^2/(4a))$],
  [$cal(F)^(-1)(e^(-a k^2)) = frac(1, sqrt(4 pi a)) e^(-x^2/(4a))$],

  [$1_([-a,a])(x)$],
  [$frac(2 sin(a k), k)$],
  [$cal(F)^(-1)(frac(sin(a k), k)) = frac(1,2) 1_([-a,a])(x)$],

  [$frac(1,2a) 1_([-a,a])(x)$],
  [$frac(sin(a k), a k)$],
  [$cal(F)^(-1)(frac(sin(a k), a k)) = frac(1,2a) 1_([-a,a])(x)$],

  [$(a-abs(x))_+$],
  [$frac(2(1-cos(a k)), k^2)$],
  [$cal(F)^(-1)(frac(1-cos(a k), k^2)) = frac(1,2)(a-abs(x))_+$],

  [$frac(1,a^2+x^2)$],
  [$frac(pi,a)e^(-a abs(k))$],
  [$cal(F)^(-1)(e^(-a abs(k))) = frac(a, pi(a^2+x^2))$],

  [$e^(-a x) 1_([0,infinity))(x)$],
  [$frac(1,a+i k)$],
  [$cal(F)^(-1)(frac(1,a+i k)) = e^(-a x) 1_([0,infinity))(x)$],

  [$x e^(-a x) 1_([0,infinity))(x)$],
  [$frac(1,(a+i k)^2)$],
  [$cal(F)^(-1)(frac(1,(a+i k)^2)) = x e^(-a x) 1_([0,infinity))(x)$],

  [$x e^(-a abs(x))$],
  [$frac(-4 i a k,(a^2+k^2)^2)$],
  [$cal(F)^(-1)(frac(i k,(a^2+k^2)^2)) = -frac(x e^(-a abs(x)),4a)$],

  [$x e^(-alpha x^2)$],
  [$-i k frac(sqrt(pi), 2 alpha^(3/2)) e^(-k^2/(4 alpha))$],
  [$cal(F)^(-1)(i k e^(-a k^2)) = -frac(x, 2a sqrt(4 pi a)) e^(-x^2/(4a))$],

  [$e^(-1/2 (A x, x))$],
  [$frac((2 pi)^(n/2), sqrt(det A)) e^(-1/2 (A^(-1) k, k))$],
  [$cal(F)^(-1)(e^(-1/2 (B k, k))) = frac(e^(-1/2 (B^(-1) x, x)), sqrt((2 pi)^n det B))$],
)


*Plancherel – Diskret (Fourierreihe):*

$
1/L integral_0^L abs(f(x))^2 dif x
= sum_(n in ZZ) abs(f_n)^2
$

*Plancherel – Diskret (Skalarprodukt):*

$
1/L integral_0^L f(x) overline(g(x)) dif x
= sum_(n in ZZ) f_n overline(g_n)
$

*Plancherel – Kontinuierlich (Fouriertransformation):*

$
integral_(-infinity)^infinity abs(f(x))^2 dif x
= frac(1, 2pi) integral_(-infinity)^infinity abs(hat(f)(k))^2 dif k
$

*Plancherel – Kontinuierlich (Skalarprodukt):*

$
integral_(-infinity)^infinity f(x) overline(g(x)) dif x
= frac(1, 2pi) integral_(-infinity)^infinity hat(f)(k) overline(hat(g)(k)) dif k
$

*Fourier der Gauss funktion*
$
  f(x) = e^(-x^2/2)=> tilde(f)(k) = sqrt(2pi) e^(-k^2/2)
$

*hin transf.*
$ hat(f)(omega) = integral_(RR^n) f(t) e^(-i omega t) dif t $
*zurück transf.*
$ f(t) = 1/(2 pi)^n integral_(RR^n) hat(f)(omega) e^(i omega t) dif omega $


\
\
*Fouriertransformation – Rechenregeln:*

$
  cal(F)[f'(x)] = i k hat(f)(k)
$

$
  cal(F)[x f(x)] = i hat(f)'(k)
$
*Fourier-Rücktransformation – Rechenregeln:*

$
  cal(F)^(-1)[hat(f)'(k)] = -i x f(x)
$

$
  cal(F)^(-1)[k hat(f)(k)] = -i f'(x)
$
* Gauss Funktionen *
$
  f(x) = e^(-1/2 (A x, x)) quad => quad hat(f)(k) = frac((2 pi)^(n/2), (det A)^(1/2)) e^(-1/2 (A^(-1) k, k))
$
== Harmonischer Oszillator

$ H = 1/2 (- dif^2/(dif x^2) + x^2) $

Eigenfunktionen und Eigenwerte:
$ f_n (x) = H_n (x) e^(-x^2/2),
  quad lambda_n = n + 1/2 $

$ H f_n = lambda_n f_n $

=== Hermite-Polynome

$ 
  H_0(x) &= 1 \
  H_1(x) &= 2x \
  H_2(x) &= 4x^2 - 2 \
  H_3(x) &= 8x^3 - 12x \
  H_4(x) &= 16x^4 - 48x^2 + 12 \
  H_5(x) &= 32x^5 - 160x^3 + 120x \
  H_6(x) &= 64x^6 - 480x^4 + 720x^2 - 120
$

*Rekursionsformel:*
$ H_(n+1)(x) = 2x H_n (x) - 2n H_(n-1)(x) $

*Rodrigues-Formel:*
$ H_n (x) = (-1)^n e^(x^2) dif^n/(dif x^n) e^(-x^2) $

*Normierte Eigenfunktionen:*
$ phi_n (x) = (H_n (x) e^(-x^2/2)) /
  sqrt(2^n n! sqrt(pi)) $

*Zeitentwicklung:*
$ psi(0,x) = sum_n c_n f_n (x)
  quad ==> quad
  psi(t,x) = sum_n c_n e^(-i lambda_n t) f_n (x) $