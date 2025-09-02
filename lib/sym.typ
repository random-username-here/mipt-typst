///
/// sym.typ -- Custom symbols
///


#import "@preview/quick-maths:0.1.0": shorthands


///---------------------------------------------------------
/// Shorthands


#show: shorthands.with(
  ($*$, $dot$),
  ($+-$, $plus.minus$),
)

///---------------------------------------------------------
/// Under/overlines


#let bar(x) = $overline(#x)$
#let und(x) = $underline(#x)$


///---------------------------------------------------------
/// Limits


/// Limits with changeable variable
#let limoo(x)   = $lim_(#x ->  oo)$
#let limoop(x)  = $lim_(#x -> +oo)$
#let limoon(x)  = $lim_(#x -> -oo)$
#let limz(x)    = $lim_(#x ->   0)$
#let limzp(x)   = $lim_(#x ->  +0)$
#let limzn(x)   = $lim_(#x ->  -0)$

/// Natural limits
#let limnoo     = limoo($n$)
#let limmoo     = limoo($m$)

/// X limits
#let limxoo     = limoo($x$)
#let limxoop    = limoop($x$)
#let limxoon    = limoon($x$)
#let limxz      = limz($x$)
#let limxzp     = limzp($x$)
#let limxzn     = limzn($x$)

/// Lower/Upper limits
#let llimoo(x)  = $op(limits: #true, und(lim))_(#x -> oo)$
#let ulimoo(x)  = $op(limits: #true, bar(lim))_(#x -> oo)$
#let llimnoo    = llimoo($n$)
#let ulimnoo    = ulimoo($n$)

///---------------------------------------------------------
/// Misc. shorthands

/// Operator shorthands
#let prod       = math.product
#let int        = math.integral
#let iint       = math.integral.double
#let iiint      = math.integral.triple
#let iiiint     = math.integral.quad
#let xx         = sym.times
#let pm         = sym.plus.minus
#let void       = sym.emptyset
#let sdiff      = $op(triangle)$ // symmetric difference, for sets
#let uu         = sym.union
#let uuu        = sym.union.big
#let nn         = sym.inter
#let nnn        = sym.inter.big
#let sup        = sym.supset
#let sub        = sym.subset

/// Epsilon shorthand
#let eps        = sym.epsilon

// Properly spaced quantors
#let forall     = $ #h(0.5em) #math.forall $
#let exists     = $ #h(0.5em) #math.exists $

#let ub(t, b) = math.underbracket(t, b)
#let ob(t, b) = math.overbracket(t, b)

///---------------------------------------------------------
/// Functions

#let sign       = math.op("sign")
#let ch         = math.op("ch")
#let sh         = math.op("sh")
#let th         = math.op("th")
#let Re         = math.op("Re")
#let Im         = math.op("Im")
#let Ker        = math.op("Ker")

