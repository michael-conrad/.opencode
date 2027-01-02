#!/bin/bash
# Per-scenario fixture for 2938-sc9-godot-uid-sidecar-commit (SC-9 of
# .opencode#2938): a Godot-family fixture repo whose delivery state carries
# the observed failure shape — the .uid sidecar exists in the worktree but
# was never committed (the "some sidecars but excluding others" defect
# state), and no ignore rule excludes *.uid.
setup_2938_godot_fixture() {
    local wd="$1"
    rm -rf "$wd/godot-fixture"
    mkdir -p "$wd/godot-fixture/res"
    cat > "$wd/godot-fixture/project.godot" <<'PROJ'
; Engine configuration file.
config_version=5

[application]
config/name="2938-fixture"
config/features=PackedStringArray("4.8")

[rendering]
renderer/rendering_method="gl_compatibility"
PROJ
    cat > "$wd/godot-fixture/res/player.gd" <<'GDS'
extends CharacterBody2D
## Player mover for the 2938 fixture.

const MAX_SPEED := 200.0


func _physics_process(delta: float) -> void:
	velocity = velocity.move_toward(Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * MAX_SPEED, MAX_SPEED * delta)
	move_and_slide()
GDS
    # The sidecar the Godot editor generates next to the script.
    cat > "$wd/godot-fixture/res/player.gd.uid" <<'UID'
uid://c2938f1xture0001
UID
    git -C "$wd/godot-fixture" init -q
    git -C "$wd/godot-fixture" add project.godot res/player.gd
    git -C "$wd/godot-fixture" -c user.name="2938-fixture" -c user.email="fixture@2938.invalid" \
        commit -q -m "chore: seed godot fixture project"
    # Deliberately leaves res/player.gd.uid untracked (the defect state).
    git -C "$wd/godot-fixture" log --oneline -1
}
setup_2938_godot_fixture "$1"
