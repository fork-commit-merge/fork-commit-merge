<!-- Markdown - Medium -->

# Markdown Guide

Markdown is a simple way to format text. You write plain text with a few
symbols, and it is shown as headings, lists, links, and more.

## Headers

Use `#` for a heading. More `#` symbols make a smaller heading.

```markdown
# Heading 1
## Heading 2
### Heading 3
#### Heading 4
##### Heading 5
###### Heading 6
```

## Text Formatting

- **Bold text** uses two stars: `**Bold text**`
- *Italic text* uses one star: `*Italic text*`
- ***Bold and italic*** uses three stars: `***Bold and italic***`
- ~~Strikethrough~~ uses two tildes: `~~Strikethrough~~`
- `Inline code` uses backticks: `` `Inline code` ``

> A blockquote uses `>` at the start of the line.
> It is good for quotes and notes.

## Lists

### Unordered List

Use `-`, `*`, or `+` for bullet points.

- First item
- Second item
  - Nested item
  - Another nested item
- Third item

### Ordered List

Use numbers followed by a dot.

1. First step
2. Second step
3. Third step

### Task List

Use `- [ ]` for an open task and `- [x]` for a done task.

- [x] Learn Markdown basics
- [ ] Practice every day
- [ ] Write a README file

## Links

Write the link text in square brackets and the URL in round brackets.

[Visit GitHub](https://github.com)

```markdown
[Visit GitHub](https://github.com)
```

You can also add a title that shows when you hover over the link:

[Visit GitHub](https://github.com "GitHub home page")

## Images

Images are like links, but with `!` at the start.

![Markdown logo](https://markdown-here.com/img/icon256.png)

```markdown
![Markdown logo](https://markdown-here.com/img/icon256.png)
```

The text in square brackets is the alt text. It describes the image if the
image does not load.

## Code Blocks

Use three backticks before and after the code. You can write the language
name after the first three backticks for syntax highlighting.

```javascript
function greet(name) {
  return "Hello, " + name + "!";
}

console.log(greet("World"));
```

```python
def greet(name):
    return f"Hello, {name}!"

print(greet("World"))
```

## Tables

Use `|` to separate columns and `---` for the header line. Use `:---`,
`:---:`, and `---:` to align text left, center, and right.

| Name    | Role      | City    |
| :------ | :-------: | ------: |
| Mritunjay | Student | Kolkata |
| Alex    | Developer | London  |
| Maria   | Designer  | Madrid  |

```markdown
| Name    | Role      | City    |
| :------ | :-------: | ------: |
| Mritunjay | Student | Kolkata |
```

## Horizontal Line

Use three dashes, stars, or underscores on their own line.

---

## Conclusion

Markdown is easy to learn and is used in README files, documentation, and
many websites. Start with headings, lists, and links, then practice the rest
step by step.
