# Security policy

## Reporting a problem

Please report security issues privately through GitHub: open the repository's **Security** tab and choose **Report a vulnerability**. Don't open a public issue for security problems.

Useful things to include: the affected file (skill instruction or installer), how to reproduce it, and what an attacker could achieve.

## Scope

- `israeli-tax-refund-filing/SKILL.md`: instructions that could make an agent submit forms without explicit user approval, leak personal identifiers, or take unsafe actions.
- `install.sh` and `install.ps1`: anything that changes your machine beyond what the README describes.

## Supported versions

Only the latest release gets fixes.
