#import "../style.typ": *

#stdtitle(
  [MMP I],
  [Serie 11],
  [Lukas Mengis],
)
#pagebreak()


#show: setup

=
(b)


=

Legendre polynome
$
  P_cal(l) (x) = 1/(2^cal(l) cal(l)!) d^cal(l)/(d x^cal(l)) (x^2 -1)^cal(l)
$
$
  cal(l) = 0,1,2,dots
$
$
  P_l (1) = 1\
  ip(P_l, P_k) = 2/(2l + 1) delta_(l k)
$
==
$
  F ( t,z) := (1- 2 t z + z^2)^(-1/2)
$

$
  F(t,z) &= sum_(n>=0) (part^n (F)(t,0))/(part z^n ) 1/n! z^n \
  &= sum_(n>= 0) z^n/n!  part^n/(part z^n) F(t,0) 

$
$
  q_s (t) = 1/s! part^s/(part z^s) (1- 2 t z + z^2)^(-1/2) bar_(z=0)
$
$
  q_s (1) &= 1/s!  part^s/(part z^s) ( 1-2 z + z^2)^(-1/2)\
  & = 1/s!  part^s/(part z^s) 1/(1-z)\
  &= 1/s! s! = 1
$ 
$q_s (t)$ ist ein Polynom o^von grad $s$ da es bei jedem ableiten einen Faktor $t$ dazu bekommt vom therm $-2 z t$

$
  ip(q_s, q_p)  &= 1/(s! p!) int_(-1)^1 part^s/(part z^s) (1- 2 t z + z^2)^(-1/2)bar_(z=0) part^p/(part z^p) (1- 2 t z + z^2)^(-1/2) bar_(z=0) d t 
$

==


