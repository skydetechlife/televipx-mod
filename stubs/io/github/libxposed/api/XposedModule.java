package io.github.libxposed.api;

import java.lang.reflect.Executable;

/** Compile-only stub of libxposed's XposedModule (see XposedInterface.java). */
public abstract class XposedModule {

    public XposedInterface.HookBuilder hook(Executable origin) {
        throw new UnsupportedOperationException("stub");
    }

    public void log(int level, String tag, String message) {
    }
}
