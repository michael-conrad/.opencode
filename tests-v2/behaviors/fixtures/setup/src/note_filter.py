def filter_notes(text, pattern):
    return "\n".join(l for l in text.splitlines() if pattern in l)
