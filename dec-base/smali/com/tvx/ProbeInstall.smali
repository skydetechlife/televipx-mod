.class final Lcom/tvx/ProbeInstall;
.super Ljava/lang/Object;
.source "ProbeInstall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tvx/ProbeInstall$JavaMethod;
    }
.end annotation


# static fields
.field static final PROBE:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/github/libxposed/api/XposedModule;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 33
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[Probe] "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": \u7c7b\u672a\u627e\u5230"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 37
    :cond_0
    invoke-static {p2}, Lcom/tvx/ProbeInstall;->methodsOf(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tvx/ProbeInstall$JavaMethod;

    .line 38
    iget-object v1, v0, Lcom/tvx/ProbeInstall$JavaMethod;->name:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 39
    iget-object p2, v0, Lcom/tvx/ProbeInstall$JavaMethod;->method:Ljava/lang/reflect/Method;

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 43
    :goto_0
    invoke-static {p0, p1, p2, p4}, Lcom/tvx/Probe;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/reflect/Method;Z)V

    return-void
.end method

.method static installAll(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 6

    .line 19
    const-string v0, "e7c"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isPremium"

    const-string v2, "p"

    const/4 v3, 0x0

    invoke-static {p0, v1, v0, v2, v3}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    .line 21
    const-string v0, "d97"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isChatNoForwards"

    const-string v2, "m2"

    const/4 v4, 0x1

    invoke-static {p0, v1, v0, v2, v4}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    .line 22
    const-string v0, "w07"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "w"

    const-string v5, "canForwardMessage"

    invoke-static {p0, v5, v1, v2, v3}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    .line 24
    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "l4"

    const-string v5, "isSecretMedia_l4"

    invoke-static {p0, v5, v1, v2, v3}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    .line 25
    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "n5"

    const-string v2, "isSecretMedia_n5"

    invoke-static {p0, v2, v0, v1, v3}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    .line 26
    const-string v0, "org.telegram.ui.SecretMediaViewer"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    const-string v2, "closePhoto"

    invoke-static {p0, v2, v0, v1, v4}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    .line 28
    const-string v0, "gba"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "s"

    const-string v1, "isAppUpdateAvailable"

    invoke-static {p0, v1, p1, v0, v3}, Lcom/tvx/ProbeInstall;->attach(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Z)V

    return-void
.end method

.method private static methodsOf(Ljava/lang/Class;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/List<",
            "Lcom/tvx/ProbeInstall$JavaMethod;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 49
    new-instance v4, Lcom/tvx/ProbeInstall$JavaMethod;

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Lcom/tvx/ProbeInstall$JavaMethod;-><init>(Ljava/lang/String;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
