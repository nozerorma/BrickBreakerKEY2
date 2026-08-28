.class public final Lz/c;
.super Lz/a;
.source "SourceFile"


# instance fields
.field public final b:Lz/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lz/e;-><init>()V

    new-instance v0, Lz/b;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lz/c;->b:Lz/b;

    return-void
.end method


# virtual methods
.method public final e()Ljava/util/Random;
    .locals 2

    iget-object v0, p0, Lz/c;->b:Lz/b;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get(...)"

    invoke-static {v0, v1}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Random;

    return-object v0
.end method
