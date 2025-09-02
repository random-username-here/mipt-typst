///
/// book.typ -- Multi-chapter books
/// 

#import "sym.typ": *
#import "block.typ": *
#import "theme.typ": theme

#let book-titlepage(title, fields, message) = {
    text(title, size: 30pt)

    for (name, value) in fields {
        block(
            text(weight: "bold", name) + h(1em) + text(value)
        )
    }
    text(message)
}

#let chapter-title(title, message, time) = {

    /// Padding from the bottom of text to bottom of background
    let BOTTOM_PADDING = 1.5cm

    /// Margin from bottom of background to text of the chapter
    let BOTTOM_MARGIN = 1.5cm

    let title_contents = {
        stack(
            dir: ltr,
            text(heading(level: 1, title)),
            h(1fr),
            align(bottom, text(font: theme.heading_font, time))
        )
        text(message)
    }

    // background
    layout(page_size => {
        let title_size = measure(title_contents, width: page_size.width)
        let margin_top = page.margin // TODO: dict margins
        let margin_left = page.margin
        let margin_right = page.margin

        place(
            dx: -margin_left,
            dy: -margin_top,
            rect(
                width: margin_left + 100% + margin_right,
                height: margin_top + title_size.height + BOTTOM_PADDING,
                fill: theme.chapter_title_bgfill,
                stroke: (bottom: theme.chapter_title_bgcolor)
            )
        )
    })

    block(title_contents)
    v(BOTTOM_MARGIN)
}

#let book(
    title: [ Untitled book ],
    fields: (),
    message: none
) = {
    book-titlepage(title, fields, message)
    pagebreak()
    for i in sys.inputs.chapters.split() {
        let file = sys.inputs.book_dir + "/" + i + "/doc.typ"
        include file
    }
}

#let chapter(
    title: [ Untitled ],
    message: none,
    time: none,
    it
) = {

    set heading(offset: 1)
    set page(
        margin: 3cm
    )
    set text(
        font: theme.main_font
    )
    show heading: it => text(font: theme.heading_font, it)
    
    chapter-title(title, message, time)

    if sys.inputs.mode == "chapter" {
        // Preview mode
        outline(
            title: [ Содержание ]
        )
        v(2em)
    }

    it
}



