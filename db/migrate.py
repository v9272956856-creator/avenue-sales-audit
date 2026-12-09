"""Command-line entry point used by GitHub Actions and operators."""

from app.migrate import main


if __name__ == "__main__":
    main()
