.class public final synthetic Li/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/k;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Li/d;


# direct methods
.method public synthetic constructor <init>(Li/d;I)V
    .locals 0

    iput p2, p0, Li/a;->a:I

    iput-object p1, p0, Li/a;->b:Li/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Li/a;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Li/a;->b:Li/d;

    check-cast p1, Ljava/util/List;

    iput-object p1, v0, Li/d;->f:Ljava/util/List;

    if-nez p1, :cond_0

    const-string p1, "COULDN\'T REACH LEADERBOARD"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iput-object p1, v0, Li/d;->g:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, v0, Li/d;->h:F

    sget-object p1, Lo/b;->a:Lo/b;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Li/a;->b:Li/d;

    iget-object p1, p1, Li/d;->a:Le/f;

    iget-object p1, p1, Le/f;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "upload_pending"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    sget-object p1, Lo/b;->a:Lo/b;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 4

    iget-object v0, p0, Li/a;->b:Li/d;

    iget-object v1, v0, Li/d;->e:Lm/c;

    new-instance v2, Li/a;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Li/a;-><init>(Li/d;I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v1, Lm/c;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lm/c;->c:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Le/a;

    invoke-direct {v0, v1, v2}, Le/a;-><init>(Lm/c;Li/a;)V

    iget-object v1, v1, Lm/c;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Li/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method
