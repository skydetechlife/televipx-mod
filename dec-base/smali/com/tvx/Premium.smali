.class final Lcom/tvx/Premium;
.super Ljava/lang/Object;
.source "Premium.java"


# static fields
.field private static volatile sInstalled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 7

    .line 22
    sget-boolean v0, Lcom/tvx/Premium;->sInstalled:Z

    if-eqz v0, :cond_0

    return-void

    .line 24
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Premium: cl="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    .line 27
    const-string v0, "e7c"

    const-string v1, "org.telegram.messenger.UserConfig"

    const-string v2, "a6c"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_3

    .line 34
    aget-object v3, v0, v2

    .line 35
    invoke-static {p1, v3}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 36
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Premium: \u5c1d\u8bd5 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_1

    const-string v6, "\u547d\u4e2d"

    goto :goto_1

    :cond_1
    const-string v6, "null"

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    move-object v4, v3

    :goto_2
    if-nez v4, :cond_4

    .line 44
    const-string p1, "Premium: UserConfig \u5168\u90e8\u5019\u9009\u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 47
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Premium: \u4f7f\u7528\u7c7b "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    .line 49
    const-string p1, "p"

    new-array v0, v1, [Ljava/lang/Class;

    invoke-static {v4, p1, v0}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-nez p1, :cond_5

    .line 51
    const-string p1, "Premium: UserConfig#p \u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 56
    :cond_5
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_7

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_6

    goto :goto_3

    .line 61
    :cond_6
    invoke-virtual {p0, p1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lcom/tvx/Premium$0;

    invoke-direct {v0}, Lcom/tvx/Premium$0;-><init>()V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    const/4 p1, 0x1

    .line 63
    sput-boolean p1, Lcom/tvx/Premium;->sInstalled:Z

    .line 64
    const-string p1, "Premium: \u5df2 hook UserConfig#p()Z -> true"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 57
    :cond_7
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Premium: \u65b9\u6cd5\u7b7e\u540d\u4e0d\u7b26("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")\uff0c\u8df3\u8fc7"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$install$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 61
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method
