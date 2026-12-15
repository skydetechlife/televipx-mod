.class public Lcom/tvx/Entry;
.super Lio/github/libxposed/api/XposedModule;
.source "Entry.java"


# static fields
.field static final TAG:Ljava/lang/String; = "TeleVipX"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    return-void
.end method


# virtual methods
.method public onPackageReady(Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;)V
    .locals 5

    .line 23
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 24
    const-string v1, "org.telegram.messenger.web"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "org.telegram.messenger"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    :goto_0
    const/4 v1, -0x1

    .line 30
    :try_start_0
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 32
    const-class v3, Landroid/content/pm/ApplicationInfo;

    const-string v4, "longVersionCode"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 33
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    long-to-int v1, v1

    .line 38
    :catchall_0
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "packageReady pkg="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " versionCode="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " expect=74219/74211"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x32

    const-string v3, "TeleVipX"

    invoke-virtual {p0, v2, v3, v0}, Lcom/tvx/Entry;->log(ILjava/lang/String;Ljava/lang/String;)V

    const v0, 0x121eb

    if-eq v1, v0, :cond_3

    const v0, 0x121e3

    if-eq v1, v0, :cond_3

    .line 42
    const-string p1, "\u7248\u672c\u4e0d\u5339\u914d\uff0c\u5168\u90e8\u529f\u80fd\u8df3\u8fc7\uff08\u672c\u6a21\u5757\u53ea\u9002\u914d 74219\uff09"

    invoke-virtual {p0, v2, v3, p1}, Lcom/tvx/Entry;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 47
    :cond_3
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/tvx/Features;->runAll(Lio/github/libxposed/api/XposedModule;Ljava/lang/ClassLoader;)V

    return-void
.end method
