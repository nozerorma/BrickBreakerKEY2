.class public final Li/d;
.super Landroid/view/SurfaceView;
.source "SourceFile"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;
.implements Ljava/lang/Runnable;


# instance fields
.field public A:Z

.field public final a:Le/f;

.field public final b:Lj/a;

.field public final c:Ll/g;

.field public final d:Ljava/lang/Object;

.field public final e:Lm/c;

.field public volatile f:Ljava/util/List;

.field public volatile g:Ljava/lang/String;

.field public h:F

.field public i:F

.field public j:F

.field public k:Z

.field public final l:Ln/a;

.field public final m:Li/e;

.field public n:F

.field public o:F

.field public p:F

.field public volatile q:F

.field public volatile r:F

.field public volatile s:J

.field public t:I

.field public u:J

.field public v:Ljava/lang/Thread;

.field public volatile w:Z

.field public x:Z

.field public volatile y:J

.field public volatile z:J

.field public ka:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 10

    const/4 v0, 0x1

    const-string v1, "context"

    invoke-static {p1, v1}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    new-instance v1, Le/f;

    invoke-direct {v1, p1}, Le/f;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Li/d;->a:Le/f;

    new-instance v2, Lj/a;

    invoke-direct {v2}, Lj/a;-><init>()V

    const-string v3, "muted"

    iget-object v1, v1, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v2, Lj/a;->b:Z

    iput-object v2, p0, Li/d;->b:Lj/a;

    new-instance v1, Ll/g;

    new-instance v2, Li/c;

    invoke-direct {v2, p0}, Li/c;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2}, Ll/g;-><init>(Li/c;)V

    iput-object v1, p0, Li/d;->c:Ll/g;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Li/d;->d:Ljava/lang/Object;

    new-instance v1, Lm/c;

    invoke-direct {v1, p1}, Lm/c;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Li/d;->e:Lm/c;

    const-string v1, ""

    iput-object v1, p0, Li/d;->g:Ljava/lang/String;

    new-instance v1, Ln/a;

    invoke-direct {v1}, Ln/a;-><init>()V

    const-string v2, "background_playfield.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v1, Ln/a;->k:[Landroid/graphics/Bitmap;

    aput-object v2, v3, v4

    const-string v2, "background_playfield_2.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v3, v0

    const-string v2, "background_playfield_3.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v3, v5

    const-string v2, "background_playfield_4.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v3, v5

    const-string v2, "background_playfield_5.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v5, 0x4

    aput-object v2, v3, v5

    const-string v2, "background_playfield_6.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v5, 0x5

    aput-object v2, v3, v5

    const-string v2, "background_hud.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->n:Landroid/graphics/Bitmap;

    const-string v2, "main-menu-bg.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->o:Landroid/graphics/Bitmap;

    const-string v2, "paddle.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->p:Landroid/graphics/Bitmap;

    const-string v2, "paddlelong.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->q:Landroid/graphics/Bitmap;

    const-string v2, "bricks.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->z:Landroid/graphics/Bitmap;

    const-string v2, "title.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->r:Landroid/graphics/Bitmap;

    const-string v2, "options-icon.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->s:Landroid/graphics/Bitmap;

    const-string v2, "skull.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->t:Landroid/graphics/Bitmap;

    const-string v2, "lifeheart.png"

    invoke-static {p1, v2}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ln/a;->u:Landroid/graphics/Bitmap;

    move v2, v4

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    add-int/lit8 v3, v2, 0x1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ball"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Ln/a;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v6, v1, Ln/a;->w:[Landroid/graphics/Bitmap;

    aput-object v5, v6, v2

    move v2, v3

    goto :goto_0

    :cond_0
    const-string v2, "chintzys.ttf"

    invoke-static {p1, v2}, Ln/a;->l(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v3, v1, Ln/a;->I:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v3, v1, Ln/a;->K:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_1
    const-string v2, "RETROTECH.ttf"

    invoke-static {p1, v2}, Ln/a;->l(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v3, v1, Ln/a;->J:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v3, v1, Ln/a;->L:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_2
    iput-object v1, p0, Li/d;->l:Ln/a;

    new-instance v1, Li/e;

    invoke-direct {v1}, Li/e;-><init>()V

    iput-object v1, p0, Li/d;->m:Li/e;

    iget-object v1, p0, Li/d;->a:Le/f;

    iget-object v1, v1, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    const-string v2, "trackpad_sensitivity"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Li/d;->n:F

    sget-object v1, Ll/l;->a:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lp/a;

    invoke-direct {v2}, Lp/a;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lp/a;->b:Ljava/util/List;

    new-instance v3, Ly/e;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v5, Ly/e;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "levels.txt"

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    const-string v7, "open(...)"

    invoke-static {v6, v7}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v7, LE/a;->a:Ljava/nio/charset/Charset;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-direct {v8, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    new-instance v6, Ljava/io/BufferedReader;

    const/16 v7, 0x2000

    invoke-direct {v6, v8, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    new-instance v7, Ll/j;

    invoke-direct {v7, v1, v2, v5, v3}, Ll/j;-><init>(Ljava/util/ArrayList;Lp/a;Ly/e;Ly/e;)V

    :try_start_0
    new-instance v8, Lv/b;

    invoke-direct {v8, v6}, Lv/b;-><init>(Ljava/io/BufferedReader;)V

    new-instance v9, LD/a;

    invoke-direct {v9, v8}, LD/a;-><init>(Lv/b;)V

    invoke-interface {v9}, LD/b;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v9}, Ll/j;->a(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto/16 :goto_3

    :cond_3
    const/4 v7, 0x0

    invoke-static {v6, v7}, LB/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v1, v2, v5, v3}, Ll/l;->a(Ljava/util/ArrayList;Lp/a;Ly/e;Ly/e;)V

    sput-object v1, Ll/l;->a:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ll/k;

    iget-boolean v5, v5, Ll/k;->b:Z

    xor-int/2addr v5, v0

    if-eqz v5, :cond_4

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    sput-object v2, Ll/l;->b:Ljava/util/List;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v0

    if-eqz v1, :cond_7

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Ll/l;->c:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0, v4}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    invoke-static {p1, v4}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setPointerIcon(Landroid/view/PointerIcon;)V

    iget-object p1, p0, Li/d;->c:Ll/g;

    iget-object v0, p0, Li/d;->a:Le/f;

    invoke-virtual {v0}, Le/f;->d()I

    move-result v0

    iput v0, p1, Ll/g;->h:I

    iget-object p1, p0, Li/d;->a:Le/f;

    const-string v0, "upload_pending"

    iget-object p1, p1, Le/f;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/SharedPreferences;

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Li/d;->a:Le/f;

    invoke-virtual {p1}, Le/f;->d()I

    move-result p1

    if-lez p1, :cond_6

    invoke-virtual {p0}, Li/d;->l()V

    :cond_6
    return-void

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "levels.txt contains no classic levels"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_3
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v6, p1}, LB/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static d(ILandroid/view/KeyEvent;)I
    .locals 3

    const/16 v0, 0x15

    const/4 v1, -0x1

    if-eq p0, v0, :cond_3

    const/16 v0, 0x16

    const/4 v2, 0x1

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1d

    if-eq p0, v0, :cond_3

    const/16 v0, 0x28

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result p0

    int-to-char p0, p0

    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    const/16 p1, 0x61

    if-eq p0, p1, :cond_1

    const/16 p1, 0x6c

    if-eq p0, p1, :cond_0

    const/16 p1, 0x70

    if-eq p0, p1, :cond_0

    const/16 p1, 0x71

    if-eq p0, p1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move v1, v2

    :cond_1
    :goto_0
    return v1

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method private final getCanSubmitScores()Z
    .locals 2

    iget-object v0, p0, Li/d;->e:Lm/c;

    iget-object v1, v0, Lm/c;->b:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v0, v0, Lm/c;->c:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final setBallStyle(I)V
    .locals 4

    iget-object v0, p0, Li/d;->a:Le/f;

    iget-object v1, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x7

    invoke-static {p1, v2, v3}, LB/d;->i(III)I

    move-result p1

    const-string v2, "ball_color"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0}, Le/f;->d()I

    move-result p1

    if-lez p1, :cond_0

    invoke-virtual {p0}, Li/d;->l()V

    :cond_0
    return-void
.end method

.method private final setBgChoice(I)V
    .locals 3

    iget-object v0, p0, Li/d;->a:Le/f;

    iget-object v0, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-static {p1, v1, v2}, LB/d;->i(III)I

    move-result p1

    const-string v1, "bg_choice"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 3

    iget-object v0, p0, Li/d;->m:Li/e;

    iget v0, v0, Li/e;->d:I

    const/4 v1, 0x0

    iget-object v2, p0, Li/d;->a:Le/f;

    if-nez v0, :cond_0

    const-string v0, "ball_color"

    iget-object v2, v2, Le/f;->a:Ljava/lang/Object;

    check-cast v2, Landroid/content/SharedPreferences;

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x8

    rem-int/lit8 v0, v0, 0x8

    invoke-direct {p0, v0}, Li/d;->setBallStyle(I)V

    goto :goto_0

    :cond_0
    const-string v0, "bg_choice"

    iget-object v2, v2, Le/f;->a:Ljava/lang/Object;

    check-cast v2, Landroid/content/SharedPreferences;

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x6

    rem-int/lit8 v0, v0, 0x6

    invoke-direct {p0, v0}, Li/d;->setBgChoice(I)V

    :goto_0
    return-void
.end method

.method public final b(I)V
    .locals 4

    iget v0, p0, Li/d;->n:F

    iget-object v1, p0, Li/d;->m:Li/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Li/e;->f(F)I

    move-result v0

    add-int/2addr v0, p1

    sget-object p1, Li/e;->h:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    xor-int v2, v0, v1

    neg-int v3, v0

    or-int/2addr v3, v0

    and-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0x1f

    and-int/2addr v1, v2

    add-int/2addr v0, v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iput p1, p0, Li/d;->n:F

    iget-object v0, p0, Li/d;->a:Le/f;

    iget-object v0, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "trackpad_sensitivity"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final c(I)V
    .locals 6

    iget-object v0, p0, Li/d;->m:Li/e;

    iget-object v1, v0, Li/e;->a:Li/f;

    sget-object v2, Li/f;->a:Li/f;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    iget v1, v0, Li/e;->b:I

    if-nez v1, :cond_0

    if-lez p1, :cond_0

    iput v4, v0, Li/e;->b:I

    goto :goto_1

    :cond_0
    if-ne v1, v4, :cond_7

    if-gez p1, :cond_7

    iput v3, v0, Li/e;->b:I

    goto :goto_1

    :cond_1
    sget-object v2, Li/f;->d:Li/f;

    if-ne v1, v2, :cond_2

    invoke-virtual {p0, p1}, Li/d;->a(I)V

    goto :goto_1

    :cond_2
    sget-object v2, Li/f;->b:Li/f;

    const/4 v5, 0x2

    if-ne v1, v2, :cond_3

    iget v2, v0, Li/e;->b:I

    if-ne v2, v5, :cond_3

    invoke-virtual {p0, p1}, Li/d;->b(I)V

    goto :goto_1

    :cond_3
    sget-object v2, Li/f;->f:Li/f;

    if-ne v1, v2, :cond_4

    iget v2, v0, Li/e;->b:I

    if-ne v2, v5, :cond_4

    invoke-virtual {p0, p1}, Li/d;->b(I)V

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_6

    const/4 v2, 0x4

    if-eq v1, v4, :cond_5

    const/4 v4, 0x5

    if-eq v1, v4, :cond_5

    goto :goto_0

    :cond_5
    move v3, v2

    goto :goto_0

    :cond_6
    iget-object v1, v0, Li/e;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v3, v1, 0x1

    :goto_0
    if-lez v3, :cond_7

    iget v1, v0, Li/e;->b:I

    add-int/2addr v1, p1

    add-int/2addr v1, v3

    rem-int/2addr v1, v3

    iput v1, v0, Li/e;->b:I

    :cond_7
    :goto_1
    return-void
.end method

.method public final e()V
    .locals 10

    iget-object v0, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->e:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    const/4 v0, 0x0

    iput-object v0, p0, Li/d;->f:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Li/d;->h:F

    iget-object v0, p0, Li/d;->e:Lm/c;

    iget-object v1, v0, Lm/c;->b:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v0, v0, Lm/c;->c:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v0, "LOADING..."

    iput-object v0, p0, Li/d;->g:Ljava/lang/String;

    new-instance v0, Li/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Li/a;-><init>(Li/d;I)V

    iget-object v1, p0, Li/d;->a:Le/f;

    const-string v2, "upload_pending"

    iget-object v1, v1, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Li/d;->getCanSubmitScores()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v4, p0, Li/d;->e:Lm/c;

    iget-object v1, p0, Li/d;->a:Le/f;

    invoke-virtual {v1}, Le/f;->c()Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Li/d;->a:Le/f;

    iget-object v1, v1, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    const-string v2, "username"

    const-string v6, "NOOB"

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v6, v1

    :goto_0
    iget-object v1, p0, Li/d;->a:Le/f;

    invoke-virtual {v1}, Le/f;->d()I

    move-result v7

    iget-object v1, p0, Li/d;->a:Le/f;

    const-string v2, "ball_color"

    iget-object v1, v1, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    new-instance v9, Li/b;

    invoke-direct {v9, p0, v0}, Li/b;-><init>(Li/d;Li/a;)V

    invoke-virtual/range {v4 .. v9}, Lm/c;->a(Ljava/lang/String;Ljava/lang/String;IILx/k;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Li/a;->b()V

    :goto_1
    return-void

    :cond_2
    const-string v0, "LEADERBOARD NOT CONFIGURED"

    iput-object v0, p0, Li/d;->g:Ljava/lang/String;

    return-void
.end method

.method public final f()V
    .locals 3

    iget-object v0, p0, Li/d;->c:Ll/g;

    iget-object v0, v0, Ll/g;->b:Ll/i;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Li/d;->m:Li/e;

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Li/f;->a:Li/f;

    invoke-virtual {v2, v0}, Li/e;->b(Li/f;)V

    goto :goto_0

    :cond_1
    sget-object v0, Li/f;->f:Li/f;

    invoke-virtual {v2, v0}, Li/e;->b(Li/f;)V

    :goto_0
    return-void
.end method

.method public final g(IZ)V
    .locals 2

    iget-object v0, p0, Li/d;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Li/d;->c:Ll/g;

    invoke-virtual {v1, p1, p2}, Ll/g;->o(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object p2, Li/f;->g:Li/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, p1, Li/e;->a:Li/f;

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final h()V
    .locals 3

    iget-object v0, p0, Li/d;->b:Lj/a;

    iget-boolean v1, v0, Lj/a;->b:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v0, Lj/a;->b:Z

    iget-object v0, p0, Li/d;->a:Le/f;

    iget-object v0, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "muted"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final i(FF)V
    .locals 7

    iget-object v0, p0, Li/d;->m:Li/e;

    iget-object v0, v0, Li/e;->a:Li/f;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, -0x1

    const/high16 v4, -0x3e600000    # -20.0f

    const/4 v5, 0x1

    const/high16 v6, 0x41a00000    # 20.0f

    if-eq v0, v2, :cond_9

    const/4 v2, 0x3

    if-eq v0, v2, :cond_5

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    iget p1, p0, Li/d;->o:F

    add-float/2addr p1, p2

    iput p1, p0, Li/d;->o:F

    :goto_0
    iget p1, p0, Li/d;->o:F

    cmpl-float p1, p1, v6

    if-ltz p1, :cond_0

    iget-object p1, p0, Li/d;->m:Li/e;

    invoke-virtual {p1, v5}, Li/e;->e(I)V

    iget p1, p0, Li/d;->o:F

    sub-float/2addr p1, v6

    iput p1, p0, Li/d;->o:F

    goto :goto_0

    :cond_0
    :goto_1
    iget p1, p0, Li/d;->o:F

    cmpg-float p1, p1, v4

    if-gtz p1, :cond_d

    iget-object p1, p0, Li/d;->m:Li/e;

    invoke-virtual {p1, v3}, Li/e;->e(I)V

    iget p1, p0, Li/d;->o:F

    add-float/2addr p1, v6

    iput p1, p0, Li/d;->o:F

    goto :goto_1

    :cond_1
    iget p2, p0, Li/d;->q:F

    sget-object v0, Li/e;->i:Ljava/util/List;

    iget v1, p0, Li/d;->n:F

    iget-object v2, p0, Li/d;->m:Li/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Li/e;->f(F)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    mul-float/2addr v0, p1

    const/high16 p1, 0x42dc0000    # 110.0f  (original; only the scroll fallback path uses this now)

    mul-float/2addr v0, p1

    add-float/2addr v0, p2

    iput v0, p0, Li/d;->q:F

    goto/16 :goto_a

    :cond_2
    iget p1, p0, Li/d;->h:F

    const v0, 0x3fb33333    # 1.4f

    mul-float/2addr p2, v0

    add-float/2addr p2, p1

    iget-object p1, p0, Li/d;->f:Ljava/util/List;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    :cond_3
    int-to-float p1, v1

    const/high16 v0, 0x42380000    # 46.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x43e60000    # 460.0f

    sub-float/2addr p1, v0

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_4

    move p1, v0

    :cond_4
    invoke-static {p2, v0, p1}, LB/d;->h(FFF)F

    move-result p1

    iput p1, p0, Li/d;->h:F

    goto/16 :goto_a

    :cond_5
    iget v0, p0, Li/d;->p:F

    add-float/2addr v0, p1

    iput v0, p0, Li/d;->p:F

    iget p1, p0, Li/d;->o:F

    add-float/2addr p1, p2

    iput p1, p0, Li/d;->o:F

    :goto_2
    iget p1, p0, Li/d;->p:F

    cmpl-float p1, p1, v6

    if-ltz p1, :cond_6

    invoke-virtual {p0, v5}, Li/d;->a(I)V

    iget p1, p0, Li/d;->p:F

    sub-float/2addr p1, v6

    iput p1, p0, Li/d;->p:F

    goto :goto_2

    :cond_6
    :goto_3
    iget p1, p0, Li/d;->p:F

    cmpg-float p1, p1, v4

    if-gtz p1, :cond_7

    invoke-virtual {p0, v3}, Li/d;->a(I)V

    iget p1, p0, Li/d;->p:F

    add-float/2addr p1, v6

    iput p1, p0, Li/d;->p:F

    goto :goto_3

    :cond_7
    :goto_4
    iget p1, p0, Li/d;->o:F

    cmpl-float p2, p1, v6

    if-ltz p2, :cond_8

    iget-object p2, p0, Li/d;->m:Li/e;

    iput v5, p2, Li/e;->d:I

    sub-float/2addr p1, v6

    iput p1, p0, Li/d;->o:F

    goto :goto_4

    :cond_8
    :goto_5
    iget p1, p0, Li/d;->o:F

    cmpg-float p2, p1, v4

    if-gtz p2, :cond_d

    iget-object p2, p0, Li/d;->m:Li/e;

    iput v1, p2, Li/e;->d:I

    add-float/2addr p1, v6

    iput p1, p0, Li/d;->o:F

    goto :goto_5

    :cond_9
    iget v0, p0, Li/d;->p:F

    add-float/2addr v0, p1

    iput v0, p0, Li/d;->p:F

    iget p1, p0, Li/d;->o:F

    add-float/2addr p1, p2

    iput p1, p0, Li/d;->o:F

    :goto_6
    iget p1, p0, Li/d;->p:F

    cmpl-float p1, p1, v6

    if-ltz p1, :cond_a

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object p2, Ll/l;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, v5, v1, p2}, Li/e;->c(III)V

    iget p1, p0, Li/d;->p:F

    sub-float/2addr p1, v6

    iput p1, p0, Li/d;->p:F

    goto :goto_6

    :cond_a
    :goto_7
    iget p1, p0, Li/d;->p:F

    cmpg-float p1, p1, v4

    if-gtz p1, :cond_b

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object p2, Ll/l;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, v3, v1, p2}, Li/e;->c(III)V

    iget p1, p0, Li/d;->p:F

    add-float/2addr p1, v6

    iput p1, p0, Li/d;->p:F

    goto :goto_7

    :cond_b
    :goto_8
    iget p1, p0, Li/d;->o:F

    cmpl-float p1, p1, v6

    if-ltz p1, :cond_c

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object p2, Ll/l;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, v1, v5, p2}, Li/e;->c(III)V

    iget p1, p0, Li/d;->o:F

    sub-float/2addr p1, v6

    iput p1, p0, Li/d;->o:F

    goto :goto_8

    :cond_c
    :goto_9
    iget p1, p0, Li/d;->o:F

    cmpg-float p1, p1, v4

    if-gtz p1, :cond_d

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object p2, Ll/l;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, v1, v3, p2}, Li/e;->c(III)V

    iget p1, p0, Li/d;->o:F

    add-float/2addr p1, v6

    iput p1, p0, Li/d;->o:F

    goto :goto_9

    :cond_d
    :goto_a
    return-void
.end method

.method public final j(I)V
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Li/d;->s:J

    sub-long v2, v0, v2

    iput-wide v0, p0, Li/d;->s:J

    iget v0, p0, Li/d;->t:I

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Li/d;->r:F

    iput v0, p0, Li/d;->q:F

    iput p1, p0, Li/d;->t:I

    :cond_0
    iget v0, p0, Li/d;->q:F

    int-to-float p1, p1

    const/high16 v1, 0x43070000    # 135.0f

    mul-float/2addr p1, v1

    sget-object v1, Li/e;->i:Ljava/util/List;

    iget v4, p0, Li/d;->n:F

    iget-object v5, p0, Li/d;->m:Li/e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Li/e;->f(F)I

    move-result v4

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float/2addr v1, p1

    long-to-float p1, v2

    const/high16 v2, 0x41b00000    # 22.0f

    add-float/2addr p1, v2

    const/high16 v2, 0x42500000    # 52.0f

    div-float/2addr v2, p1

    const p1, 0x3f3851ec    # 0.72f

    add-float/2addr v2, p1

    const/high16 p1, 0x3f400000    # 0.75f

    const v3, 0x40066666    # 2.1f

    invoke-static {v2, p1, v3}, LB/d;->h(FFF)F

    move-result p1

    mul-float/2addr p1, v1

    add-float/2addr p1, v0

    iput p1, p0, Li/d;->q:F

    return-void
.end method

.method public final k()V
    .locals 6

    iget-object v0, p0, Li/d;->m:Li/e;

    iget-object v0, v0, Li/e;->a:Li/f;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lf/b;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_0
    iget-object v0, p0, Li/d;->c:Ll/g;

    iget-object v0, v0, Ll/g;->b:Ll/i;

    sget-object v1, Ll/i;->e:Ll/i;

    if-eq v0, v1, :cond_1

    sget-object v1, Ll/i;->g:Ll/i;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Li/d;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Li/d;->c:Ll/g;

    invoke-virtual {v1}, Ll/g;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object v0, p0, Li/d;->c:Ll/g;

    iget-boolean v1, v0, Ll/g;->H:Z

    if-nez v1, :cond_10

    iget v1, v0, Ll/g;->g:I

    iget-object v2, p0, Li/d;->a:Le/f;

    invoke-virtual {v2}, Le/f;->e()I

    move-result v3

    if-le v1, v3, :cond_10

    iget v0, v0, Ll/g;->g:I

    iget-object v1, v2, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "max_level"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_1
    :goto_0
    iget-object v0, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->a:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    goto/16 :goto_2

    :pswitch_1
    iget-object v0, p0, Li/d;->m:Li/e;

    iget v1, v0, Li/e;->b:I

    if-eqz v1, :cond_5

    if-eq v1, v4, :cond_4

    if-eq v1, v3, :cond_3

    if-eq v1, v2, :cond_2

    goto/16 :goto_2

    :cond_2
    sget-object v1, Li/f;->a:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p0, v4}, Li/d;->b(I)V

    goto/16 :goto_2

    :cond_4
    invoke-virtual {p0}, Li/d;->h()V

    goto/16 :goto_2

    :cond_5
    sget-object v1, Li/f;->g:Li/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v1, v0, Li/e;->a:Li/f;

    goto/16 :goto_2

    :pswitch_2
    invoke-virtual {p0}, Li/d;->e()V

    goto/16 :goto_2

    :pswitch_3
    iget-object v0, p0, Li/d;->m:Li/e;

    iget v1, v0, Li/e;->d:I

    sub-int/2addr v4, v1

    iput v4, v0, Li/e;->d:I

    goto/16 :goto_2

    :pswitch_4
    iget-object v0, p0, Li/d;->m:Li/e;

    iget v0, v0, Li/e;->c:I

    iget-object v2, p0, Li/d;->a:Le/f;

    invoke-virtual {v2}, Le/f;->e()I

    move-result v2

    if-gt v0, v2, :cond_10

    iget-object v0, p0, Li/d;->m:Li/e;

    iget v0, v0, Li/e;->c:I

    invoke-virtual {p0, v0, v1}, Li/d;->g(IZ)V

    goto/16 :goto_2

    :pswitch_5
    iget-object v0, p0, Li/d;->m:Li/e;

    iget v1, v0, Li/e;->b:I

    if-eqz v1, :cond_9

    if-eq v1, v4, :cond_8

    if-eq v1, v3, :cond_7

    if-eq v1, v2, :cond_6

    goto/16 :goto_2

    :cond_6
    sget-object v1, Li/f;->a:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    goto/16 :goto_2

    :cond_7
    iput-boolean v4, v0, Li/e;->e:Z

    const-string v1, ""

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v1, v0, Li/e;->f:Ljava/lang/String;

    goto :goto_2

    :cond_8
    invoke-virtual {p0, v4}, Li/d;->b(I)V

    goto :goto_2

    :cond_9
    invoke-virtual {p0}, Li/d;->h()V

    goto :goto_2

    :pswitch_6
    iget-object v0, p0, Li/d;->m:Li/e;

    iget v5, v0, Li/e;->b:I

    if-nez v5, :cond_b

    iget-object v0, p0, Li/d;->a:Le/f;

    invoke-virtual {v0}, Le/f;->e()I

    move-result v0

    sget-object v2, Ll/l;->a:Ljava/util/List;

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_a

    goto :goto_1

    :cond_a
    iget-object v0, p0, Li/d;->a:Le/f;

    invoke-virtual {v0}, Le/f;->e()I

    move-result v4

    :goto_1
    invoke-virtual {p0, v4, v1}, Li/d;->g(IZ)V

    goto :goto_2

    :cond_b
    if-ne v5, v4, :cond_c

    iget-object v1, p0, Li/d;->a:Le/f;

    invoke-virtual {v1}, Le/f;->e()I

    move-result v1

    iput v1, v0, Li/e;->c:I

    iget-object v0, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->c:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    goto :goto_2

    :cond_c
    if-ne v5, v3, :cond_d

    invoke-virtual {p0, v4, v4}, Li/d;->g(IZ)V

    goto :goto_2

    :cond_d
    if-ne v5, v2, :cond_e

    sget-object v1, Li/f;->d:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    goto :goto_2

    :cond_e
    const/4 v1, 0x4

    if-ne v5, v1, :cond_f

    invoke-virtual {p0}, Li/d;->e()V

    goto :goto_2

    :cond_f
    iget-object v0, v0, Li/e;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v5, v0, :cond_10

    iget-object v0, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->b:Li/f;

    invoke-virtual {v0, v1}, Li/e;->b(Li/f;)V

    :cond_10
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final l()V
    .locals 8

    invoke-direct {p0}, Li/d;->getCanSubmitScores()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Li/d;->a:Le/f;

    iget-object v1, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "upload_pending"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0}, Le/f;->c()Ljava/lang/String;

    move-result-object v3

    iget-object v1, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences;

    const-string v2, "username"

    const-string v4, "NOOB"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v4, v2

    :goto_0
    invoke-virtual {v0}, Le/f;->d()I

    move-result v5

    const-string v0, "ball_color"

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    new-instance v7, Li/a;

    const/4 v0, 0x1

    invoke-direct {v7, p0, v0}, Li/a;-><init>(Li/d;I)V

    iget-object v2, p0, Li/d;->e:Lm/c;

    invoke-virtual/range {v2 .. v7}, Lm/c;->a(Ljava/lang/String;Ljava/lang/String;IILx/k;)V

    return-void
.end method

.method public final q0(Landroid/graphics/Canvas;Li/e;)V
    .locals 8

    # KEY2: on menu screens, enlarge + vertically re-centre the whole draw so the
    # home screen fills the tall display instead of hugging the top. Paired with a
    # canvas.restore() right after n/a.e(). GAME(6)/PAUSE(5) get a bare save().
    iget-object v0, p2, Li/e;->a:Li/f;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    const v1, -0xf4f4f3    # 0xff0b0b0d dark fill behind the enlarged menu

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v1, p0, Li/d;->l:Ln/a;

    iget v2, v1, Ln/a;->a:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3          # v2 = cx = width/2

    iget v4, v1, Ln/a;->b:I

    int-to-float v4, v4

    div-float/2addr v4, v3          # v4 = cy = height/2

    const v5, 0x3f91eb85           # s = 1.14f   menu zoom (tune)

    const v6, 0x42e60000           # shift = 115.0f  menu vertical re-centre (tune)

    mul-float v7, v2, v5

    sub-float v7, v2, v7           # tx = cx - s*cx

    mul-float v0, v4, v5

    sub-float v0, v4, v0

    add-float/2addr v0, v6         # ty = cy - s*cy + shift

    invoke-virtual {p1, v7, v0}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v5, v5}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    # KEY2: grab the capacitive-keyboard pointer so a single-finger swipe
    # drives the paddle via onCapturedPointerEvent (clean relative deltas).
    invoke-virtual {p0}, Li/d;->requestPointerCapture()V

    :cond_0
    return-void
.end method

.method public final onCapturedPointerEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    const-string v0, "event"

    invoke-static {p1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    # current screen ordinal (i/f: 6 == GAME)
    iget-object v0, p0, Li/d;->m:Li/e;

    iget-object v0, v0, Li/e;->a:Li/f;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x6

    # ---- double-tap on the keyboard pad = launch/confirm (GAME only) ----
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-nez v3, :cond_move

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    iget-wide v6, p0, Li/d;->ka:J

    iput-wide v4, p0, Li/d;->ka:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x12c        # 300 ms window

    cmp-long v3, v4, v6

    if-gez v3, :cond_ret

    const-wide/16 v6, 0x1

    cmp-long v3, v4, v6

    if-ltz v3, :cond_ret

    if-ne v0, v2, :cond_ret

    invoke-virtual {p0}, Li/d;->k()V

    goto :cond_ret

    :cond_move
    if-ne v0, v2, :cond_menu

    # ---- GAME: AXIS_RELATIVE_X (27) paddle: direct 1:1 + a little glide ----
    const/16 v3, 0x1b

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    # glide: nudge the game-loop accumulator so the paddle carries a bit after lift
    iget v4, p0, Li/d;->q:F

    const/high16 v5, 0x40400000    # 3.0f  glide gain (tune)

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    iput v4, p0, Li/d;->q:F

    # direct: immediate 1:1 move (sign = direction)
    const v4, 0x3f4ccccd          # 0.8f  direct gain (tune)

    mul-float/2addr v3, v4

    iget-object v4, p0, Li/d;->d:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    iget-object v5, p0, Li/d;->c:Ll/g;

    invoke-virtual {v5, v3}, Ll/g;->l(F)V

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :cond_ret

    :catchall_0
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_menu
    # menus: relative-motion navigation via i(dx,dy)
    const/16 v3, 0x1b

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Li/d;->i(FF)V

    :cond_ret
    return v1
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "event"

    invoke-static {p1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    mul-float/2addr p1, v2

    invoke-virtual {p0, v0, p1}, Li/d;->i(FF)V

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v2, 0x9

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    # KEY2: no hscroll->vscroll fallback (vertical scroll must not move paddle),
    # and negate hscroll so swipe direction matches paddle direction.
    const/high16 v2, 0x41400000    # 12.0f

    neg-float v0, v0

    mul-float/2addr v0, v2

    neg-float p1, p1

    mul-float/2addr p1, v2

    invoke-virtual {p0, v0, p1}, Li/d;->i(FF)V

    return v1

    :cond_2
    invoke-super {p0, p1}, Landroid/view/View;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 18

    move-object/from16 v1, p0

    move/from16 v0, p1

    const-string v2, "event"

    move-object/from16 v3, p2

    invoke-static {v3, v2}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Li/d;->m:Li/e;

    iget-object v4, v2, Li/e;->a:Li/f;

    sget-object v5, Li/f;->b:Li/f;

    const/16 v6, 0x17

    const/16 v7, 0x42

    const/16 v8, 0x3e

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ne v4, v5, :cond_6

    iget-boolean v5, v2, Li/e;->e:Z

    if-eqz v5, :cond_6

    if-eq v0, v9, :cond_5

    if-eq v0, v6, :cond_3

    if-eq v0, v8, :cond_3

    if-eq v0, v7, :cond_3

    const/16 v4, 0x43

    if-eq v0, v4, :cond_1

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Li/d;->m:Li/e;

    iget-object v2, v2, Li/e;->f:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v9, :cond_0

    iget-object v2, v1, Li/d;->m:Li/e;

    iget-object v3, v2, Li/e;->f:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "<set-?>"

    invoke-static {v0, v3}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v2, Li/e;->f:Ljava/lang/String;

    :cond_0
    return v11

    :cond_1
    iget-object v0, v2, Li/e;->f:Ljava/lang/String;

    const-string v3, "<this>"

    invoke-static {v0, v3}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v11

    if-gez v3, :cond_2

    goto :goto_0

    :cond_2
    move v10, v3

    :goto_0
    invoke-static {v0, v10}, LE/b;->s(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Li/e;->f:Ljava/lang/String;

    return v11

    :cond_3
    iget-object v0, v2, Li/e;->f:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, v1, Li/d;->a:Le/f;

    iget-object v2, v1, Li/d;->m:Li/e;

    iget-object v2, v2, Li/e;->f:Ljava/lang/String;

    const/16 v3, 0x58

    invoke-static {v2, v9, v3}, LE/b;->q(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "value"

    invoke-static {v2, v3}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Le/f;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v2, v9}, LE/b;->s(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toUpperCase(...)"

    invoke-static {v2, v3}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "username"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, v1, Li/d;->a:Le/f;

    invoke-virtual {v0}, Le/f;->d()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual/range {p0 .. p0}, Li/d;->l()V

    :cond_4
    iget-object v0, v1, Li/d;->m:Li/e;

    iput-boolean v10, v0, Li/e;->e:Z

    return v11

    :cond_5
    iput-boolean v10, v2, Li/e;->e:Z

    return v11

    :cond_6
    sget-object v5, Li/f;->e:Li/f;

    if-ne v4, v5, :cond_9

    if-eq v0, v9, :cond_8

    if-eq v0, v6, :cond_7

    if-eq v0, v8, :cond_7

    if-eq v0, v7, :cond_7

    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_7
    invoke-virtual/range {p0 .. p0}, Li/d;->e()V

    return v11

    :cond_8
    sget-object v0, Li/f;->a:Li/f;

    invoke-virtual {v2, v0}, Li/e;->b(Li/f;)V

    return v11

    :cond_9
    sget-object v5, Li/f;->c:Li/f;

    const/16 v12, 0x71

    const/16 v13, 0x70

    const/16 v14, 0x77

    const/16 v15, 0x73

    const/16 v6, 0x6c

    const/16 v11, 0x61

    const/4 v10, -0x1

    const-wide/16 v16, 0x8c

    if-ne v4, v5, :cond_14

    if-eq v0, v9, :cond_13

    if-eq v0, v8, :cond_e

    if-eq v0, v7, :cond_e

    packed-switch v0, :pswitch_data_0

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v2

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    if-eq v2, v11, :cond_a

    if-eq v2, v6, :cond_b

    if-eq v2, v15, :cond_d

    if-eq v2, v14, :cond_c

    if-eq v2, v13, :cond_b

    if-eq v2, v12, :cond_a

    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_a
    const/4 v0, 0x1

    const/4 v3, 0x0

    goto :goto_2

    :cond_b
    const/4 v0, 0x1

    const/4 v3, 0x0

    goto :goto_1

    :cond_c
    iget-object v0, v1, Li/d;->m:Li/e;

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v10, v2}, Li/e;->c(III)V

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x1

    const/4 v3, 0x0

    iget-object v2, v1, Li/d;->m:Li/e;

    sget-object v4, Ll/l;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v3, v0, v4}, Li/e;->c(III)V

    return v0

    :goto_1
    iget-object v2, v1, Li/d;->m:Li/e;

    sget-object v4, Ll/l;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v0, v3, v4}, Li/e;->c(III)V

    return v0

    :goto_2
    iget-object v2, v1, Li/d;->m:Li/e;

    sget-object v4, Ll/l;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v10, v3, v4}, Li/e;->c(III)V

    return v0

    :cond_e
    :pswitch_0
    const/4 v0, 0x1

    goto :goto_5

    :pswitch_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_f

    iput-wide v2, v1, Li/d;->u:J

    iget-object v0, v1, Li/d;->m:Li/e;

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v4, v3, v2}, Li/e;->c(III)V

    goto :goto_3

    :cond_f
    const/4 v4, 0x1

    :goto_3
    return v4

    :pswitch_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_10

    iput-wide v2, v1, Li/d;->u:J

    iget-object v0, v1, Li/d;->m:Li/e;

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v10, v3, v2}, Li/e;->c(III)V

    :cond_10
    const/4 v0, 0x1

    return v0

    :pswitch_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_11

    iput-wide v2, v1, Li/d;->u:J

    iget-object v0, v1, Li/d;->m:Li/e;

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4, v2}, Li/e;->c(III)V

    goto :goto_4

    :cond_11
    const/4 v4, 0x1

    :goto_4
    return v4

    :pswitch_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_12

    iput-wide v2, v1, Li/d;->u:J

    iget-object v0, v1, Li/d;->m:Li/e;

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v10, v2}, Li/e;->c(III)V

    :cond_12
    const/4 v0, 0x1

    return v0

    :goto_5
    invoke-virtual/range {p0 .. p0}, Li/d;->k()V

    return v0

    :cond_13
    const/4 v0, 0x1

    sget-object v3, Li/f;->a:Li/f;

    invoke-virtual {v2, v3}, Li/e;->b(Li/f;)V

    return v0

    :cond_14
    sget-object v5, Li/f;->d:Li/f;

    if-ne v4, v5, :cond_1f

    if-eq v0, v9, :cond_1e

    if-eq v0, v8, :cond_19

    if-eq v0, v7, :cond_19

    packed-switch v0, :pswitch_data_1

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v2

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    if-eq v2, v11, :cond_15

    if-eq v2, v6, :cond_16

    if-eq v2, v15, :cond_18

    if-eq v2, v14, :cond_17

    if-eq v2, v13, :cond_16

    if-eq v2, v12, :cond_15

    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x1

    goto :goto_7

    :cond_16
    const/4 v0, 0x1

    goto :goto_6

    :cond_17
    iget-object v0, v1, Li/d;->m:Li/e;

    const/4 v2, 0x0

    iput v2, v0, Li/e;->d:I

    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x1

    iget-object v2, v1, Li/d;->m:Li/e;

    iput v0, v2, Li/e;->d:I

    return v0

    :goto_6
    invoke-virtual {v1, v0}, Li/d;->a(I)V

    return v0

    :goto_7
    invoke-virtual {v1, v10}, Li/d;->a(I)V

    return v0

    :cond_19
    :pswitch_5
    const/4 v0, 0x1

    goto :goto_8

    :pswitch_6
    const/4 v0, 0x1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v4, v4, v16

    if-ltz v4, :cond_1a

    iput-wide v2, v1, Li/d;->u:J

    invoke-virtual {v1, v0}, Li/d;->a(I)V

    :cond_1a
    return v0

    :pswitch_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_1b

    iput-wide v2, v1, Li/d;->u:J

    invoke-virtual {v1, v10}, Li/d;->a(I)V

    :cond_1b
    const/4 v0, 0x1

    return v0

    :pswitch_8
    const/4 v0, 0x1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v4, v4, v16

    if-ltz v4, :cond_1c

    iput-wide v2, v1, Li/d;->u:J

    iget-object v2, v1, Li/d;->m:Li/e;

    iput v0, v2, Li/e;->d:I

    :cond_1c
    return v0

    :pswitch_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_1d

    iput-wide v2, v1, Li/d;->u:J

    iget-object v0, v1, Li/d;->m:Li/e;

    const/4 v2, 0x0

    iput v2, v0, Li/e;->d:I

    :cond_1d
    const/4 v0, 0x1

    return v0

    :goto_8
    invoke-virtual/range {p0 .. p0}, Li/d;->k()V

    return v0

    :cond_1e
    const/4 v0, 0x1

    sget-object v3, Li/f;->a:Li/f;

    invoke-virtual {v2, v3}, Li/e;->b(Li/f;)V

    return v0

    :cond_1f
    sget-object v5, Li/f;->g:Li/f;

    const/16 v6, 0x1e

    if-eq v4, v5, :cond_2d

    if-eq v0, v9, :cond_29

    if-eq v0, v6, :cond_25

    if-eq v0, v8, :cond_20

    if-eq v0, v7, :cond_20

    packed-switch v0, :pswitch_data_2

    const/4 v6, 0x1

    goto :goto_b

    :cond_20
    :pswitch_a
    const/4 v6, 0x1

    goto :goto_a

    :pswitch_b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_21

    iput-wide v2, v1, Li/d;->u:J

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Li/d;->c(I)V

    goto :goto_9

    :cond_21
    const/4 v0, 0x1

    :goto_9
    return v0

    :pswitch_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_22

    iput-wide v2, v1, Li/d;->u:J

    invoke-virtual {v1, v10}, Li/d;->c(I)V

    :cond_22
    const/4 v0, 0x1

    return v0

    :pswitch_d
    const/4 v0, 0x1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v4, v4, v16

    if-ltz v4, :cond_23

    iput-wide v2, v1, Li/d;->u:J

    iget-object v2, v1, Li/d;->m:Li/e;

    invoke-virtual {v2, v0}, Li/e;->e(I)V

    :cond_23
    return v0

    :pswitch_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Li/d;->u:J

    sub-long v4, v2, v4

    cmp-long v0, v4, v16

    if-ltz v0, :cond_24

    iput-wide v2, v1, Li/d;->u:J

    iget-object v0, v1, Li/d;->m:Li/e;

    invoke-virtual {v0, v10}, Li/e;->e(I)V

    :cond_24
    const/4 v6, 0x1

    return v6

    :goto_a
    invoke-virtual/range {p0 .. p0}, Li/d;->k()V

    return v6

    :cond_25
    const/4 v6, 0x1

    sget-object v7, Li/f;->f:Li/f;

    if-ne v4, v7, :cond_26

    iput-object v5, v2, Li/e;->a:Li/f;

    return v6

    :cond_26
    :goto_b
    invoke-static/range {p1 .. p2}, Li/d;->d(ILandroid/view/KeyEvent;)I

    move-result v2

    if-eq v2, v10, :cond_28

    if-eq v2, v6, :cond_27

    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_27
    iget-object v0, v1, Li/d;->m:Li/e;

    invoke-virtual {v0, v6}, Li/e;->e(I)V

    return v6

    :cond_28
    iget-object v0, v1, Li/d;->m:Li/e;

    invoke-virtual {v0, v10}, Li/e;->e(I)V

    return v6

    :cond_29
    const/4 v6, 0x1

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eq v0, v6, :cond_2c

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2b

    const/4 v2, 0x5

    if-eq v0, v2, :cond_2a

    const/4 v0, 0x0

    return v0

    :cond_2a
    iget-object v0, v1, Li/d;->m:Li/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v5, v0, Li/e;->a:Li/f;

    const/4 v0, 0x1

    return v0

    :cond_2b
    const/4 v0, 0x1

    goto :goto_c

    :cond_2c
    move v0, v6

    :goto_c
    iget-object v2, v1, Li/d;->m:Li/e;

    sget-object v3, Li/f;->a:Li/f;

    invoke-virtual {v2, v3}, Li/e;->b(Li/f;)V

    return v0

    :cond_2d
    const/16 v2, 0x15

    if-eq v0, v2, :cond_36

    const/16 v2, 0x16

    if-eq v0, v2, :cond_35

    invoke-static/range {p1 .. p2}, Li/d;->d(ILandroid/view/KeyEvent;)I

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_2e

    iget-object v3, v1, Li/d;->d:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-object v0, v1, Li/d;->c:Ll/g;

    int-to-float v4, v2

    const/high16 v5, 0x41d00000    # 26.0f

    mul-float/2addr v4, v5

    invoke-virtual {v0, v4}, Ll/g;->l(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    goto :goto_d

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_2e
    :goto_d
    const-wide v3, 0x7fffffffffffffffL

    if-gez v2, :cond_2f

    iput-wide v3, v1, Li/d;->y:J

    :goto_e
    const/4 v0, 0x1

    goto :goto_f

    :cond_2f
    iput-wide v3, v1, Li/d;->z:J

    goto :goto_e

    :goto_f
    return v0

    :cond_30
    if-eq v0, v9, :cond_33

    const/16 v2, 0x17

    if-eq v0, v2, :cond_31

    if-eq v0, v6, :cond_33

    const/16 v2, 0x29

    if-eq v0, v2, :cond_32

    if-eq v0, v8, :cond_31

    if-eq v0, v7, :cond_31

    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_31
    const/4 v0, 0x1

    goto :goto_10

    :cond_32
    invoke-virtual/range {p0 .. p0}, Li/d;->h()V

    const/4 v0, 0x1

    return v0

    :cond_33
    const/4 v0, 0x1

    goto :goto_11

    :goto_10
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_34

    invoke-virtual/range {p0 .. p0}, Li/d;->k()V

    :cond_34
    return v0

    :goto_11
    invoke-virtual/range {p0 .. p0}, Li/d;->f()V

    return v0

    :cond_35
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Li/d;->j(I)V

    return v0

    :cond_36
    const/4 v0, 0x1

    invoke-virtual {v1, v10}, Li/d;->j(I)V

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x13
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 5

    const-string v0, "event"

    invoke-static {p2, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Li/d;->d(ILandroid/view/KeyEvent;)I

    move-result v0

    const/4 v1, -0x1

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    if-eq v0, v1, :cond_1

    if-eq v0, v4, :cond_0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    iput-wide v2, p0, Li/d;->z:J

    return v4

    :cond_1
    iput-wide v2, p0, Li/d;->y:J

    return v4
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    const/4 v0, 0x1

    const-string v1, "event"

    invoke-static {p1, v1}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44340000    # 720.0f

    div-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    div-float/2addr v3, v1

    const/high16 v4, 0x41800000    # 16.0f

    sub-float/2addr v3, v4

    iget-object v4, p0, Li/d;->m:Li/e;

    iget-object v4, v4, Li/e;->a:Li/f;

    sget-object v5, Li/f;->g:Li/f;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eq v4, v5, :cond_24

    sget-object v3, Li/f;->e:Li/f;

    if-ne v4, v3, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    div-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_6

    if-eq p1, v0, :cond_4

    if-eq p1, v6, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Li/d;->i:F

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v1, 0x40c00000    # 6.0f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_1

    iput-boolean v0, p0, Li/d;->k:Z

    :cond_1
    iget p1, p0, Li/d;->j:F

    sub-float/2addr p1, v2

    iget-object v1, p0, Li/d;->f:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    :cond_2
    int-to-float v1, v8

    const/high16 v2, 0x42380000    # 46.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x43e60000    # 460.0f

    sub-float/2addr v1, v2

    cmpg-float v2, v1, v7

    if-gez v2, :cond_3

    move v1, v7

    :cond_3
    invoke-static {p1, v7, v1}, LB/d;->h(FFF)F

    move-result p1

    iput p1, p0, Li/d;->h:F

    goto :goto_0

    :cond_4
    iget-boolean p1, p0, Li/d;->k:Z

    if-nez p1, :cond_7

    const/high16 p1, 0x44200000    # 640.0f

    cmpl-float p1, v2, p1

    if-lez p1, :cond_5

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->a:Li/f;

    invoke-virtual {p1, v1}, Li/e;->b(Li/f;)V

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Li/d;->e()V

    goto :goto_0

    :cond_6
    iput v2, p0, Li/d;->i:F

    iget p1, p0, Li/d;->h:F

    iput p1, p0, Li/d;->j:F

    iput-boolean v8, p0, Li/d;->k:Z

    :cond_7
    :goto_0
    return v0

    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    div-float/2addr v3, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    div-float/2addr p1, v1

    iget-object v1, p0, Li/d;->m:Li/e;

    iget-object v1, v1, Li/e;->a:Li/f;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/high16 v4, 0x42900000    # 72.0f

    const/high16 v5, 0x43a50000    # 330.0f

    const/high16 v7, 0x42100000    # 36.0f

    const/4 v9, -0x1

    if-eqz v1, :cond_1c

    if-eq v1, v6, :cond_19

    const/4 v2, 0x4

    const/4 v10, 0x3

    if-eq v1, v10, :cond_e

    iget-object v1, p0, Li/d;->m:Li/e;

    iget-object v3, v1, Li/e;->a:Li/f;

    sget-object v6, Li/f;->a:Li/f;

    if-ne v3, v6, :cond_9

    iget-object v2, v1, Li/e;->g:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_2

    :cond_9
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    if-eqz v3, :cond_b

    if-eq v3, v0, :cond_a

    const/4 v6, 0x5

    if-eq v3, v6, :cond_a

    goto :goto_1

    :cond_a
    move v8, v2

    goto :goto_1

    :cond_b
    iget-object v2, v1, Li/e;->g:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v8, v2, 0x1

    :goto_1
    move v2, v8

    :goto_2
    iget-object v1, v1, Li/e;->a:Li/f;

    sget-object v3, Li/f;->b:Li/f;

    if-ne v1, v3, :cond_c

    const/high16 v5, 0x43870000    # 270.0f

    :cond_c
    sub-float/2addr v5, v7

    sub-float/2addr p1, v5

    div-float/2addr p1, v4

    float-to-int p1, p1

    if-ltz p1, :cond_d

    if-ge p1, v2, :cond_d

    move v9, p1

    :cond_d
    if-ltz v9, :cond_23

    iget-object p1, p0, Li/d;->m:Li/e;

    iput v9, p1, Li/e;->b:I

    invoke-virtual {p0}, Li/d;->k()V

    goto/16 :goto_b

    :cond_e
    iget-object v1, p0, Li/d;->m:Li/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v1, 0x433e0000    # 190.0f

    sub-float v4, p1, v1

    const/high16 v5, 0x42cc0000    # 102.0f

    div-float/2addr v4, v5

    float-to-int v4, v4

    const/high16 v7, 0x42b80000    # 92.0f

    if-ltz v4, :cond_12

    if-lt v4, v6, :cond_f

    goto :goto_3

    :cond_f
    int-to-float v11, v4

    mul-float/2addr v11, v5

    add-float/2addr v11, v1

    cmpg-float v1, p1, v11

    if-ltz v1, :cond_12

    add-float/2addr v11, v7

    cmpl-float v1, p1, v11

    if-lez v1, :cond_10

    goto :goto_3

    :cond_10
    const/high16 v1, 0x43300000    # 176.0f

    sub-float v1, v3, v1

    div-float/2addr v1, v7

    float-to-int v1, v1

    if-ltz v1, :cond_12

    if-lt v1, v2, :cond_11

    goto :goto_3

    :cond_11
    mul-int/2addr v4, v2

    add-int/2addr v4, v1

    if-ltz v4, :cond_12

    const/16 v1, 0x8

    if-ge v4, v1, :cond_12

    goto :goto_4

    :cond_12
    :goto_3
    move v4, v9

    :goto_4
    iget-object v1, p0, Li/d;->m:Li/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v1, 0x43d70000    # 430.0f

    sub-float v2, p1, v1

    const/high16 v5, 0x42d80000    # 108.0f

    div-float/2addr v2, v5

    float-to-int v2, v2

    if-ltz v2, :cond_16

    if-lt v2, v6, :cond_13

    goto :goto_5

    :cond_13
    int-to-float v6, v2

    mul-float/2addr v6, v5

    add-float/2addr v6, v1

    cmpg-float v1, p1, v6

    if-ltz v1, :cond_16

    add-float/2addr v6, v7

    cmpl-float v1, p1, v6

    if-lez v1, :cond_14

    goto :goto_5

    :cond_14
    const/high16 v1, 0x43150000    # 149.0f

    sub-float/2addr v3, v1

    const/high16 v1, 0x43120000    # 146.0f

    div-float/2addr v3, v1

    float-to-int v1, v3

    if-ltz v1, :cond_16

    if-lt v1, v10, :cond_15

    goto :goto_5

    :cond_15
    mul-int/2addr v2, v10

    add-int/2addr v2, v1

    if-ltz v2, :cond_16

    const/4 v1, 0x6

    if-ge v2, v1, :cond_16

    move v9, v2

    :cond_16
    :goto_5
    if-ltz v4, :cond_17

    iget-object p1, p0, Li/d;->m:Li/e;

    iput v8, p1, Li/e;->d:I

    invoke-direct {p0, v4}, Li/d;->setBallStyle(I)V

    goto/16 :goto_b

    :cond_17
    if-ltz v9, :cond_18

    iget-object p1, p0, Li/d;->m:Li/e;

    iput v0, p1, Li/e;->d:I

    invoke-direct {p0, v9}, Li/d;->setBgChoice(I)V

    goto/16 :goto_b

    :cond_18
    const/high16 v1, 0x44250000    # 660.0f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_23

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->a:Li/f;

    invoke-virtual {p1, v1}, Li/e;->b(Li/f;)V

    goto/16 :goto_b

    :cond_19
    iget-object v1, p0, Li/d;->m:Li/e;

    sget-object v4, Ll/l;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Li/e;->h:Ljava/util/List;

    invoke-static {v4}, LB/d;->k(I)F

    move-result v1

    const/4 v5, 0x7

    int-to-float v7, v5

    invoke-static {v4}, LB/d;->k(I)F

    move-result v10

    mul-float/2addr v10, v7

    sub-float/2addr v2, v10

    int-to-float v6, v6

    div-float/2addr v2, v6

    sub-float/2addr v3, v2

    div-float/2addr v3, v1

    float-to-int v2, v3

    const/high16 v3, 0x437a0000    # 250.0f

    sub-float/2addr p1, v3

    div-float/2addr p1, v1

    float-to-int p1, p1

    if-ltz v2, :cond_1b

    if-ge v2, v5, :cond_1b

    if-gez p1, :cond_1a

    goto :goto_6

    :cond_1a
    mul-int/2addr p1, v5

    add-int/2addr p1, v2

    add-int/2addr p1, v0

    if-gt v0, p1, :cond_1b

    if-gt p1, v4, :cond_1b

    move v9, p1

    :cond_1b
    :goto_6
    if-lez v9, :cond_23

    iget-object p1, p0, Li/d;->m:Li/e;

    iput v9, p1, Li/e;->c:I

    iget-object p1, p0, Li/d;->a:Le/f;

    invoke-virtual {p1}, Le/f;->e()I

    move-result p1

    if-gt v9, p1, :cond_23

    invoke-virtual {p0, v9, v8}, Li/d;->g(IZ)V

    goto/16 :goto_b

    :cond_1c
    iget-object v1, p0, Li/d;->m:Li/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v1, 0x44260000    # 664.0f

    sub-float v2, v3, v1

    sub-float v1, p1, v1

    mul-float/2addr v2, v2

    mul-float/2addr v1, v1

    add-float/2addr v2, v1

    const/high16 v6, 0x44f20000    # 1936.0f

    cmpg-float v2, v2, v6

    if-gtz v2, :cond_1d

    iget-object p1, p0, Li/d;->m:Li/e;

    sget-object v1, Li/f;->b:Li/f;

    invoke-virtual {p1, v1}, Li/e;->b(Li/f;)V

    goto :goto_b

    :cond_1d
    iget-object v2, p0, Li/d;->m:Li/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v2, 0x42600000    # 56.0f

    sub-float v2, v3, v2

    mul-float/2addr v2, v2

    add-float/2addr v2, v1

    cmpg-float v1, v2, v6

    if-gtz v1, :cond_1e

    iget-object p1, p0, Li/d;->l:Ln/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p1, Ln/a;->v:J

    goto :goto_b

    :cond_1e
    iget-object v1, p0, Li/d;->m:Li/e;

    iget-object v1, v1, Li/e;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    move v2, v8

    :goto_7
    if-ge v2, v1, :cond_22

    if-gt v2, v0, :cond_1f

    move v6, v8

    goto :goto_8

    :cond_1f
    add-int/lit8 v6, v2, -0x1

    :goto_8
    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v6, v5

    sub-float v10, v6, v7

    cmpg-float v10, p1, v10

    if-ltz v10, :cond_21

    const/high16 v10, 0x41a00000    # 20.0f

    add-float/2addr v6, v10

    cmpl-float v6, p1, v6

    if-lez v6, :cond_20

    goto :goto_9

    :cond_20
    invoke-static {v2}, Li/e;->d(I)[F

    move-result-object v6

    aget v10, v6, v8

    aget v6, v6, v0

    cmpg-float v6, v3, v6

    if-gtz v6, :cond_21

    cmpg-float v6, v10, v3

    if-gtz v6, :cond_21

    move v9, v2

    goto :goto_a

    :cond_21
    :goto_9
    add-int/2addr v2, v0

    goto :goto_7

    :cond_22
    :goto_a
    if-ltz v9, :cond_23

    iget-object p1, p0, Li/d;->m:Li/e;

    iput v9, p1, Li/e;->b:I

    invoke-virtual {p0}, Li/d;->k()V

    :cond_23
    :goto_b
    return v0

    :cond_24
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/high16 v4, 0x43f10000    # 482.0f

    if-eqz v2, :cond_28

    if-eq v2, v0, :cond_26

    if-eq v2, v6, :cond_25

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_25
    iget-object p1, p0, Li/d;->d:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object v1, p0, Li/d;->c:Ll/g;

    invoke-static {v3, v7, v4}, LB/d;->h(FFF)F

    move-result v2

    invoke-virtual {v1, v2}, Ll/g;->m(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p1

    throw v0

    :cond_26
    iget-boolean v1, p0, Li/d;->A:Z

    if-nez v1, :cond_27

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xb4

    cmp-long p1, v1, v3

    if-gez p1, :cond_27

    invoke-virtual {p0}, Li/d;->k()V

    :cond_27
    return v0

    :cond_28
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    div-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    div-float/2addr p1, v1

    const/high16 v1, 0x44160000    # 600.0f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_29

    const/high16 v1, 0x42f00000    # 120.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_29

    invoke-virtual {p0}, Li/d;->f()V

    iput-boolean v0, p0, Li/d;->A:Z

    goto :goto_c

    :cond_29
    iget-object p1, p0, Li/d;->c:Ll/g;

    iget-object p1, p1, Ll/g;->b:Ll/i;

    sget-object v1, Ll/i;->c:Ll/i;

    if-eq p1, v1, :cond_2a

    sget-object v1, Ll/i;->b:Ll/i;

    if-eq p1, v1, :cond_2a

    invoke-virtual {p0}, Li/d;->k()V

    iput-boolean v0, p0, Li/d;->A:Z

    goto :goto_c

    :cond_2a
    iget-object p1, p0, Li/d;->d:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1
    iget-object v1, p0, Li/d;->c:Ll/g;

    invoke-static {v3, v7, v4}, LB/d;->h(FFF)F

    move-result v2

    invoke-virtual {v1, v2}, Ll/g;->m(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p1

    iput-boolean v8, p0, Li/d;->A:Z

    :goto_c
    return v0

    :catchall_1
    move-exception v0

    monitor-exit p1

    throw v0
.end method

.method public final run()V
    .locals 26

    move-object/from16 v1, p0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    :goto_0
    iget-boolean v0, v1, Li/d;->w:Z

    if-eqz v0, :cond_11

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v2, v4, v2

    long-to-float v0, v2

    const v2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v2

    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v3, v0, v2

    if-lez v3, :cond_0

    move v0, v2

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v6, v1, Li/d;->y:J

    cmp-long v6, v2, v6

    const/4 v7, 0x0

    if-gez v6, :cond_1

    const/high16 v6, -0x40800000    # -1.0f

    goto :goto_1

    :cond_1
    move v6, v7

    :goto_1
    iget-wide v8, v1, Li/d;->z:J

    cmp-long v8, v2, v8

    if-gez v8, :cond_2

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v6, v8

    :cond_2
    iget-object v8, v1, Li/d;->d:Ljava/lang/Object;

    monitor-enter v8

    cmpg-float v9, v6, v7

    if-nez v9, :cond_3

    goto :goto_2

    :cond_3
    :try_start_0
    iget-object v9, v1, Li/d;->m:Li/e;

    iget-object v9, v9, Li/e;->a:Li/f;

    sget-object v10, Li/f;->g:Li/f;

    if-ne v9, v10, :cond_4

    iget-object v9, v1, Li/d;->c:Ll/g;

    const/high16 v10, 0x43d20000    # 420.0f

    mul-float/2addr v6, v10

    mul-float/2addr v6, v0

    invoke-virtual {v9, v6}, Ll/g;->l(F)V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_c

    :cond_4
    :goto_2
    iget v6, v1, Li/d;->q:F

    iput v7, v1, Li/d;->q:F

    iget v9, v1, Li/d;->r:F

    add-float/2addr v9, v6

    const v6, -0x3add8000    # -2600.0f

    const v10, 0x45228000    # 2600.0f

    invoke-static {v9, v6, v10}, LB/d;->h(FFF)F

    move-result v6

    cmpg-float v9, v6, v7

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-nez v9, :cond_6

    :cond_5
    move v7, v6

    goto/16 :goto_6

    :cond_6
    iget-object v9, v1, Li/d;->m:Li/e;

    iget-object v9, v9, Li/e;->a:Li/f;

    sget-object v12, Li/f;->g:Li/f;

    if-ne v9, v12, :cond_7

    iget-object v9, v1, Li/d;->c:Ll/g;

    mul-float v12, v6, v0

    invoke-virtual {v9, v12}, Ll/g;->l(F)V

    :cond_7
    iget-wide v12, v1, Li/d;->s:J

    sub-long/2addr v2, v12

    const-wide/16 v12, 0x40

    cmp-long v2, v2, v12

    if-gtz v2, :cond_8

    move v2, v11

    goto :goto_3

    :cond_8
    move v2, v10

    :goto_3
    neg-float v3, v0

    if-eqz v2, :cond_9

    const v2, 0x3d6147ae    # 0.055f

    goto :goto_4

    :cond_9
    const v2, 0x3cb43958    # 0.022f

    :goto_4
    div-float/2addr v3, v2

    float-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_a

    move v6, v7

    :cond_a
    iget-object v2, v1, Li/d;->c:Ll/g;

    iget-boolean v3, v2, Ll/g;->w:Z

    if-nez v3, :cond_5

    invoke-virtual {v2}, Ll/g;->h()Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, v1, Li/d;->c:Ll/g;

    iget-object v3, v2, Ll/g;->o:Ll/m;

    invoke-virtual {v2}, Ll/g;->g()Z

    move-result v2

    if-eqz v2, :cond_b

    neg-float v2, v6

    goto :goto_5

    :cond_b
    move v2, v6

    :goto_5
    cmpg-float v9, v2, v7

    if-gez v9, :cond_c

    invoke-virtual {v3}, Ll/m;->a()F

    move-result v9

    const/high16 v12, 0x3f000000    # 0.5f

    cmpg-float v9, v9, v12

    if-lez v9, :cond_d

    :cond_c
    cmpl-float v2, v2, v7

    if-lez v2, :cond_5

    invoke-virtual {v3}, Ll/m;->b()F

    move-result v2

    const v3, 0x43f0c000    # 481.5f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_5

    :cond_d
    :goto_6
    iput v7, v1, Li/d;->r:F

    iget-object v2, v1, Li/d;->m:Li/e;

    iget-object v2, v2, Li/e;->a:Li/f;

    sget-object v3, Li/f;->g:Li/f;

    if-ne v2, v3, :cond_e

    iget-object v2, v1, Li/d;->c:Ll/g;

    invoke-virtual {v2, v0}, Ll/g;->p(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_e
    monitor-exit v8

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockHardwareCanvas()Landroid/graphics/Canvas;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_7
    move-object v2, v0

    goto :goto_8

    :catch_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    goto :goto_7

    :goto_8
    if-eqz v2, :cond_10

    :try_start_2
    iget-object v3, v1, Li/d;->d:Ljava/lang/Object;

    monitor-enter v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v12, v1, Li/d;->l:Ln/a;

    iget-object v14, v1, Li/d;->c:Ll/g;

    iget-object v15, v1, Li/d;->m:Li/e;

    iget-object v0, v1, Li/d;->b:Lj/a;

    iget-boolean v0, v0, Lj/a;->b:Z

    xor-int/lit8 v16, v0, 0x1

    iget v0, v1, Li/d;->n:F

    iget-object v6, v1, Li/d;->a:Le/f;

    invoke-virtual {v6}, Le/f;->e()I

    move-result v18

    iget-object v6, v1, Li/d;->a:Le/f;

    iget-object v6, v6, Le/f;->a:Ljava/lang/Object;

    check-cast v6, Landroid/content/SharedPreferences;

    const-string v7, "username"

    const-string v8, "NOOB"

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_f

    move-object/from16 v19, v8

    goto :goto_9

    :cond_f
    move-object/from16 v19, v6

    :goto_9
    iget-object v6, v1, Li/d;->a:Le/f;

    const-string v7, "ball_color"

    iget-object v6, v6, Le/f;->a:Ljava/lang/Object;

    check-cast v6, Landroid/content/SharedPreferences;

    invoke-interface {v6, v7, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v20

    iget-object v6, v1, Li/d;->f:Ljava/util/List;

    iget-object v7, v1, Li/d;->g:Ljava/lang/String;

    iget v8, v1, Li/d;->h:F

    iget-object v9, v1, Li/d;->a:Le/f;

    invoke-virtual {v9}, Le/f;->c()Ljava/lang/String;

    move-result-object v24

    iget-object v9, v1, Li/d;->a:Le/f;

    const-string v11, "bg_choice"

    iget-object v9, v9, Le/f;->a:Ljava/lang/Object;

    check-cast v9, Landroid/content/SharedPreferences;

    invoke-interface {v9, v11, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v25

    move-object v13, v2

    move/from16 v17, v0

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    invoke-virtual {v1, v2, v15}, Li/d;->q0(Landroid/graphics/Canvas;Li/e;)V

    invoke-virtual/range {v12 .. v25}, Ln/a;->e(Landroid/graphics/Canvas;Ll/g;Li/e;ZFILjava/lang/String;ILjava/util/List;Ljava/lang/String;FLjava/lang/String;I)V

    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_b

    :catchall_1
    move-exception v0

    goto :goto_a

    :catchall_2
    move-exception v0

    :try_start_5
    monitor-exit v3

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_a
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    throw v0

    :cond_10
    :goto_b
    move-wide v2, v4

    goto/16 :goto_0

    :goto_c
    monitor-exit v8

    throw v0

    :cond_11
    return-void
.end method

.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 25

    const-string v0, "holder"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Li/d;->l:Ln/a;

    move/from16 v2, p3

    iput v2, v1, Ln/a;->a:I

    move/from16 v3, p4

    iput v3, v1, Ln/a;->b:I

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x44340000    # 720.0f

    div-float/2addr v2, v3

    iput v2, v1, Ln/a;->c:F

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    move v2, v3

    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "createBitmap(...)"

    invoke-static {v4, v5}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Landroid/graphics/Canvas;

    invoke-direct {v12, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v6, 0xe2

    const/16 v7, 0xc2

    const/4 v13, 0x0

    invoke-static {v6, v7, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v12, v6}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v14, Landroid/graphics/Paint;

    const/4 v15, 0x1

    invoke-direct {v14, v15}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v6, 0x10

    invoke-static {v6, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v14, v6}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v2, v2

    const/high16 v16, 0x40000000    # 2.0f

    div-float v6, v2, v16

    invoke-virtual {v14, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    neg-float v11, v2

    const/4 v6, 0x2

    int-to-float v6, v6

    mul-float v17, v2, v6

    move-object v6, v12

    move v7, v11

    move/from16 v8, v17

    move/from16 v9, v17

    move v10, v11

    move/from16 v18, v11

    move-object v11, v14

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v7, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v7, v18

    move v8, v2

    move v9, v2

    move/from16 v10, v18

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v6, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v4, v6, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v2, v1, Ln/a;->j:Landroid/graphics/BitmapShader;

    invoke-virtual {v1}, Ln/a;->b()V

    iget v2, v1, Ln/a;->c:F

    iget v4, v1, Ln/a;->a:I

    int-to-float v4, v4

    const/high16 v6, 0x44020000    # 520.0f

    mul-float/2addr v6, v2

    sub-float/2addr v4, v6

    float-to-int v4, v4

    if-ge v4, v15, :cond_1

    move v4, v15

    :cond_1
    iget-object v6, v1, Ln/a;->n:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_2

    iget v2, v1, Ln/a;->b:I

    invoke-static {v6, v4, v2, v15}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2, v3, v15}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v4, 0x73

    invoke-static {v4, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    iput-object v2, v1, Ln/a;->h:Landroid/graphics/Bitmap;

    goto/16 :goto_2

    :cond_2
    iget v6, v1, Ln/a;->b:I

    invoke-static {v4, v6, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-static {v3, v5}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    new-instance v6, Landroid/graphics/LinearGradient;

    int-to-float v4, v4

    const/16 v7, 0x96

    const/16 v8, 0x9a

    const/16 v9, 0xa0

    invoke-static {v7, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v22

    const/16 v7, 0x7c

    const/16 v8, 0x82

    const/16 v12, 0x78

    invoke-static {v12, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v23

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v6

    move/from16 v20, v4

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v6, v1, Ln/a;->b:I

    int-to-float v10, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v5

    move v9, v4

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    const/16 v6, 0x22

    const/16 v7, 0x1e

    invoke-static {v12, v7, v7, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v2

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float v9, v2, v6

    iget v6, v1, Ln/a;->b:I

    int-to-float v10, v6

    move-object v6, v5

    move v7, v9

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v15}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v7, 0x2d

    invoke-static {v7, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v15}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v8, v2, v16

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v8, 0x46

    const/16 v9, 0xff

    invoke-static {v8, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v8, 0x42300000    # 44.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/high16 v9, 0x434c0000    # 204.0f

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/high16 v10, 0x43b60000    # 364.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const/high16 v11, 0x44030000    # 524.0f

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    filled-new-array {v8, v9, v10, v11}, [Ljava/lang/Float;

    move-result-object v8

    invoke-static {v8}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    new-instance v10, Landroid/graphics/RectF;

    const/high16 v11, 0x41600000    # 14.0f

    mul-float/2addr v11, v2

    mul-float v12, v9, v2

    sub-float v14, v4, v11

    const/high16 v15, 0x42e80000    # 116.0f

    add-float/2addr v9, v15

    mul-float/2addr v9, v2

    invoke-direct {v10, v11, v12, v14, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v9, 0x41200000    # 10.0f

    mul-float/2addr v9, v2

    invoke-virtual {v5, v10, v9, v9, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v5, v10, v9, v9, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_3
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    const/16 v6, 0x32

    const/16 v7, 0x5a

    const/16 v8, 0x37

    invoke-static {v7, v6, v6, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v12, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v2

    invoke-virtual {v12, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :goto_1
    const/4 v6, 0x5

    if-ge v13, v6, :cond_4

    int-to-float v6, v13

    const/high16 v7, 0x41100000    # 9.0f

    mul-float/2addr v6, v7

    const/high16 v7, 0x41900000    # 18.0f

    add-float/2addr v6, v7

    mul-float/2addr v6, v2

    sub-float v9, v4, v6

    const/high16 v6, 0x41000000    # 8.0f

    mul-float v8, v2, v6

    const/high16 v6, 0x41d00000    # 26.0f

    mul-float v10, v2, v6

    move-object v6, v5

    move v7, v9

    move-object v11, v12

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_4
    iput-object v3, v1, Ln/a;->h:Landroid/graphics/Bitmap;

    :goto_2
    invoke-virtual {v1}, Ln/a;->c()V

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Li/d;->x:Z

    iput-boolean p1, p0, Li/d;->w:Z

    new-instance p1, Ljava/lang/Thread;

    const-string v0, "GameLoop"

    invoke-direct {p1, p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    iput-object p1, p0, Li/d;->v:Ljava/lang/Thread;

    return-void
.end method

.method public final surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2

    const-string v0, "holder"

    invoke-static {p1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Li/d;->x:Z

    iput-boolean p1, p0, Li/d;->w:Z

    iget-object p1, p0, Li/d;->v:Ljava/lang/Thread;

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, v0, v1}, Ljava/lang/Thread;->join(J)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Li/d;->v:Ljava/lang/Thread;

    return-void
.end method
