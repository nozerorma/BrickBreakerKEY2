.class public final Lc/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Lc/f;


# instance fields
.field public volatile a:Ljava/lang/Thread;

.field public volatile b:Lc/f;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc/f;->c:Lc/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lc/g;->f:LB/d;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, LB/d;->n(Lc/f;Ljava/lang/Thread;)V

    return-void
.end method
