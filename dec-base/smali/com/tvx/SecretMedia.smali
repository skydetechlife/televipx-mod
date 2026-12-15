.class final Lcom/tvx/SecretMedia;
.super Ljava/lang/Object;
.source "SecretMedia.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hookClosePhoto(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 3

    .line 58
    const-string v0, "org.telegram.ui.SecretMediaViewer"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-nez p1, :cond_0

    .line 60
    const-string p1, "SecretMedia: SecretMediaViewer \u672a\u627e\u5230\uff0c\u8df3\u8fc7 closePhoto"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 63
    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-string v1, "c"

    invoke-static {p1, v1, v0}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 64
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    invoke-virtual {p0, p1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lcom/tvx/SecretMedia$1;

    invoke-direct {v0}, Lcom/tvx/SecretMedia$1;-><init>()V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 74
    const-string p1, "SecretMedia: \u5df2 hook SecretMediaViewer.c(Z,Z)Z -> false (closePhoto)"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 65
    :cond_2
    :goto_0
    const-string p1, "SecretMedia: closePhoto(c(Z,Z)Z) \u7b7e\u540d\u4e0d\u7b26\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void
.end method

.method private static hookIsSecretMedia(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 8

    .line 35
    const-string v0, "s07"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-nez p1, :cond_0

    .line 37
    const-string p1, "SecretMedia: MessageObject(w07) \u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 41
    :cond_0
    const-string v0, "l4"

    const-string v1, "n5"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v2, v4, :cond_3

    aget-object v4, v0, v2

    .line 42
    new-array v5, v1, [Ljava/lang/Class;

    invoke-static {p1, v4, v5}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 43
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_2

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 47
    :cond_1
    invoke-virtual {p0, v5}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v5

    new-instance v6, Lcom/tvx/SecretMedia$0;

    invoke-direct {v6}, Lcom/tvx/SecretMedia$0;-><init>()V

    invoke-interface {v5, v6}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    add-int/lit8 v3, v3, 0x1

    .line 49
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "SecretMedia: \u5df2 hook w07."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "()Z -> false (isSecretMedia)"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    goto :goto_2

    .line 44
    :cond_2
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "SecretMedia: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "()Z \u7b7e\u540d\u4e0d\u7b26\uff0c\u8df3\u8fc7"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-nez v3, :cond_4

    .line 52
    const-string p1, "SecretMedia: isSecretMedia \u672a\u6210\u529f\u5b89\u88c5"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method static install(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lcom/tvx/SecretMedia;->hookIsSecretMedia(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V

    .line 25
    invoke-static {p0, p1}, Lcom/tvx/SecretMedia;->hookClosePhoto(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method static synthetic lambda$hookClosePhoto$1(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 70
    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    .line 72
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic lambda$hookIsSecretMedia$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 47
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method
