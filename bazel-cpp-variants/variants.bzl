"""Import a second configuration of the red binary."""

def _scarlet_transition_impl(settings, _attr):
    return {"//command_line_option:copt": settings["//command_line_option:copt"] + ["-DSCARLET"]}

_scarlet_transition = transition(
    implementation = _scarlet_transition_impl,
    inputs = ["//command_line_option:copt"],
    outputs = ["//command_line_option:copt"],
)

def _scarlet_variant_impl(ctx):
    binary = ctx.attr.binary
    if type(binary) == type([]):
        binary = binary[0]
    return [DefaultInfo(files = binary[DefaultInfo].files)]

scarlet_variant = rule(
    implementation = _scarlet_variant_impl,
    attrs = {
        "binary": attr.label(cfg = _scarlet_transition, mandatory = True),
        "_allowlist_function_transition": attr.label(
            default = "@bazel_tools//tools/allowlists/function_transition_allowlist",
        ),
    },
)
