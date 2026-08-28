.class public final synthetic Li/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/k;
.implements Ljava/io/Serializable;


# instance fields
.field public transient a:Li/c;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Class;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:I

.field public final h:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li/c;->b:Ljava/lang/Object;

    const-class p1, Li/d;

    iput-object p1, p0, Li/c;->c:Ljava/lang/Class;

    const-string p1, "handleEvent"

    iput-object p1, p0, Li/c;->d:Ljava/lang/String;

    const-string p1, "handleEvent(Lcom/autumn/brickbreaker/engine/GameEvent;)V"

    iput-object p1, p0, Li/c;->e:Ljava/lang/String;

    iput-boolean v0, p0, Li/c;->f:Z

    const/4 p1, 0x1

    iput p1, p0, Li/c;->g:I

    iput v0, p0, Li/c;->h:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ll/h;

    const-string v0, "p0"

    invoke-static {p1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Li/c;->b:Ljava/lang/Object;

    check-cast v0, Li/d;

    iget-object v1, v0, Li/d;->b:Lj/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v2, v1, Lj/a;->b:Z

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v1, Lj/a;->a:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioTrack;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    monitor-enter v1

    :try_start_0
    invoke-virtual {v1}, Landroid/media/AudioTrack;->pause()V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/media/AudioTrack;->setPlaybackHeadPosition(I)I

    invoke-virtual {v1}, Landroid/media/AudioTrack;->play()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1

    throw p1

    :catch_0
    :goto_0
    monitor-exit v1

    :goto_1
    sget-object v1, Ll/h;->i:Ll/h;

    if-eq p1, v1, :cond_2

    sget-object v1, Ll/h;->j:Ll/h;

    if-ne p1, v1, :cond_3

    :cond_2
    iget-object p1, v0, Li/d;->c:Ll/g;

    iget p1, p1, Ll/g;->h:I

    iget-object v1, v0, Li/d;->a:Le/f;

    invoke-virtual {v1}, Le/f;->d()I

    move-result v1

    if-le p1, v1, :cond_3

    iget-object p1, v0, Li/d;->a:Le/f;

    iget-object v1, v0, Li/d;->c:Ll/g;

    iget v1, v1, Ll/g;->h:I

    iget-object p1, p1, Le/f;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "hiscore"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0}, Li/d;->l()V

    :cond_3
    sget-object p1, Lo/b;->a:Lo/b;

    return-object p1
.end method

.method public final b()Ly/a;
    .locals 2

    iget-object v0, p0, Li/c;->c:Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    iget-boolean v1, p0, Li/c;->f:Z

    if-eqz v1, :cond_1

    sget-object v1, Ly/f;->a:Ly/g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ly/d;

    invoke-direct {v1, v0}, Ly/d;-><init>(Ljava/lang/Class;)V

    :goto_0
    move-object v0, v1

    goto :goto_1

    :cond_1
    sget-object v1, Ly/f;->a:Ly/g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ly/b;

    invoke-direct {v1, v0}, Ly/b;-><init>(Ljava/lang/Class;)V

    goto :goto_0

    :goto_1
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Li/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast p1, Li/c;

    iget-object v1, p1, Li/c;->d:Ljava/lang/String;

    iget-object v3, p0, Li/c;->d:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Li/c;->e:Ljava/lang/String;

    iget-object v3, p1, Li/c;->e:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Li/c;->h:I

    iget v3, p1, Li/c;->h:I

    if-ne v1, v3, :cond_1

    iget v1, p0, Li/c;->g:I

    iget v3, p1, Li/c;->g:I

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Li/c;->b:Ljava/lang/Object;

    iget-object v3, p1, Li/c;->b:Ljava/lang/Object;

    invoke-static {v1, v3}, Ly/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Li/c;->b()Ly/a;

    move-result-object v1

    invoke-virtual {p1}, Li/c;->b()Ly/a;

    move-result-object p1

    invoke-static {v1, p1}, Ly/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    return v0

    :cond_2
    instance-of v0, p1, Li/c;

    if-eqz v0, :cond_4

    iget-object v0, p0, Li/c;->a:Li/c;

    if-nez v0, :cond_3

    sget-object v0, Ly/f;->a:Ly/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, p0, Li/c;->a:Li/c;

    move-object v0, p0

    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_4
    return v2
.end method

.method public final hashCode()I
    .locals 2

    invoke-virtual {p0}, Li/c;->b()Ly/a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Li/c;->b()Ly/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    :goto_0
    iget-object v1, p0, Li/c;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Li/c;->e:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Li/c;->a:Li/c;

    if-nez v0, :cond_0

    sget-object v0, Ly/f;->a:Ly/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, p0, Li/c;->a:Li/c;

    move-object v0, p0

    :cond_0
    if-eq v0, p0, :cond_1

    invoke-virtual {v0}, Li/c;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const-string v0, "<init>"

    iget-object v1, p0, Li/c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "constructor (Kotlin reflection is not available)"

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "function "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (Kotlin reflection is not available)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
