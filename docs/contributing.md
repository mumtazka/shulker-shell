# 🤝 Contributing to Caelestia

Thank you for considering contributing! Here's how to help.

---

## Ways to Contribute

1. **Report Bugs**: Open an issue with reproduction steps
2. **Suggest Features**: Open an issue with your idea
3. **Improve Docs**: PRs for documentation always welcome
4. **Add Services**: New service scripts for apps
5. **Test on Hardware**: Report what works/doesn't work

---

## Development Setup

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/caelestia-shell.git ~/SHELL-dev
   ```
3. Create a branch:
   ```bash
   git checkout -b feature/my-feature
   ```

---

## Code Guidelines

### Shell Scripts

- Use POSIX sh for `core/services/` and `core/utils/`
- Use Bash for `bin/shellctl`
- Use Fish for `installer/`

### Directory Rules

| Directory | Rule |
|-----------|------|
| `core/` | Logic only. No hardcoded paths except SHELL_ROOT. |
| `defaults/` | Config files only. No scripts. |
| `vendor/` | Never modify. External assets only. |

### Registry Rules

- All app references must go through registry
- Never hardcode app names in services
- Use `get_registry_val` function

---

## Pull Request Checklist

- [ ] Code follows style guidelines
- [ ] `shellctl doctor` passes
- [ ] Recovery mode still works
- [ ] Tested on Arch Linux
- [ ] Documentation updated if needed

---

## Testing

Before submitting:

```bash
# Check syntax
bash -n bin/shellctl

# Run doctor
./bin/shellctl doctor

# Test panic mode in VM (optional)
./core/recovery/panic-mode.sh
```

---

*Questions? Open an issue or reach out.*
