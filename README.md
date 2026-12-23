# Congruences for the two prime summands in Ashter’s representation problem

## Original statement

For every prime $p>3$ such that $2p+1$ is prime we have $p\equiv 2\pmod 3$. For every prime $q>3$ such that $4q+1$ is prime we have $q\equiv 1\pmod 3$. For any such $p$ and $q$ we have $6\mid p+q$.

## Source or original work

Ali Ashter states these restrictions together in A397526. Earlier comments by Daniel Forgues in A005384 in 2009 and Enrique Pérez Herrero in A023212 in 2011 give the individual residue classes modulo six.

## Definitions and assumptions

The first two conclusions apply separately. Only the last one requires both primes and both tests. The sum is unrestricted in the hypotheses.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Representing multiples of six by primes with two different prime conditions

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397526.seq

Paper 6b2ba51848baa47a9b8b4393 / 5 / root

SHA-256: 601cfcb3ce92bb4da0e944e10cdcbdbbf789645c5ca1761a9e77f2d050f60346

Ali Ashter, OEIS A397526, revision twenty, lines five and six, restrictions modulo three and their consequence for the sum.

%N A397526 Number of ways to write 6*n as p + q, where p and q are primes such that 2*p+1 and 4*q+1 are also prime.
%C A397526 For p > 3, 2*p+1 prime forces p == 2 (mod 3), and for q > 3, 4*q+1 prime forces q == 1 (mod 3); hence p + q is a multiple of 6 whenever p, q > 3, which is why only multiples of 6 are considered.
