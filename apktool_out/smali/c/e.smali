.class public final Lc/e;
.super LB/d;
.source "SourceFile"


# virtual methods
.method public final c(Lc/g;Lc/c;)Z
    .locals 2

    sget-object v0, Lc/c;->b:Lc/c;

    monitor-enter p1

    :try_start_0
    iget-object v1, p1, Lc/g;->b:Lc/c;

    if-ne v1, p2, :cond_0

    iput-object v0, p1, Lc/g;->b:Lc/c;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_0
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public final d(Lc/g;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    monitor-enter p1

    :try_start_0
    iget-object v0, p1, Lc/g;->a:Ljava/lang/Object;

    if-ne v0, p2, :cond_0

    iput-object p3, p1, Lc/g;->a:Ljava/lang/Object;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_0
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public final e(Lc/g;Lc/f;Lc/f;)Z
    .locals 1

    monitor-enter p1

    :try_start_0
    iget-object v0, p1, Lc/g;->c:Lc/f;

    if-ne v0, p2, :cond_0

    iput-object p3, p1, Lc/g;->c:Lc/f;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_0
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public final m(Lc/f;Lc/f;)V
    .locals 0

    iput-object p2, p1, Lc/f;->b:Lc/f;

    return-void
.end method

.method public final n(Lc/f;Ljava/lang/Thread;)V
    .locals 0

    iput-object p2, p1, Lc/f;->a:Ljava/lang/Thread;

    return-void
.end method
