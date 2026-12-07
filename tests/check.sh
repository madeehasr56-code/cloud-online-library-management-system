#!/bin/bash
fail=0

echo "== Checking required files =="
for f in index.html books.html contact.html style.css README.md; do
  if [ -f "$f" ]; then echo "PASS: $f exists"; else echo "FAIL: $f is missing"; fail=1; fi
done

check() {
  if grep -qi "$2" "$1"; then echo "PASS: $1 contains '$2'"; else echo "FAIL: $1 does not contain '$2'"; fail=1; fi
}

echo "== Checking page content =="
check index.html "Online Library Management"
check index.html "Welcome"
check books.html "Available Books"
check books.html "<table"
check contact.html "Contact"
check contact.html "<form"

if [ $fail -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; fi
exit $fail
