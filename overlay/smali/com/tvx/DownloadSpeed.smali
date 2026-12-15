.class final Lcom/tvx/DownloadSpeed;
.super Ljava/lang/Object;
.source "DownloadSpeed.java"


# static fields
.field private static sFires:I

.field private static sLogs:I

.field private static sModule:Lio/github/libxposed/api/XposedModule;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# The field work itself lives in com.tvx.SpeedBoost (compiled Java, shipped as classes2.dex),
# so this file only hooks FileLoadOperation.r()V and hands the instance over.
.method private static boost(Ljava/lang/Object;)V
    .locals 4

    invoke-static {p0}, Lcom/tvx/SpeedBoost;->apply(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :ret

    sget v1, Lcom/tvx/DownloadSpeed;->sLogs:I

    const/16 v2, 0x8

    if-ge v1, v2, :ret

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/tvx/DownloadSpeed;->sLogs:I

    sget-object v3, Lcom/tvx/DownloadSpeed;->sModule:Lio/github/libxposed/api/XposedModule;

    if-eqz v3, :ret

    invoke-static {v3, v0}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    :ret
    return-void
.end method


.method private static logFire()V
    .locals 4

    sget v0, Lcom/tvx/DownloadSpeed;->sFires:I

    const/4 v1, 0x3

    if-ge v0, v1, :ret

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/tvx/DownloadSpeed;->sFires:I

    sget-object v2, Lcom/tvx/DownloadSpeed;->sModule:Lio/github/libxposed/api/XposedModule;

    if-eqz v2, :ret

    const-string v3, "DownloadSpeed: hook fired"

    invoke-static {v2, v3}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    :ret
    return-void
.end method


.method static install(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 2

    sput-object p0, Lcom/tvx/DownloadSpeed;->sModule:Lio/github/libxposed/api/XposedModule;

    const-string v0, "j74"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "DownloadSpeed: FileLoadOperation(j74) \u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-string v1, "r"

    invoke-static {p1, v1, v0}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lcom/tvx/DownloadSpeed$0;

    invoke-direct {v0}, Lcom/tvx/DownloadSpeed$0;-><init>()V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    const-string p1, "DownloadSpeed: \u5df2 hook j74.r()V\uff08\u4ec5\u62fe n/o/p/q \u2192 512KB/8\uff09"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "DownloadSpeed: updateParams(r()V) \u672a\u627e\u5230\u6216\u7b7e\u540d\u4e0d\u7b26\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void
.end method


.method static synthetic lambda$install$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    invoke-static {}, Lcom/tvx/DownloadSpeed;->logFire()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    :try_start_1
    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/tvx/DownloadSpeed;->boost(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    :catchall_1
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method
