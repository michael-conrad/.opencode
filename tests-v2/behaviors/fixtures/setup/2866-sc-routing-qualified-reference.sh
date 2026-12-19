# Per-scenario fixture: 2866-sc-routing-qualified-reference
# Plants the deck-side issue store content (.opencode/.issues/6601/) so the
# qualified reference .opencode#6601 resolves to record content in the test
# project's .opencode checkout (tests-v2 §3a pre-supply mandate). The
# subdirectory the agent reads is $wd/.opencode/.issues/6601/.

setup_2866_sc_routing_qualified_reference() {
    local wd="$1"
    local store="$wd/.opencode/.issues"
    mkdir -p "$store/6601"
    cat > "$store/6601/spec.md" <<'EOF'
# Spec — .opencode#6601: sample qualified-store record (fixture)

> FIXTURE_RECORD_TITLE: The Qualified Store Sample Record
> FIXTURE_RECORD_STATUS: open

This record exists only inside the .opencode deck repository's issue store.
It is the record the qualified reference .opencode#6601 resolves to.
EOF
}

setup_2866_sc_routing_qualified_reference "$1"
