package com.tvx;

import io.github.libxposed.api.XposedInterface;
import io.github.libxposed.api.XposedModule;

import java.lang.reflect.Executable;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Lifts Telegram's "no forwards" restriction (noforwards) on the client side, merged from
 * the standalone com.tvx.fwdpatch module (TVX-FwdPatch 2.1).
 *
 * The two hooks that overlap with RemoveSavingLimit (s07.w() -> true, x87.m2(Chat) -> false)
 * stay there; this class adds the remaining ones:
 *   - vr1.z7()                      -> false  ChatActivity.hasSelectedNoforwardsMessage
 *   - x87.Q2(TLRPC$UserFull)        -> false  MessagesController, user-level noforwards check
 *   - TLRPC$Message.TLdeserialize   -> afterwards field noforwards = false
 *   - TLRPC$Chat.TLdeserialize      -> afterwards field noforwards = false (3-arg and 4-arg)
 *   - TLRPC$UserFull.TLdeserialize  -> afterwards noforwards_peer_enabled / noforwards_my_enabled = false
 *
 * Short class names (vr1, x87) are valid only for Telegram 13.4.6 / 74211.
 */
public final class ForwardPatch {

    private ForwardPatch() {
    }

    public static void install(XposedModule module, ClassLoader cl) {
        try {
            Class<?> vr1 = Class.forName("vr1", false, cl);
            Method z7 = vr1.getDeclaredMethod("z7");
            hookConst(module, z7, Boolean.FALSE, "ChatActivity.hasSelectedNoforwardsMessage(vr1.z7)");
        } catch (Throwable t) {
            log(module, "ForwardPatch: vr1.z7 失败: " + t);
        }

        try {
            Class<?> x87 = Class.forName("x87", false, cl);
            Class<?> userFull = Class.forName("org.telegram.tgnet.TLRPC$UserFull", false, cl);
            Method q2 = x87.getDeclaredMethod("Q2", userFull);
            hookConst(module, q2, Boolean.FALSE, "MessagesController.Q2(UserFull)");
        } catch (Throwable t) {
            log(module, "ForwardPatch: x87.Q2 失败: " + t);
        }

        hookAfterDeserialize(module, cl, "org.telegram.tgnet.TLRPC$Message",
                new String[]{"noforwards"}, false, "Message.TLdeserialize");
        hookAfterDeserialize(module, cl, "org.telegram.tgnet.TLRPC$Chat",
                new String[]{"noforwards"}, true, "Chat.TLdeserialize");
        hookAfterDeserialize(module, cl, "org.telegram.tgnet.TLRPC$UserFull",
                new String[]{"noforwards_peer_enabled", "noforwards_my_enabled"}, false, "UserFull.TLdeserialize");
    }

    private static void hookConst(XposedModule module, Method method, Boolean value, String label) {
        try {
            module.hook(method).intercept(new XposedInterface.Hooker() {
                @Override
                public Object intercept(XposedInterface.Chain chain) {
                    return value;
                }
            });
            log(module, "ForwardPatch: 已 hook " + label + " -> " + value);
        } catch (Throwable t) {
            log(module, "ForwardPatch: FAILED " + label + ": " + t);
        }
    }

    private static void hookAfterDeserialize(XposedModule module, ClassLoader cl, String className,
                                             String[] fields, boolean fourArg, String label) {
        try {
            Class<?> cls = Class.forName(className, false, cl);
            Class<?> isd = Class.forName("org.telegram.tgnet.InputSerializedData", false, cl);
            Method m3 = cls.getDeclaredMethod("TLdeserialize", isd, int.class, boolean.class);
            hookAfter(module, m3, fields, label);
            if (fourArg) {
                Method m4 = cls.getDeclaredMethod("TLdeserialize", isd, int.class, boolean.class, boolean.class);
                hookAfter(module, m4, fields, label + "(4-arg)");
            }
        } catch (Throwable t) {
            log(module, "ForwardPatch: FAILED " + label + ": " + t);
        }
    }

    private static void hookAfter(XposedModule module, Executable method, String[] fields, String label) {
        try {
            module.hook(method).intercept(new XposedInterface.Hooker() {
                @Override
                public Object intercept(XposedInterface.Chain chain) throws Throwable {
                    Object result = chain.proceed();
                    if (result != null) {
                        for (String name : fields) {
                            try {
                                Field f = result.getClass().getField(name);
                                f.setBoolean(result, false);
                            } catch (Throwable ignored) {
                            }
                        }
                    }
                    return result;
                }
            });
            log(module, "ForwardPatch: 已 hook " + label);
        } catch (Throwable t) {
            log(module, "ForwardPatch: FAILED " + label + ": " + t);
        }
    }

    private static void log(XposedModule module, String msg) {
        try {
            module.log(50, "TeleVipX", msg);
        } catch (Throwable ignored) {
        }
    }
}
