.class final Lcom/tvx/ProbeInstall$JavaMethod;
.super Ljava/lang/Object;
.source "ProbeInstall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tvx/ProbeInstall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "JavaMethod"
.end annotation


# instance fields
.field final method:Ljava/lang/reflect/Method;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/tvx/ProbeInstall$JavaMethod;->name:Ljava/lang/String;

    .line 60
    iput-object p2, p0, Lcom/tvx/ProbeInstall$JavaMethod;->method:Ljava/lang/reflect/Method;

    return-void
.end method
