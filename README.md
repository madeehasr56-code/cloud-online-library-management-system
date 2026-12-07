# Online Library Management

A simple static website for an online library, built with HTML and CSS.

## Pages
- **Home** (`index.html`) - welcome page
- **Available Books** (`books.html`) - list of books and their status
- **Contact** (`contact.html`) - contact details and form

## Project Structure
```
.
├── index.html
├── books.html
├── contact.html
├── style.css
├── README.md
├── tests/
│   └── check.sh
└── .github/
    └── workflows/
        └── ci.yml
```

## Testing
Run locally: `bash tests/check.sh`

The script checks that all required files exist and that each page has the required content.

## CI/CD Pipeline
On every push to `main`, GitHub Actions:
1. **test** job: runs `tests/check.sh`
2. **deploy** job: if tests pass, deploys the site to GitHub Pages

## Live Website
(https://madeehasr56-code.github.io/cloud-online-library-management-system/)
