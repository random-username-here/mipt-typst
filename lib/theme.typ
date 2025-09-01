#let mktheme() = {
    let LGRAY = luma(220)

    let BG_FILL = pattern(
        size: (4pt, 4pt),
        place(move(dx: 2pt, 
            rect(width: 1pt, height: 1pt, fill: LGRAY))) +
        place(move(dy: 2pt, 
            rect(width: 1pt, height: 1pt, fill: LGRAY)))
    ) // checkers

    (
        main_font: "IBM Plex Serif",
        heading_font: "IBM Plex Sans",
        chapter_title_bgfill: BG_FILL,
        chapter_title_bgcolor: LGRAY
    )
}

#let theme = mktheme()
