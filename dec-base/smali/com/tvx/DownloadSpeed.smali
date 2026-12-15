.class final Lcom/tvx/DownloadSpeed;
.super Ljava/lang/Object;
.source "DownloadSpeed.java"


# static fields
.field private static final MAX_FILE_SIZE:J = 0x7d000000L

.field private static final TARGET_CHUNK:I = 0x80000

.field private static final TARGET_REQUESTS:I = 0x8


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static boost(Ljava/lang/Object;)V
    .locals 9

    if-nez p0, :cond_0

    goto/16 :goto_5

    .line 59
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_5

    aget-object v6, v1, v4

    .line 65
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v7, v8, :cond_1

    goto :goto_2

    .line 66
    :cond_1
    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 69
    :try_start_0
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    const/high16 v7, 0x20000

    const/high16 v8, 0x80000

    if-eq v5, v7, :cond_3

    if-ne v5, v8, :cond_2

    goto :goto_1

    :cond_2
    const/4 v7, 0x4

    if-ne v5, v7, :cond_4

    const/16 v5, 0x8

    .line 84
    invoke-virtual {v6, p0, v5}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    goto :goto_2

    .line 76
    :cond_3
    :goto_1
    invoke-virtual {v6, p0, v8}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 91
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    :goto_3
    if-ge v3, v1, :cond_9

    aget-object v2, v0, v3

    .line 92
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v4, v6, :cond_6

    goto :goto_4

    .line 93
    :cond_6
    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 95
    :try_start_1
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    const/16 v6, 0x4000

    if-eq v4, v6, :cond_7

    const/16 v6, 0xf00

    if-eq v4, v6, :cond_7

    const/16 v6, 0x1000

    if-ne v4, v6, :cond_8

    :cond_7
    const/16 v4, 0xfa0

    .line 98
    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_9
    :goto_5
    return-void
.end method

.method static install(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V
    .locals 2

    .line 33
    const-string v0, "j74"

    invoke-static {p1, v0}, Lcom/tvx/Rf;->cls(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-nez p1, :cond_0

    .line 35
    const-string p1, "DownloadSpeed: FileLoadOperation(l74) \u672a\u627e\u5230\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 39
    new-array v0, v0, [Ljava/lang/Class;

    const-string v1, "r"

    invoke-static {p1, v1, v0}, Lcom/tvx/Rf;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 40
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {p0, p1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lcom/tvx/DownloadSpeed$0;

    invoke-direct {v0}, Lcom/tvx/DownloadSpeed$0;-><init>()V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 53
    const-string p1, "DownloadSpeed: \u5df2 hook l74.r()V\uff0c\u4e0b\u8f7d\u53c2\u6570\u62c9\u5230 512KB/8"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void

    .line 41
    :cond_2
    :goto_0
    const-string p1, "DownloadSpeed: updateParams(r()V) \u672a\u627e\u5230\u6216\u7b7e\u540d\u4e0d\u7b26\uff0c\u8df3\u8fc7"

    invoke-static {p0, p1}, Lcom/tvx/Features;->log(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$install$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 46
    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 48
    :try_start_0
    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/tvx/DownloadSpeed;->boost(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method
