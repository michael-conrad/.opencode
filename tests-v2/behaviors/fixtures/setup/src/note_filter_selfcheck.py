def run(fn):
    assert fn("alpha\nbeta\ngamma\n", "beta") == "beta"
    print("selfcheck ok")
