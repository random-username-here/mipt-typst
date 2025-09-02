#import "theme.typ": theme

#let def(x) = block(
    inset: 10pt,
    width: 100%,
    fill: luma(250),
    stroke: (left: 1pt + black),
    {
        let term = none
        for item in x.children {
            if item.func() == highlight {
                // item = highlight > underline > text we want
                term = item.body.body
            }
        }
        if term != none {
            place(hide(heading(level: 4, term))) // for TOC
        }
        x
    }
)

#let term(x) = highlight(fill: none, underline(x))
#let proof(x) = block(text(size: 0.9em, x), width: 100%, inset: (left: 10pt))
#let task(x) = block(width: 100%, inset: 10pt, fill: color.lighten(green, 90%), stroke: (left: 1pt + green), x)



