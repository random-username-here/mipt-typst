#import "../lib/book.typ": *

#book(
    title: "A sample book",
    fields: (
        ("Field A", "Text"),
        ("Field B", [ Other formatted *text* ])
    ),
    message: [
        Some sample text
    ]
)
