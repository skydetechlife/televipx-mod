.class final Lcom/tvx/RemoveSavingLimit;
.super Ljava/lang/Object;
.source "RemoveSavingLimit.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hookCanForward(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 2

    .line 43
    const-string v0, "s07"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-nez p1, :cond_0

    .line 45
    const-string p1, "RemoveSaving: MessageObject(w07) \u672a\u627e\u5230\uff0c\u8df3\u8fc7 canForwardMessage"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 48
    new-array v0, v0, [Ljava/lang/Class;

    const-string v1, "w"

    invoke-static {p1, v1, v0}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 49
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {p0, p1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lcom/tvx/RemoveSavingLimit$1;

    invoke-direct {v0}, Lcom/tvx/RemoveSavingLimit$1;-><init>()V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 54
    const-string p1, "RemoveSaving: \u5df2 hook w07.w()Z -> true (canForwardMessage)"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 50
    :cond_2
    :goto_0
    const-string p1, "RemoveSaving: canForwardMessage(w()Z) \u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void
.end method

.method private static hookIsChatNoForwards(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 3

    .line 26
    const-string v0, "x87"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 27
    const-string v1, "org.telegram.tgnet.TLRPC$Chat"

    invoke-static {p1, v1}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 32
    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "m2"

    invoke-static {v0, p1, v1}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 33
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 37
    :cond_1
    invoke-virtual {p0, p1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lcom/tvx/RemoveSavingLimit$0;

    invoke-direct {v0}, Lcom/tvx/RemoveSavingLimit$0;-><init>()V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 38
    const-string p1, "RemoveSaving: \u5df2 hook d97.m2(Chat)Z -> false (isChatNoForwards)"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 34
    :cond_2
    :goto_0
    const-string p1, "RemoveSaving: isChatNoForwards(m2) \u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 29
    :cond_3
    :goto_1
    const-string p1, "RemoveSaving: MessagesController \u6216 TLRPC$Chat \u672a\u627e\u5230\uff0c\u8df3\u8fc7 isChatNoForwards"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void
.end method

.method static install(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/tvx/RemoveSavingLimit;->hookIsChatNoForwards(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V

    .line 21
    invoke-static {p0, p1}, Lcom/tvx/RemoveSavingLimit;->hookCanForward(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method static synthetic lambda$hookCanForward$1(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 53
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic lambda$hookIsChatNoForwards$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 37
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method
