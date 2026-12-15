package com.tvx;

import java.lang.reflect.Field;

/**
 * Rewrites only FileLoadOperation's (j74) four download-parameter fields, addressed by name.
 *
 * TG 13.4.6 / 74211 (j74):
 *   n = chunk size        (0x20000 small / 0x80000 big)
 *   o,p = request counts  (byte: 4 small / 8 big)
 *   q = 0x7d000000 / n    (request cap derived from the chunk size)
 *
 * The stock module instead walked every int field and rewrote values 4->8, 0x4000/0xf00/0x1000->0xfa0,
 * 0x20000/0x80000->0x80000, which also hit progress counters and left downloads stuck
 * (photos showing the grey placeholder with a white cross).
 */
public final class SpeedBoost {

    private static final int CHUNK = 0x80000;                 // 512 KB
    private static final int REQUESTS = 8;
    private static final int CAP = 0x7d000000 / CHUNK;        // 4000

    private SpeedBoost() {
    }

    /** @return a one-line report for the module log, never null. */
    public static String apply(Object op) {
        if (op == null) {
            return "DownloadSpeed: op=null, skipped";
        }
        try {
            Class<?> cls = op.getClass();

            Field fj = find(cls, "j");
            boolean story;
            try {
                story = fj != null && fj.getBoolean(op);
            } catch (Throwable t) {
                story = false;
            }

            Field fn = find(cls, "n");
            int oldChunk = -1;
            if (fn != null) {
                try {
                    oldChunk = fn.getInt(op);
                } catch (Throwable ignored) {
                }
            }

            setByte(cls, "o", op, REQUESTS);
            setByte(cls, "p", op, REQUESTS);

            if (!story && fn != null) {
                fn.setInt(op, CHUNK);
                Field fq = find(cls, "q");
                if (fq != null) {
                    fq.setInt(op, CAP);
                }
            }
            return "DownloadSpeed: n/o/p/q ok, oldChunk=" + oldChunk + " story=" + story
                    + " -> 512KB/" + REQUESTS;
        } catch (Throwable t) {
            return "DownloadSpeed: boost failed " + t;
        }
    }

    private static Field find(Class<?> cls, String name) {
        Class<?> k = cls;
        while (k != null) {
            try {
                Field f = k.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException e) {
                k = k.getSuperclass();
            } catch (Throwable t) {
                return null;
            }
        }
        return null;
    }

    private static void setByte(Class<?> cls, String name, Object op, int value) {
        Field f = find(cls, name);
        if (f == null) {
            return;
        }
        try {
            f.setByte(op, (byte) value);
        } catch (Throwable ignored) {
        }
    }
}
