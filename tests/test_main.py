"""Tests for main module."""

from quickstart_app.main import main


def test_main(capsys):
    """Test main function output."""
    main()
    captured = capsys.readouterr()
    assert "Hello from quickstart-app!" in captured.out
