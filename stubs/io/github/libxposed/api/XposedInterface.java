package io.github.libxposed.api;

/** Compile-only stub of the libxposed API (API 102) surface this module calls.
 *  The real classes come from LSPosed at runtime; stubs/ is never packaged. */
public interface XposedInterface {

    interface HookHandle {
    }

    interface Hooker {
        Object intercept(Chain chain) throws Throwable;
    }

    interface Chain {
        Object proceed() throws Throwable;
    }

    interface HookBuilder {
        HookHandle intercept(Hooker hooker);
    }
}
