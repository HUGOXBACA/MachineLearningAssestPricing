"""Smoke tests for the mlap package."""

import mlap


def test_package_version() -> None:
    """Verify package version string is defined."""
    assert isinstance(mlap.__version__, str)
    assert mlap.__version__
