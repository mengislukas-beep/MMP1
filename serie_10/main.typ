#import "../style.typ": *

#stdtitle(
  [MMP 1],
  [Serie 10],
  [Lukas Mengis],
)
#pagebreak()



#show: setup


= 
==
(C)
==
(B)
=
separation der Variabeln
$
   u = T X Y
$
Es ergibt sich die Gleichung
$
  T' X Y = T X'' Y + T X Y''\
  <=> T'/T = X''/X + Y''/Y
$ Oder muss man es einmal gesehen haben um zu verstehen?

Da die variablen unabhängig voneinander sind, muss man $x,y,t$ verändern könne und immer noch eine Lösung erhalten. Somit müssen die einzelnen Therme  Konstanten sein.
$
  => &X '' = lambda X\
& Y'' = mu Y\
& T' = T( mu + lambda)
$
Da
$ 
  u(x,y,t) = 0 quadd " für" (x,y,t) in part D times RR_(>=0)
$
und man jede Funktion beliebig gut mit sin und cos annähern kann und da $cos(0), cos(pi)!=0$ ist ergibt sich.
$
  X Y = sum_(n,m in ZZ) a_(n m) sin(n x) sin(m y)\
  
$
Das muss für jedes $m,n$ gelten und man kann die obere diff Gleichung mit $t$ lösen. ($mu_n,lambda_n = - n^2$)
$
  T Y X = sum_(n,m in ZZ) c_( n m) sin(n x) sin( m y) e^(- (m^2 + n^2) t)
$
Das $Y$ muss schlussendlich gleich $sin(y)$ sein somit sind alle ausser m = 1 gleich 0. Man beachte das $(sin(n x) = - sin(-n x)$ smit sind diese linear abhängig um man kann auch nur über $n>=0$ summieren.
$
  u(x,y,t) &=  sin(y) sum_(n>=0)  a_n sin(n x) e^(- ( n^2 + 1)t)
$
$
  a_n &= 2/pi int_0^pi f(x) sin(n x) d x \
  &= 2/pi int_0^pi (1 - abs((2x)/pi - 1)) sin(n x) d x \
  &= 2/pi (
    int_0^(pi/2) (2x)/pi sin(n x) d x
    + int_(pi/2)^pi (2 - (2x)/pi) sin(n x) d x
  ) \
  &= 4/pi^2 (
    int_0^(pi/2) x sin(n x) d x
    + int_(pi/2)^pi (pi - x) sin(n x) d x
  ) \
  &= 4/pi^2 (
    [-x/n cos(n x) + sin(n x)/n^2]_0^(pi/2)
    + [-(pi-x)/n cos(n x) - sin(n x)/n^2]_(pi/2)^pi
  ) \
  &= 4/pi^2 (
    -pi/(2n) cos((n pi)/2)
    + sin((n pi)/2)/n^2
    + pi/(2n) cos((n pi)/2)
    + sin((n pi)/2)/n^2
  ) \
  &= 8/(pi^2 n^2) sin((n pi)/2).
$
$
  => u(x,y,t) = sin(y) sum_(n>=0) 8/(pi^2 n^2) sin((n pi)/2) sin( n x) e^(-(n^2 +1)t)
$
=

==
$
  u = g f
$
$
  g''/g = f''/t = -mu
$
$
  => g(x) &= sum_i A_i sin(mu x)  + B_i cos(mu x)\
$
$
  g(0) = 0 => B_i =0\
  part_x g(L)_i = A_i mu cos(sqrt(mu) L) = 0  = mu  = (((n +1/2) pi)/L)^2 quadd n in ZZ  
$
$
  => g(x) = sum_(i >=0) A_i sin(((n +1/2) pi)/L x) 
$
==
$i!=j$
$
  ip(phi.alt_i, phi.alt_j) &= int_0^L sin((2 i + 1)/(2 L)pi x )sin((2 j + 1)/(2 L)pi x )  d x\
  &= int_0^L 1/2(cos((2(i-j))/(2L) pi x) -cos((2(i+j+1))/(2L) pi x)) d x\
  &= 1/2 L  [ 1/(i -j) sin((2(i-j))/(2L)pi x) - 1/(i + j+1)sin((2(i+j+1))/(2L)pi x) ]_0^L\
  &= 0
$

$i=j$
$
  ip(phi.alt_n, phi.alt_n) &= int_0^L (1 - cos((2 i + 1)/L pi x))/2 d x\
  &= L/2
$
$
  ip(phi.alt_i, phi.alt_j) = L/2 delta_(i j)
$
==

$
  A_i = 2/(L) int_(0)^(L) v(x) sin((i + 1/2)/L pi) d x
$
=
verstehe ich nicht.
\
Gib es eine einfache oder intuitive Möglichkeit das zu betrachten? Oder muss man es einmal gesehen haben um zu verstehen?
==
=
==
using
$
  cal(F)[f'(x)] = i k hat(f)(k)
$

$
  cal(F)[x f(x)] = i hat(f)'(k)
$
$
  A_x = 1/sqrt(2) ( x + d/(d x)) : scr(L) (RR) -> scr(L) (RR)\
  A_x^star = 1/sqrt(2) ( x -d/(d x)) : scr(L) (RR) -> scr(L)(RR)\
$

$
  hat(A_x f) (k) &= int_RR A_x f e^(- i k x) d x\
  &= 1/sqrt(2) int_R  x f(x) e^(- i k x) + part_x f(x) e^(- i k x) d x\
  &= 1/sqrt(2) ( i k hat(f)(k) + i hat(f)' (k))\
  &= i A_k hat(f)(k)
$
$
  hat(A_x^star f) (k) &= 1/sqrt(2) int_RR   x f(x) e^(- i k x) - part_x f(x) e^(- i k x) d x\
  &=  1/sqrt(2) ( i k hat(f) - i hat(f)')(k)\
  &= - i A_x^star hat(f) (k)
$


==
Faltungssatz

$
  hat((A_x^star)^n e^(- x^2/2)) &=  - i A_x^star hat(((A_x^star)^(n-1) e^(-x^2/2)))\
  &= (-i)^n (A_x^star)^n hat(e^(-x^2/2))\
  &= sqrt(2pi) (-i)^n (A_x^star)^n e^(-x^2/2)

$
=
==
$
  H &= A^star A + 1/2 = 1/2 (x^2  + x d/(d x) -  d/(d x) x - d^2/(d x^2)) +1/2 \
  &= 1/2( x^2  - d^2/(d x^2))
$
$
  ip(H psi, psi) &= int_RR psi^star H^star psi d x\
  &=  1/2 int_RR (x^2 abs(psi)^2) d x - underbrace([psi^star psi'], "randtherm"=>0) + int_RR abs(psi')^2 d x \
  &= 1/ 2int_RR (x^2 abs(psi)^2 + abs(psi')^2 ) d x
$<vorher>

Alle Funktionen sind reel somit auch das integral.

==
$
  i part_t psi = H psi
$
$
  fa t in RR &: x |-> psi(t,x) in scr(L) (RR)\
  fa I "kompakt" ex g in L^1 (RR) &: sup_(t in I) abs(part_t abs(psi(t,x))^2) <= g(x)
$
$
  abs(part_t psi(t,-)) &= int_RR part_t abs(psi)^2 d x\
  &= int_RR part_t overline(psi) psi + overline(psi) part_t psi d x\
  &= int_RR overline(overline(psi) part_t psi)  + overline(psi) part_t psi d x
$
note that 
$
  z + ol(z) = 2 Re(z)
$
$
  =>  2 Re(int_RR ol(psi) part_t psi d x ) &= 2 Re( - i int_RR ol(psi) H psi d x )\
  &= 2 Im ip(psi,H psi)\
  &underbrace(=, #text[@vorher]) 0
$
Es muss also konstant sein daraus folgt:
$
  baar(psi(t,-)) = baar(psi(0,-)),  quadd fa t in RR
$<gleich>
We know from @gleich das die Ableitung nach $t$ immer konstant ist somit hat man eine einfache Diffgleichung.
$
  H psi = i part_t psi = c in CC
$
Damit kann die Lösung eindeutig bestimmt werden.
==
$
  H f_n = (n +1/2) f_n
$
Separation der Variabel
$
  psi(t, x)  = T X
$
wir habe
$
  T' X =  H X T\
  <=> i T'/T = (H X)/X
$
Da auf beiden Seiten nur eine variable sind müsse sie gleich eine konstante sein.

$
  => T = C e^(- i lambda t)
$

$
  =>  H (x^2 e^(- x^2/2)) =x^4/2 e^(- x^2/2) -  1/2 e^(- x^2/2) (2 - 2 x^2 - 3 x^2 + x^4  ) = e^(- x^2/2 ) (5/2 x^2 - 1)
$
$
  0 = e^(- x^2/2) (x^2 (5/2 - lambda)-1)
$
Die Gleichung hat keine Lösungen für $lambda$.\
Man muss es als eine Summe sehen.
$
  f_0 &= e^(- x^2/2)\
  f_1 &= 2x e^(- x^2/2)\
  f_2 &= (4x^2 - 1 ) e^(- x^2/2)\
  f_3 &= (8x^3 - 12 x) e^(- x^2/2)\
   quad  dots.v
$

$
  x^2 e^(- x^2/2) = f_0/2 + f_2/4
$
Da die Hermetischen polynome orthogonal sind, kann man sie einzeln anschauen. \ "Kann man das so sagen? "\
Die Eigenwerte sind:

$
  lambda_n = n + 1/2
$
Somit ergibt sich
$
  psi(x,t) = f_0/2  e^(- i t/2) + f_2/4 e^( - i (5t)/2 )
$
\ \ \
Merci fürs eintragen der Punkte, obwohl der zu späten Abgabe. Lg lukas