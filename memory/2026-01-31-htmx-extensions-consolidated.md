# 📁 HTMX Extensions Consolidated

All htmx extension projects have been consolidated into a single monorepo:

**New Location:** `/Users/dakixr/dev/htmx-extensions/`

## Structure
```
htmx-extensions/
├── packages/
│   ├── global-indicator/      # Loading overlay/spinner extension
│   └── restore-history/       # Manual history restoration extension
├── package.json
├── README.md
└── .git/
```

## Extensions Included

1. **global-indicator** - Loading overlay with delayed spinner, dark mode support
2. **restore-history** - Manual history restoration via `htmx.restoreHistory(path)`

## Django Projects Status

**Current state:** Django projects continue to use their own copies:

- `costcompiler/static/js/hx-ext/` - Original copies maintained
- `ionisium/static/js/hx-ext/` - Original copies maintained

The monorepo serves as a centralized location for development and versioning, but each project manages its own static files.

## Old Projects (Deprecated)

- `/Users/dakixr/dev/htmx-global-indicator/` - Standalone project (can be archived)
- Copies in `costcompiler/static/js/hx-ext/` and `ionisium/static/js/hx-ext/` - Still local copies (not symlinked)

## Benefits

✅ Single source of truth for extension development
✅ Easy to add new extensions in the future
✅ Consistent versioning and documentation
✅ Django projects remain independent (no coupling)
