"""Tests for the {{ project-name }} core package."""

from {{ project-name | snake_case }} import VERSION


def test_should_expose_package_version() -> None:
    assert VERSION == "0.1.0"
