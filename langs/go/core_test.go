package {{ project-name | replace: "-", "" }}

import "testing"

func TestVersionShouldBeNonEmpty(t *testing.T) {
	t.Parallel()
	if Version == "" {
		t.Fatal("Version should not be empty")
	}
}
