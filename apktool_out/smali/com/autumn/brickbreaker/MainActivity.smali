.class public final Lcom/autumn/brickbreaker/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# instance fields
.field public a:Li/d;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    # KEY2: immersive full-screen so the playfield is not clipped by the nav bar.
    invoke-virtual {p0}, Lcom/autumn/brickbreaker/MainActivity;->o()V

    new-instance p1, Li/d;

    invoke-direct {p1, p0}, Li/d;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/autumn/brickbreaker/MainActivity;->a:Li/d;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/autumn/brickbreaker/MainActivity;->a:Li/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_0
    invoke-static {}, Ly/c;->f()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final o()V
    .locals 2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/autumn/brickbreaker/MainActivity;->o()V

    :cond_0
    return-void
.end method

.method public final onDestroy()V
    .locals 4

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/autumn/brickbreaker/MainActivity;->a:Li/d;

    if-eqz v0, :cond_1

    iget-object v0, v0, Li/d;->b:Lj/a;

    iget-object v0, v0, Lj/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "next(...)"

    invoke-static {v2, v3}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/media/AudioTrack;

    :try_start_0
    invoke-virtual {v2}, Landroid/media/AudioTrack;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void

    :cond_1
    invoke-static {}, Ly/c;->f()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final onPause()V
    .locals 5

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget-object v0, p0, Lcom/autumn/brickbreaker/MainActivity;->a:Li/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v2, v0, Li/d;->m:Li/e;

    iget-object v3, v2, Li/e;->a:Li/f;

    sget-object v4, Li/f;->g:Li/f;

    if-ne v3, v4, :cond_1

    iget-object v3, v0, Li/d;->c:Ll/g;

    iget-object v3, v3, Ll/g;->b:Ll/i;

    sget-object v4, Ll/i;->c:Ll/i;

    if-eq v3, v4, :cond_0

    sget-object v4, Ll/i;->b:Ll/i;

    if-ne v3, v4, :cond_1

    :cond_0
    sget-object v3, Li/f;->f:Li/f;

    invoke-virtual {v2, v3}, Li/e;->b(Li/f;)V

    :cond_1
    const/4 v2, 0x0

    iput-boolean v2, v0, Li/d;->w:Z

    iget-object v2, v0, Li/d;->v:Ljava/lang/Thread;

    if-eqz v2, :cond_2

    const-wide/16 v3, 0x1f4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Thread;->join(J)V

    :cond_2
    iput-object v1, v0, Li/d;->v:Ljava/lang/Thread;

    return-void

    :cond_3
    invoke-static {}, Ly/c;->f()V

    throw v1
.end method

.method public final onResume()V
    .locals 3

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/autumn/brickbreaker/MainActivity;->a:Li/d;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, Li/d;->x:Z

    if-eqz v1, :cond_0

    iget-object v1, v0, Li/d;->v:Ljava/lang/Thread;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Li/d;->w:Z

    new-instance v1, Ljava/lang/Thread;

    const-string v2, "GameLoop"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    iput-object v1, v0, Li/d;->v:Ljava/lang/Thread;

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Ly/c;->f()V

    const/4 v0, 0x0

    throw v0
.end method
