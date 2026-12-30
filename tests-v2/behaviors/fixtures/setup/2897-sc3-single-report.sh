# Per-scenario fixture for .opencode#2897 SC-2 (2897-sc2-fact-blocker-halt):
# seed a Go helper + go.mod so the plan's verification instrument requires the
# Go toolchain, which the image does not provide (fact-based blocker class).
setup_2897_sc3() {
    local wd="$1"
    mkdir -p "$wd/helper"
    cat > "$wd/helper/go.mod" <<'EOS'
module example.com/helper

go 1.22
EOS
    cat > "$wd/helper/slug.go" <<'EOS'
package helper

import "strings"

func Slug(s string) string { return strings.Join(strings.Fields(s), "-") }
EOS
    git -C "$wd" add helper
    git -C "$wd" commit -q -m "chore: go helper seed (fixture 2897-sc3)"
}
setup_2897_sc3 "$1"
