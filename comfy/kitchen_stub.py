"""Stand-in for comfy_kitchen on torch < 2.4, where the real package cannot be imported."""
import logging
import sys
import types

try:
    import comfy_kitchen  # noqa: F401
except (ImportError, AttributeError) as e:
    logging.warning(f"comfy_kitchen unavailable ({e}); using a stub.")
    for name in [m for m in sys.modules if m.split(".")[0] == "comfy_kitchen"]:
        del sys.modules[name]

    def _module(name, **attrs):
        module = types.ModuleType(name)
        module.__path__ = []
        module.__dict__.update(attrs)
        sys.modules[name] = module
        parent, _, child = name.rpartition(".")
        if parent:
            setattr(sys.modules[parent], child, module)

    def _unavailable(*args, **kwargs):
        return False

    _module("comfy_kitchen", int8_attention_is_available=_unavailable,
            sol_attn_is_available=_unavailable, gated_delta_slot_max=0, gated_delta_ctl_ints=0)
    _module("comfy_kitchen.tensor")
    _module("comfy_kitchen.backends")
    _module("comfy_kitchen.backends.eager")
    _module("comfy_kitchen.int8_decode", is_available=_unavailable, Int8DecodeCache=None)
