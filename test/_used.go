package main

// Reference test helper functions so static analyzers do not report them as "unused".
// These functions are convenience test runners intended to be invoked manually.
var (
    _ = test_api
    _ = test_auth
    _ = test_parser
)
