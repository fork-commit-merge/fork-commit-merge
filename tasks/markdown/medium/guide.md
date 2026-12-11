<!-- Markdown - Medium -->

# Markdown Guide

## Headers

Start a heading with one to six `#` characters and a space. Use one level-one
heading for the document title, then organise sections with lower levels.

```markdown
# Document title
## Section
### Subsection
```

Leave blank lines between paragraphs. Use `**bold**` for **bold**, `*italic*`
for *italic*, and backticks for inline code such as `print("Hello")`.

## Lists

Use `-`, `*` or `+` for an unordered list:

- Fork the repository.
- Create a branch.
    - Give the branch a descriptive name.

Use numbers followed by a period for steps:

1. Make a focused change.
2. Check the result.
3. Open a pull request.

Indent nested items under their parent. Keep a blank line before a new list.

## Links

Write `[link text](destination)`. Descriptive text helps readers understand
where a link leads, for example [the project README](../../../README.md).
Destinations can be relative file paths or complete URLs.

```markdown
[Project README](../../../README.md)
[Example website](https://example.com)
```

## Images

An image uses the same syntax as a link with `!` in front. Its bracketed text
describes the image for readers who cannot see it. Paths are relative to the
Markdown file, not the repository root.

```markdown
![Fork, Commit, Merge logo](../../../assets/images/fork-commit-merge-logo.jpg)
```

![Fork, Commit, Merge logo](../../../assets/images/fork-commit-merge-logo.jpg)

## Code Blocks

Surround a code block with three backticks. Add a language name after the
opening fence for syntax highlighting. Formatting inside the fence is kept
as code instead of interpreted as Markdown.

```python
message = "Hello, Markdown!"
print(message)
```

Use a longer fence when the code itself contains three backticks. For a short
piece of code within a sentence, use inline backticks instead of a block.

## Tables

GitHub Flavored Markdown supports tables. Separate columns with pipes and
put a separator row below the header. A colon controls alignment: `:---` for
left, `:---:` for centre, and `---:` for right.

| Element | Syntax | Example count |
| :--- | :---: | ---: |
| Heading | `#` | 1 |
| List item | `-` | 3 |

Escape a literal pipe inside a cell with a backslash (`\|`). Tables are a
Markdown extension, so check whether your renderer supports them.

## Quotes and Separators

Start a line with `>` to make a blockquote:

> Keep each contribution focused and check it before submitting.

Three hyphens on their own line, with blank lines around them, create a
horizontal rule:

---

Preview the document in the renderer where it will be published, and check
that links and image paths resolve.
