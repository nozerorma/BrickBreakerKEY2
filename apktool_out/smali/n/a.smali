.class public final Ln/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final A:Landroid/graphics/Rect;

.field public final B:Landroid/graphics/Paint;

.field public final C:Landroid/graphics/Paint;

.field public final D:Landroid/graphics/Paint;

.field public final E:Landroid/graphics/Paint;

.field public final F:Landroid/graphics/Paint;

.field public final G:Landroid/graphics/Paint;

.field public final H:Landroid/graphics/Paint;

.field public final I:Landroid/graphics/Paint;

.field public final J:Landroid/graphics/Paint;

.field public final K:Landroid/graphics/Paint;

.field public final L:Landroid/graphics/Paint;

.field public final M:Landroid/graphics/Paint;

.field public final N:Landroid/graphics/RectF;

.field public final O:Landroid/graphics/RectF;

.field public final P:Landroid/graphics/Paint;

.field public final Q:Landroid/graphics/Paint;

.field public a:I

.field public b:I

.field public c:F

.field public d:Ljava/lang/String;

.field public e:I

.field public f:Ljava/lang/String;

.field public g:Landroid/graphics/Bitmap;

.field public h:Landroid/graphics/Bitmap;

.field public i:Landroid/graphics/Bitmap;

.field public j:Landroid/graphics/BitmapShader;

.field public final k:[Landroid/graphics/Bitmap;

.field public l:I

.field public m:I

.field public n:Landroid/graphics/Bitmap;

.field public o:Landroid/graphics/Bitmap;

.field public p:Landroid/graphics/Bitmap;

.field public q:Landroid/graphics/Bitmap;

.field public r:Landroid/graphics/Bitmap;

.field public s:Landroid/graphics/Bitmap;

.field public t:Landroid/graphics/Bitmap;

.field public u:Landroid/graphics/Bitmap;

.field public v:J

.field public final w:[Landroid/graphics/Bitmap;

.field public final x:[I

.field public final y:Landroid/graphics/Paint;

.field public z:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>()V
    .locals 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2d0

    iput v0, p0, Ln/a;->a:I

    iput v0, p0, Ln/a;->b:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ln/a;->c:F

    const-string v1, "NOOB"

    iput-object v1, p0, Ln/a;->d:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, p0, Ln/a;->f:Ljava/lang/String;

    const/4 v1, 0x6

    new-array v1, v1, [Landroid/graphics/Bitmap;

    iput-object v1, p0, Ln/a;->k:[Landroid/graphics/Bitmap;

    const/4 v1, -0x1

    iput v1, p0, Ln/a;->m:I

    const/16 v2, 0x8

    new-array v2, v2, [Landroid/graphics/Bitmap;

    iput-object v2, p0, Ln/a;->w:[Landroid/graphics/Bitmap;

    const/16 v2, 0xc

    const/16 v3, 0xe

    invoke-static {v2, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v2, 0xdc

    const/16 v3, 0x1e

    const/16 v12, 0x5a

    invoke-static {v3, v12, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const/16 v2, 0x19

    const/16 v6, 0xc8

    invoke-static {v6, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-static {v6, v3, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v8, 0xaf

    const/16 v9, 0x37

    const/16 v10, 0xd2

    invoke-static {v10, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    const/16 v9, 0x46

    const/16 v11, 0x8c

    invoke-static {v9, v11, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-static {v11, v9, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    const/16 v13, 0x28

    invoke-static {v6, v13, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    move v6, v2

    move v9, v10

    move v10, v11

    move v11, v3

    filled-new-array/range {v4 .. v11}, [I

    move-result-object v2

    iput-object v2, p0, Ln/a;->x:[I

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ln/a;->y:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Ln/a;->A:Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Ln/a;->B:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ln/a;->C:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ln/a;->D:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ln/a;->E:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ln/a;->F:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v5, 0xff

    invoke-static {v5, v12, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v2, p0, Ln/a;->G:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ln/a;->H:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v6, 0xd6

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v8, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v9, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v10, 0x40800000    # 4.0f

    const/high16 v11, 0x40400000    # 3.0f

    const/high16 v12, -0x1000000

    invoke-virtual {v2, v10, v11, v11, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iput-object v2, p0, Ln/a;->I:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v10, 0x40000000    # 2.0f

    invoke-virtual {v2, v11, v10, v10, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iput-object v2, p0, Ln/a;->J:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {v8, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v2, v3, v11, v11, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iput-object v2, p0, Ln/a;->K:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {v2, v10, v0, v0, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iput-object v2, p0, Ln/a;->L:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iput-object v0, p0, Ln/a;->M:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ln/a;->N:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ln/a;->O:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ln/a;->P:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/16 v1, 0x73

    invoke-static {v1, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v0, p0, Ln/a;->Q:Landroid/graphics/Paint;

    return-void
.end method

.method public static final h(Ln/a;FLandroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;F)V
    .locals 2

    iget-object v0, p0, Ln/a;->I:Landroid/graphics/Paint;

    const/high16 v1, 0x41d00000    # 26.0f  (KEY2: HUD labels fit the narrow side panel)

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Ln/a;->J:Landroid/graphics/Paint;

    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float v1, p6, p1

    iget-object p0, p0, Ln/a;->I:Landroid/graphics/Paint;

    invoke-virtual {p2, p4, p3, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 p0, 0x42500000    # 52.0f

    add-float/2addr p6, p0

    mul-float/2addr p6, p1

    invoke-virtual {p2, p5, p3, p6, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static final k(Ln/a;Ll/m;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;FF)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p5

    iget v5, v1, Ll/m;->b:F

    const/4 v6, 0x2

    int-to-float v6, v6

    div-float/2addr v5, v6

    sub-float v5, v4, v5

    invoke-virtual {v0, v5}, Ln/a;->n(F)F

    move-result v5

    iget v1, v1, Ll/m;->b:F

    div-float/2addr v1, v6

    add-float/2addr v1, v4

    invoke-virtual {v0, v1}, Ln/a;->n(F)F

    move-result v1

    const/high16 v7, 0x41b80000    # 23.0f

    div-float/2addr v7, v6

    const v6, 0x441e8000    # 634.0f

    sub-float v8, v6, v7

    invoke-virtual {v0, v8}, Ln/a;->o(F)F

    move-result v8

    add-float/2addr v6, v7

    invoke-virtual {v0, v6}, Ln/a;->o(F)F

    move-result v6

    iget-object v7, v0, Ln/a;->N:Landroid/graphics/RectF;

    const/4 v15, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v7, v5, v8, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, v0, Ln/a;->y:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, v15, v7, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    :cond_0
    iget-object v2, v0, Ln/a;->D:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    const/16 v9, 0x78

    const/16 v10, 0xa5

    const/16 v13, 0xff

    invoke-static {v9, v10, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v16

    const/16 v9, 0x82

    const/16 v10, 0x12

    const/16 v11, 0x26

    invoke-static {v10, v11, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v9, v14

    move v11, v8

    move v13, v6

    move-object/from16 v19, v14

    move/from16 v14, v16

    move/from16 v15, v17

    move-object/from16 v16, v18

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v19

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v7, v5, v8, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v9, 0x41000000    # 8.0f

    mul-float v9, v9, p4

    invoke-virtual {v3, v7, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/16 v9, 0x54

    const/16 v10, 0xe

    const/16 v11, 0x18

    invoke-static {v10, v11, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v9, v6, v8

    const v10, 0x3e4ccccd    # 0.2f

    mul-float/2addr v9, v10

    add-float/2addr v9, v8

    const/high16 v10, 0x41200000    # 10.0f

    mul-float v10, v10, p4

    add-float v11, v5, v10

    invoke-virtual {v7, v5, v9, v11, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float v5, v5, p4

    invoke-virtual {v3, v7, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sub-float v10, v1, v10

    invoke-virtual {v7, v10, v9, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {v3, v7, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/16 v1, 0xf2

    const/16 v5, 0xc8

    const/16 v6, 0xeb

    const/16 v9, 0xff

    invoke-static {v5, v6, v1, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v4}, Ln/a;->n(F)F

    move-result v1

    const/high16 v5, 0x41100000    # 9.0f

    mul-float v5, v5, p4

    sub-float/2addr v1, v5

    const/high16 v6, 0x40200000    # 2.5f

    mul-float v6, v6, p4

    add-float/2addr v6, v8

    invoke-virtual {v0, v4}, Ln/a;->n(F)F

    move-result v0

    add-float/2addr v0, v5

    const/high16 v4, 0x40d00000    # 6.5f

    mul-float v4, v4, p4

    add-float/2addr v4, v8

    invoke-virtual {v7, v1, v6, v0, v4}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v0, 0x40400000    # 3.0f

    mul-float v0, v0, p4

    invoke-virtual {v3, v7, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static final l(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 1

    const-string v0, "fonts/"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final m(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    const-string v0, "sprites/"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {p0, v1}, LB/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v1, p1

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {p0, p1}, LB/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_0
    return-object v1
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Rect;
    .locals 4

    iget-object v0, p0, Ln/a;->z:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x9

    mul-int v2, p1, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    mul-int/2addr p1, v1

    iget-object v1, p0, Ln/a;->A:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2, v0, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-object v1
.end method

.method public final b()V
    .locals 24

    move-object/from16 v0, p0

    iget v1, v0, Ln/a;->c:F

    const/high16 v2, 0x44020000    # 520.0f

    mul-float/2addr v2, v1

    float-to-int v2, v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    move v2, v3

    :cond_0
    iget v4, v0, Ln/a;->l:I

    iput v4, v0, Ln/a;->m:I

    const/4 v5, 0x5

    const/4 v6, 0x0

    invoke-static {v4, v6, v5}, LB/d;->i(III)I

    move-result v4

    iget-object v5, v0, Ln/a;->k:[Landroid/graphics/Bitmap;

    aget-object v4, v5, v4

    if-eqz v4, :cond_1

    iget v1, v0, Ln/a;->b:I

    invoke-static {v4, v2, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Ln/a;->g:Landroid/graphics/Bitmap;

    return-void

    :cond_1
    iget v4, v0, Ln/a;->b:I

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "createBitmap(...)"

    invoke-static {v4, v5}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v5, 0xc0

    const/16 v8, 0xb8

    const/16 v9, 0xbc

    invoke-static {v8, v9, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v8, Landroid/graphics/RectF;

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v9, 0x42b40000    # 90.0f

    const/high16 v10, 0x435c0000    # 220.0f

    const/high16 v11, 0x43820000    # 260.0f

    invoke-direct {v8, v5, v9, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v9, Landroid/graphics/RectF;

    const/high16 v5, 0x43700000    # 240.0f

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v11, 0x43eb0000    # 470.0f

    const/high16 v12, 0x43480000    # 200.0f

    invoke-direct {v9, v5, v10, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v10, Landroid/graphics/RectF;

    const/high16 v5, 0x43a00000    # 320.0f

    const/high16 v12, 0x42700000    # 60.0f

    const/high16 v13, 0x43910000    # 290.0f

    invoke-direct {v10, v12, v13, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v11, Landroid/graphics/RectF;

    const/high16 v5, 0x43aa0000    # 340.0f

    const/high16 v12, 0x43660000    # 230.0f

    const/high16 v13, 0x43fa0000    # 500.0f

    const/high16 v14, 0x43d70000    # 430.0f

    invoke-direct {v11, v5, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v12, Landroid/graphics/RectF;

    const/high16 v14, 0x44250000    # 660.0f

    const/high16 v15, 0x41a00000    # 20.0f

    const/high16 v6, 0x437a0000    # 250.0f

    invoke-direct {v12, v15, v13, v6, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v13, Landroid/graphics/RectF;

    const/high16 v6, 0x438c0000    # 280.0f

    const/high16 v14, 0x43e60000    # 460.0f

    const/high16 v15, 0x43f00000    # 480.0f

    const v3, 0x44228000    # 650.0f

    invoke-direct {v13, v6, v14, v15, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v14, Landroid/graphics/RectF;

    const/high16 v3, 0x43c80000    # 400.0f

    const/high16 v6, 0x43160000    # 150.0f

    invoke-direct {v14, v6, v6, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    filled-new-array/range {v8 .. v14}, [Landroid/graphics/RectF;

    move-result-object v3

    invoke-static {v3}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v9, 0x40200000    # 2.5f

    mul-float/2addr v9, v1

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v10, 0x5a

    const/16 v11, 0xff

    invoke-static {v10, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10, v6}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v6, 0x2e

    const/16 v8, 0x28

    const/16 v9, 0x3c

    invoke-static {v9, v8, v8, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    const/16 v8, 0x1a

    invoke-static {v8, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    new-instance v9, Landroid/graphics/RectF;

    iget v12, v8, Landroid/graphics/RectF;->left:F

    mul-float/2addr v12, v1

    iget v13, v8, Landroid/graphics/RectF;->top:F

    mul-float/2addr v13, v1

    iget v14, v8, Landroid/graphics/RectF;->right:F

    mul-float/2addr v14, v1

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v8, v1

    invoke-direct {v9, v12, v13, v14, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v1

    invoke-virtual {v7, v9, v8, v8, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v9, v8, v8, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v12, -0x40400000    # -1.5f

    mul-float/2addr v12, v1

    invoke-virtual {v9, v12, v12}, Landroid/graphics/RectF;->offset(FF)V

    invoke-virtual {v7, v9, v8, v8, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_2
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    new-instance v1, Landroid/graphics/LinearGradient;

    int-to-float v10, v2

    const/16 v2, 0x1e

    invoke-static {v2, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v3, 0x18

    const/4 v5, 0x0

    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    filled-new-array {v2, v5, v3}, [I

    move-result-object v21

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v22, 0x0

    move-object/from16 v16, v1

    move/from16 v19, v10

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v1, v0, Ln/a;->b:I

    int-to-float v11, v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iput-object v4, v0, Ln/a;->g:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final c()V
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Ln/a;->c:F

    iget v2, v0, Ln/a;->l:I

    const/4 v3, 0x0

    const/4 v4, 0x5

    invoke-static {v2, v3, v4}, LB/d;->i(III)I

    move-result v2

    iget-object v5, v0, Ln/a;->k:[Landroid/graphics/Bitmap;

    aget-object v2, v5, v2

    if-nez v2, :cond_0

    iget-object v2, v0, Ln/a;->o:Landroid/graphics/Bitmap;

    :cond_0
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Ln/a;->a:I

    int-to-float v4, v4

    iget v5, v0, Ln/a;->b:I

    int-to-float v5, v5

    div-float/2addr v4, v1

    div-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v1, v4

    float-to-int v1, v1

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/4 v4, 0x1

    invoke-static {v2, v1, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v4, "createScaledBitmap(...)"

    invoke-static {v2, v4}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget v4, v0, Ln/a;->a:I

    sub-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    iget v5, v0, Ln/a;->b:I

    sub-int/2addr v3, v5

    div-int/lit8 v3, v3, 0x2

    invoke-static {v2, v1, v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Ln/a;->i:Landroid/graphics/Bitmap;

    if-eq v2, v1, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    return-void

    :cond_2
    iget v2, v0, Ln/a;->a:I

    iget v5, v0, Ln/a;->b:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v5, "createBitmap(...)"

    invoke-static {v2, v5}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    new-instance v6, Landroid/graphics/LinearGradient;

    iget v7, v0, Ln/a;->a:I

    int-to-float v15, v7

    const/16 v7, 0xa0

    const/16 v8, 0x96

    const/16 v9, 0x9a

    invoke-static {v8, v9, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    const/16 v7, 0x82

    const/16 v8, 0x78

    const/16 v9, 0x7c

    invoke-static {v8, v9, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x0

    move-object v12, v6

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v6, v0, Ln/a;->a:I

    int-to-float v9, v6

    iget v6, v0, Ln/a;->b:I

    int-to-float v10, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v5

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    const/16 v6, 0x37

    const/16 v7, 0x32

    const/16 v8, 0x5a

    invoke-static {v8, v7, v7, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v12, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v1

    invoke-virtual {v12, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :goto_0
    if-ge v3, v4, :cond_3

    iget v6, v0, Ln/a;->a:I

    int-to-float v6, v6

    int-to-float v7, v3

    const/high16 v8, 0x41100000    # 9.0f

    mul-float/2addr v7, v8

    const/high16 v8, 0x41900000    # 18.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v1

    sub-float v9, v6, v7

    const/high16 v6, 0x41000000    # 8.0f

    mul-float v8, v1, v6

    const/high16 v6, 0x41d00000    # 26.0f

    mul-float v10, v1, v6

    move-object v6, v5

    move v7, v9

    move-object v11, v12

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    iput-object v2, v0, Ln/a;->i:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final d(II)Landroid/graphics/RectF;
    .locals 4

    iget v0, p0, Ln/a;->c:F

    const v1, 0x4240cccd    # 48.2f

    mul-float v2, v0, v1

    const/high16 v3, 0x41d00000    # 26.0f

    mul-float/2addr v0, v3

    int-to-float p1, p1

    mul-float/2addr p1, v1

    invoke-virtual {p0, p1}, Ln/a;->n(F)F

    move-result p1

    int-to-float p2, p2

    mul-float/2addr p2, v3

    const/4 v1, 0x0

    add-float/2addr p2, v1

    invoke-virtual {p0, p2}, Ln/a;->o(F)F

    move-result p2

    iget-object v1, p0, Ln/a;->O:Landroid/graphics/RectF;

    add-float/2addr v2, p1

    add-float/2addr v0, p2

    invoke-virtual {v1, p1, p2, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-object v1
.end method

.method public final e(Landroid/graphics/Canvas;Ll/g;Li/e;ZFILjava/lang/String;ILjava/util/List;Ljava/lang/String;FLjava/lang/String;I)V
    .locals 42

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v10, p8

    move-object/from16 v0, p10

    move/from16 v1, p13

    iget-object v13, v6, Ln/a;->M:Landroid/graphics/Paint;

    const v18, 0x3eb33333    # 0.35f

    const-string v2, "e"

    invoke-static {v8, v2}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "menu"

    invoke-static {v9, v2}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "lbStatus"

    invoke-static {v0, v2}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v2, p7

    iput-object v2, v6, Ln/a;->d:Ljava/lang/String;

    iput v10, v6, Ln/a;->e:I

    move-object/from16 v2, p12

    iput-object v2, v6, Ln/a;->f:Ljava/lang/String;

    iget v2, v6, Ln/a;->l:I

    const/4 v3, 0x5

    const/4 v14, 0x0

    if-ne v1, v2, :cond_0

    iget v2, v6, Ln/a;->m:I

    if-eq v2, v1, :cond_1

    :cond_0
    invoke-static {v1, v14, v3}, LB/d;->i(III)I

    move-result v1

    iput v1, v6, Ln/a;->l:I

    invoke-virtual/range {p0 .. p0}, Ln/a;->b()V

    invoke-virtual/range {p0 .. p0}, Ln/a;->c()V

    :cond_1
    iget v2, v6, Ln/a;->c:F

    iget-object v1, v9, Li/e;->a:Li/f;

    sget-object v3, Li/f;->a:Li/f;

    iget-object v4, v6, Ln/a;->L:Landroid/graphics/Paint;

    iget-object v5, v6, Ln/a;->y:Landroid/graphics/Paint;

    iget-object v11, v6, Ln/a;->N:Landroid/graphics/RectF;

    iget-object v14, v6, Ln/a;->K:Landroid/graphics/Paint;

    const/high16 v21, 0x41b00000    # 22.0f

    const/high16 v22, 0x41100000    # 9.0f

    const/high16 v23, 0x41800000    # 16.0f

    const/high16 v24, 0x40800000    # 4.0f

    const/16 v25, -0x1

    const/high16 v26, 0x40000000    # 2.0f

    const/4 v15, 0x0

    if-eq v1, v3, :cond_2

    sget-object v12, Li/f;->b:Li/f;

    if-eq v1, v12, :cond_2

    sget-object v12, Li/f;->c:Li/f;

    if-eq v1, v12, :cond_2

    sget-object v12, Li/f;->d:Li/f;

    if-eq v1, v12, :cond_2

    sget-object v12, Li/f;->e:Li/f;

    if-ne v1, v12, :cond_3

    :cond_2
    move-object v1, v9

    move-object v12, v14

    goto/16 :goto_19

    :cond_3
    iget-object v0, v6, Ln/a;->g:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v7, v0, v1, v1, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_4
    iget-object v0, v6, Ln/a;->h:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    const/high16 v3, 0x44020000    # 520.0f

    mul-float/2addr v3, v2

    invoke-virtual {v7, v0, v3, v1, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_5
    iget-object v0, v9, Li/e;->a:Li/f;

    sget-object v1, Li/f;->g:Li/f;

    sget-object v12, Li/f;->f:Li/f;

    if-eq v0, v1, :cond_7

    if-ne v0, v12, :cond_6

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    :goto_0
    const/4 v3, 0x1

    goto :goto_2

    :cond_7
    :goto_1
    const/4 v0, 0x1

    goto :goto_0

    :goto_2
    xor-int/lit8 v15, v0, 0x1

    const/4 v3, 0x0

    invoke-virtual {v6, v7, v15, v0, v3}, Ln/a;->g(Landroid/graphics/Canvas;ZZZ)V

    iget-object v0, v9, Li/e;->a:Li/f;

    if-eq v0, v1, :cond_8

    if-eq v0, v12, :cond_8

    iget v0, v8, Ll/g;->h:I

    move-object/from16 p7, p0

    move-object/from16 p8, p1

    move-object/from16 p9, p3

    move/from16 p10, p4

    move/from16 p11, p5

    move/from16 p12, v0

    move/from16 p13, p6

    invoke-virtual/range {p7 .. p13}, Ln/a;->j(Landroid/graphics/Canvas;Li/e;ZFII)V

    return-void

    :cond_8
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Ln/a;->n(F)F

    move-result v1

    invoke-virtual {v6, v0}, Ln/a;->o(F)F

    move-result v3

    const/high16 v15, 0x43f10000    # 482.0f

    invoke-virtual {v6, v15}, Ln/a;->n(F)F

    move-result v0

    const v15, 0x442d8000    # 694.0f

    invoke-virtual {v6, v15}, Ln/a;->o(F)F

    move-result v15

    invoke-virtual {v7, v1, v3, v0, v15}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    iget-object v0, v8, Ll/g;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v15, v6, Ln/a;->H:Landroid/graphics/Paint;

    if-eqz v1, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll/b;

    iget-boolean v3, v1, Ll/b;->f:Z

    if-eqz v3, :cond_10

    iget v3, v6, Ln/a;->c:F

    move-object/from16 v19, v0

    iget v0, v1, Ll/b;->b:I

    move-object/from16 v28, v4

    iget v4, v1, Ll/b;->a:I

    invoke-virtual {v6, v4, v0}, Ln/a;->d(II)Landroid/graphics/RectF;

    move-result-object v0

    iget-boolean v4, v1, Ll/b;->d:Z

    if-eqz v4, :cond_9

    move-object/from16 v30, v12

    move-object/from16 v29, v14

    const/16 v12, 0x8

    goto :goto_4

    :cond_9
    move-object/from16 v29, v14

    iget v14, v1, Ll/b;->c:I

    move-object/from16 v30, v12

    const/4 v12, 0x3

    if-lt v14, v12, :cond_a

    const/4 v12, 0x7

    goto :goto_4

    :cond_a
    const/4 v12, 0x2

    if-ne v14, v12, :cond_b

    const/4 v12, 0x6

    goto :goto_4

    :cond_b
    const/4 v12, 0x5

    :goto_4
    invoke-virtual {v6, v12}, Ln/a;->a(I)Landroid/graphics/Rect;

    move-result-object v12

    if-eqz v12, :cond_c

    iget-object v1, v6, Ln/a;->z:Landroid/graphics/Bitmap;

    invoke-static {v1}, Ly/c;->b(Ljava/lang/Object;)V

    invoke-virtual {v7, v1, v12, v0, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_7

    :cond_c
    if-eqz v4, :cond_d

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v4, 0x96

    invoke-static {v4, v4, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v12, Lo/a;

    invoke-direct {v12, v1, v4}, Lo/a;-><init>(Ljava/io/Serializable;Ljava/lang/Integer;)V

    :goto_5
    const/4 v14, 0x5

    goto :goto_6

    :cond_d
    iget v1, v1, Ll/b;->c:I

    const/16 v4, 0x3c

    const/4 v12, 0x3

    if-lt v1, v12, :cond_e

    const/16 v1, 0x46

    const/16 v12, 0xff

    invoke-static {v12, v1, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v4, 0xf

    const/16 v12, 0x14

    const/16 v14, 0x8c

    invoke-static {v14, v12, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v12, Lo/a;

    invoke-direct {v12, v1, v4}, Lo/a;-><init>(Ljava/io/Serializable;Ljava/lang/Integer;)V

    goto :goto_5

    :cond_e
    const/4 v12, 0x2

    if-ne v1, v12, :cond_f

    const/16 v1, 0x23

    const/16 v4, 0xbe

    const/16 v12, 0x1c

    invoke-static {v4, v1, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v4, 0xe

    const/16 v12, 0xa

    const/16 v14, 0x6e

    invoke-static {v14, v4, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v12, Lo/a;

    invoke-direct {v12, v1, v4}, Lo/a;-><init>(Ljava/io/Serializable;Ljava/lang/Integer;)V

    goto :goto_5

    :cond_f
    const/16 v12, 0xa

    const/16 v1, 0x78

    const/16 v14, 0xc

    invoke-static {v1, v14, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v12, 0x4

    const/4 v14, 0x5

    invoke-static {v4, v14, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v12, Lo/a;

    invoke-direct {v12, v1, v4}, Lo/a;-><init>(Ljava/io/Serializable;Ljava/lang/Integer;)V

    :goto_6
    iget-object v1, v12, Lo/a;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v4, v12, Lo/a;->b:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iget v12, v0, Landroid/graphics/RectF;->left:F

    mul-float v16, v3, v26

    add-float v12, v12, v16

    iget v14, v0, Landroid/graphics/RectF;->top:F

    add-float v14, v14, v16

    iget v9, v0, Landroid/graphics/RectF;->right:F

    sub-float v9, v9, v16

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v0, v0, v16

    invoke-virtual {v11, v12, v14, v9, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, v6, Ln/a;->C:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v1, v3, v24

    invoke-virtual {v7, v11, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v15, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v0

    invoke-virtual {v15, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v15, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v7, v11, v1, v1, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_7
    move-object/from16 v9, p3

    move-object/from16 v0, v19

    move-object/from16 v4, v28

    move-object/from16 v14, v29

    move-object/from16 v12, v30

    goto/16 :goto_3

    :cond_10
    move-object/from16 v9, p3

    goto/16 :goto_3

    :cond_11
    move-object/from16 v28, v4

    move-object/from16 v30, v12

    move-object/from16 v29, v14

    const/16 v4, 0x96

    const/16 v12, 0xa

    iget-object v0, v8, Ll/g;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v9, "iterator(...)"

    invoke-static {v0, v9}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v14, "next(...)"

    if-eqz v1, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v14}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ll/e;

    iget-object v3, v6, Ln/a;->z:Landroid/graphics/Bitmap;

    if-nez v3, :cond_12

    goto :goto_9

    :cond_12
    iget v14, v1, Ll/e;->c:F

    sub-float v14, v18, v14

    const/16 v16, 0x0

    cmpg-float v19, v14, v16

    if-gez v19, :cond_13

    const/4 v14, 0x0

    :cond_13
    div-float v14, v14, v18

    const/high16 v16, 0x40a00000    # 5.0f

    mul-float v14, v14, v16

    float-to-int v14, v14

    const/4 v4, 0x0

    const/4 v12, 0x4

    invoke-static {v14, v4, v12}, LB/d;->i(III)I

    move-result v14

    rsub-int/lit8 v14, v14, 0x4

    invoke-virtual {v6, v14}, Ln/a;->a(I)Landroid/graphics/Rect;

    move-result-object v4

    if-nez v4, :cond_14

    goto :goto_9

    :cond_14
    iget v12, v1, Ll/e;->a:I

    iget v1, v1, Ll/e;->b:I

    invoke-virtual {v6, v12, v1}, Ln/a;->d(II)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v7, v3, v4, v1, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_9
    const/16 v4, 0x96

    const/16 v12, 0xa

    goto :goto_8

    :cond_15
    iget-object v0, v8, Ll/g;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0, v9}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v14}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ll/d;

    sget-object v3, Ll/n;->d:Ll/n;

    iget-object v4, v1, Ll/d;->c:Ll/n;

    if-ne v4, v3, :cond_17

    iget v3, v1, Ll/d;->a:F

    invoke-virtual {v6, v3}, Ln/a;->n(F)F

    move-result v3

    iget v1, v1, Ll/d;->b:F

    invoke-virtual {v6, v1}, Ln/a;->o(F)F

    move-result v1

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v4, v2

    iget-object v12, v6, Ln/a;->u:Landroid/graphics/Bitmap;

    if-eqz v12, :cond_16

    move-object/from16 p13, v0

    sub-float v0, v3, v4

    move-object/from16 v19, v15

    sub-float v15, v1, v4

    add-float/2addr v3, v4

    add-float/2addr v1, v4

    invoke-virtual {v11, v0, v15, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v0, 0x0

    invoke-virtual {v7, v12, v0, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move-object/from16 v31, v5

    goto/16 :goto_b

    :cond_16
    move-object/from16 p13, v0

    move-object/from16 v19, v15

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const v12, 0x3f8ccccd    # 1.1f

    mul-float/2addr v12, v4

    mul-float v15, v12, v18

    add-float/2addr v15, v1

    invoke-virtual {v0, v3, v15}, Landroid/graphics/Path;->moveTo(FF)V

    const v20, 0x3f0ccccd    # 0.55f

    mul-float v25, v4, v20

    sub-float v34, v3, v25

    const v31, 0x3d4ccccd    # 0.05f

    mul-float v31, v31, v12

    sub-float v38, v1, v31

    mul-float v20, v20, v12

    sub-float v20, v1, v20

    const v31, 0x3e4ccccd    # 0.2f

    mul-float v12, v12, v31

    sub-float v37, v1, v12

    move-object/from16 v31, v0

    move/from16 v32, v34

    move/from16 v33, v38

    move/from16 v35, v20

    move/from16 v36, v3

    invoke-virtual/range {v31 .. v37}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-float v34, v3, v25

    move/from16 v32, v34

    move/from16 v33, v20

    move/from16 v35, v38

    move/from16 v37, v15

    invoke-virtual/range {v31 .. v37}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v3, 0x82

    const/16 v12, 0xf0

    const/16 v15, 0x5a

    invoke-static {v12, v15, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/16 v3, 0xdc

    move-object/from16 v31, v5

    const/16 v5, 0xc8

    const/16 v12, 0xff

    invoke-static {v15, v12, v5, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v3

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_b
    move-object/from16 v0, p13

    move-object/from16 v15, v19

    move-object/from16 v5, v31

    goto/16 :goto_a

    :cond_17
    move-object/from16 p13, v0

    move-object/from16 v31, v5

    move-object/from16 v19, v15

    const/4 v0, 0x2

    int-to-float v3, v0

    const/high16 v0, 0x42200000    # 40.0f

    div-float v15, v0, v3

    iget v0, v1, Ll/d;->a:F

    sub-float/2addr v0, v15

    invoke-virtual {v6, v0}, Ln/a;->n(F)F

    move-result v0

    iget v5, v1, Ll/d;->b:F

    div-float v3, v23, v3

    sub-float/2addr v5, v3

    invoke-virtual {v6, v5}, Ln/a;->o(F)F

    move-result v5

    iget v12, v1, Ll/d;->a:F

    add-float/2addr v12, v15

    invoke-virtual {v6, v12}, Ln/a;->n(F)F

    move-result v12

    iget v1, v1, Ll/d;->b:F

    add-float/2addr v1, v3

    invoke-virtual {v6, v1}, Ln/a;->o(F)F

    move-result v1

    invoke-virtual {v11, v0, v5, v12, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, v6, Ln/a;->F:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v3, v11, Landroid/graphics/RectF;->top:F

    iget v5, v11, Landroid/graphics/RectF;->bottom:F

    iget-boolean v12, v4, Ll/n;->b:Z

    if-eqz v12, :cond_18

    const/16 v12, 0xfa

    const/16 v10, 0xbe

    const/16 v15, 0x8c

    invoke-static {v15, v10, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    move/from16 v37, v12

    const/16 v12, 0x6e

    goto :goto_c

    :cond_18
    const/16 v10, 0xf0

    const/16 v12, 0x6e

    const/16 v15, 0x8c

    invoke-static {v10, v12, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    move/from16 v37, v17

    :goto_c
    iget-boolean v10, v4, Ll/n;->b:Z

    if-eqz v10, :cond_19

    const/16 v10, 0x28

    const/16 v12, 0x64

    const/16 v15, 0xc8

    invoke-static {v10, v12, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    move/from16 v38, v10

    const/16 v12, 0x1e

    goto :goto_d

    :cond_19
    const/16 v10, 0xa0

    const/16 v12, 0x1e

    invoke-static {v10, v12, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    move/from16 v38, v10

    :goto_d
    sget-object v39, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v33, 0x0

    const/16 v35, 0x0

    move-object/from16 v32, v1

    move/from16 v34, v3

    move/from16 v36, v5

    invoke-direct/range {v32 .. v39}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    mul-float v1, v2, v22

    invoke-virtual {v7, v11, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr v0, v2

    invoke-virtual {v13, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    mul-float v3, v2, v24

    add-float/2addr v3, v1

    iget-object v1, v4, Ll/n;->a:Ljava/lang/String;

    invoke-virtual {v7, v1, v0, v3, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v10, p8

    goto/16 :goto_b

    :cond_1a
    move-object/from16 v31, v5

    move-object/from16 v19, v15

    iget-object v0, v8, Ll/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    invoke-static {v10, v9}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v14}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ll/c;

    iget v1, v0, Ll/c;->a:F

    iget-boolean v3, v0, Ll/c;->c:Z

    if-eqz v3, :cond_1b

    invoke-virtual {v6, v1}, Ln/a;->n(F)F

    move-result v3

    mul-float v4, v2, v26

    sub-float/2addr v3, v4

    const/4 v5, 0x0

    invoke-virtual {v6, v5}, Ln/a;->o(F)F

    move-result v12

    invoke-virtual {v6, v1}, Ln/a;->n(F)F

    move-result v1

    add-float/2addr v4, v1

    iget v0, v0, Ll/c;->b:F

    invoke-virtual {v6, v0}, Ln/a;->o(F)F

    move-result v5

    iget-object v13, v6, Ln/a;->G:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v3

    move v15, v2

    move v2, v12

    const/4 v12, 0x7

    move v3, v4

    move-object/from16 v40, v28

    move v4, v5

    move-object/from16 v41, v31

    move-object v5, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v2, v15

    goto :goto_e

    :cond_1b
    move v15, v2

    move-object/from16 v40, v28

    move-object/from16 v41, v31

    const/4 v12, 0x7

    invoke-virtual {v6, v1}, Ln/a;->n(F)F

    move-result v2

    mul-float v3, v15, v26

    sub-float/2addr v2, v3

    iget v4, v0, Ll/c;->b:F

    invoke-virtual {v6, v4}, Ln/a;->o(F)F

    move-result v4

    mul-float v5, v15, v22

    sub-float/2addr v4, v5

    invoke-virtual {v6, v1}, Ln/a;->n(F)F

    move-result v1

    add-float/2addr v3, v1

    iget v0, v0, Ll/c;->b:F

    invoke-virtual {v6, v0}, Ln/a;->o(F)F

    move-result v5

    iget-object v13, v6, Ln/a;->G:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v2

    move v2, v4

    move v4, v5

    move-object v5, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v2, v15

    move-object/from16 v28, v40

    move-object/from16 v31, v41

    goto :goto_e

    :cond_1c
    move v15, v2

    move-object/from16 v40, v28

    move-object/from16 v41, v31

    const/4 v12, 0x7

    iget v10, v6, Ln/a;->c:F

    iget-object v0, v8, Ll/g;->p:Ll/n;

    sget-object v1, Ll/n;->c:Ll/n;

    if-ne v0, v1, :cond_1d

    iget-object v0, v6, Ln/a;->q:Landroid/graphics/Bitmap;

    goto :goto_f

    :cond_1d
    const/4 v0, 0x0

    :goto_f
    if-nez v0, :cond_1e

    iget-object v0, v6, Ln/a;->p:Landroid/graphics/Bitmap;

    :cond_1e
    move-object v13, v0

    iget-object v5, v8, Ll/g;->o:Ll/m;

    iget v4, v5, Ll/m;->a:F

    move-object/from16 v0, p0

    move-object v1, v5

    move-object v2, v13

    move-object/from16 v3, p1

    move/from16 v18, v4

    move v4, v10

    move-object/from16 p7, v5

    move/from16 v5, v18

    invoke-static/range {v0 .. v5}, Ln/a;->k(Ln/a;Ll/m;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;FF)V

    iget-boolean v0, v8, Ll/g;->w:Z

    if-eqz v0, :cond_20

    invoke-virtual/range {p7 .. p7}, Ll/m;->a()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1f

    move-object/from16 v1, p7

    iget v0, v1, Ll/m;->a:F

    const/high16 v2, 0x43f10000    # 482.0f

    add-float v5, v0, v2

    move-object/from16 v0, p0

    move-object v2, v13

    move-object/from16 v3, p1

    move v4, v10

    invoke-static/range {v0 .. v5}, Ln/a;->k(Ln/a;Ll/m;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;FF)V

    goto :goto_10

    :cond_1f
    move-object/from16 v1, p7

    const/high16 v2, 0x43f10000    # 482.0f

    invoke-virtual {v1}, Ll/m;->b()F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_20

    iget v0, v1, Ll/m;->a:F

    sub-float v5, v0, v2

    move-object/from16 v0, p0

    move-object v2, v13

    move-object/from16 v3, p1

    move v4, v10

    invoke-static/range {v0 .. v5}, Ln/a;->k(Ln/a;Ll/m;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;FF)V

    :cond_20
    :goto_10
    iget-object v0, v6, Ln/a;->w:[Landroid/graphics/Bitmap;

    move/from16 v1, p8

    const/4 v2, 0x0

    invoke-static {v1, v2, v12}, LB/d;->i(III)I

    move-result v3

    aget-object v0, v0, v3

    iget-object v2, v8, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v2, v9}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v14}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ll/a;

    iget v4, v3, Ll/a;->e:F

    if-eqz v0, :cond_21

    iget v5, v3, Ll/a;->a:F

    sub-float/2addr v5, v4

    invoke-virtual {v6, v5}, Ln/a;->n(F)F

    move-result v5

    iget v9, v3, Ll/a;->b:F

    sub-float/2addr v9, v4

    invoke-virtual {v6, v9}, Ln/a;->o(F)F

    move-result v9

    iget v10, v3, Ll/a;->a:F

    add-float/2addr v10, v4

    invoke-virtual {v6, v10}, Ln/a;->n(F)F

    move-result v10

    iget v3, v3, Ll/a;->b:F

    add-float/2addr v3, v4

    invoke-virtual {v6, v3}, Ln/a;->o(F)F

    move-result v3

    invoke-virtual {v11, v5, v9, v10, v3}, Landroid/graphics/RectF;->set(FFFF)V

    move-object/from16 v5, v41

    const/4 v3, 0x0

    invoke-virtual {v7, v0, v3, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_11

    :cond_21
    move-object/from16 v5, v41

    iget-object v9, v6, Ln/a;->x:[I

    const/4 v10, 0x0

    invoke-static {v1, v10, v12}, LB/d;->i(III)I

    move-result v13

    aget v36, v9, v13

    iget-object v9, v6, Ln/a;->E:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    iget v13, v3, Ll/a;->a:F

    invoke-virtual {v6, v13}, Ln/a;->n(F)F

    move-result v13

    const v18, 0x3ecccccd    # 0.4f

    mul-float v18, v18, v4

    mul-float v18, v18, v15

    sub-float v32, v13, v18

    iget v13, v3, Ll/a;->b:F

    invoke-virtual {v6, v13}, Ln/a;->o(F)F

    move-result v13

    sub-float v33, v13, v18

    const v13, 0x400ccccd    # 2.2f

    mul-float/2addr v13, v4

    mul-float v34, v13, v15

    const/16 v13, 0xcd

    const/16 v12, 0xc8

    invoke-static {v12, v12, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v35

    sget-object v37, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v31, v10

    invoke-direct/range {v31 .. v37}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v10, v3, Ll/a;->a:F

    invoke-virtual {v6, v10}, Ln/a;->n(F)F

    move-result v10

    iget v3, v3, Ll/a;->b:F

    invoke-virtual {v6, v3}, Ln/a;->o(F)F

    move-result v3

    mul-float/2addr v4, v15

    invoke-virtual {v7, v10, v3, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v3, 0x0

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move-object/from16 v41, v5

    const/4 v12, 0x7

    goto/16 :goto_11

    :cond_22
    iget-object v0, v8, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ll/a;

    iget-boolean v2, v2, Ll/a;->f:Z

    if-eqz v2, :cond_23

    move-object/from16 v27, v1

    goto :goto_12

    :cond_24
    const/16 v27, 0x0

    :goto_12
    move-object/from16 v0, v27

    check-cast v0, Ll/a;

    if-eqz v0, :cond_25

    iget v1, v8, Ll/g;->z:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    iget v3, v0, Ll/a;->a:F

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const/high16 v9, 0x41f00000    # 30.0f

    float-to-double v9, v9

    mul-double/2addr v4, v9

    double-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, v0, Ll/a;->b:F

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v1, v9

    double-to-float v1, v1

    add-float/2addr v4, v1

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v2, v19

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x40200000    # 2.5f

    mul-float/2addr v1, v15

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v1, 0xd2

    const/4 v5, 0x0

    const/16 v9, 0xd6

    const/16 v10, 0xff

    invoke-static {v1, v10, v9, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Ll/a;->a:F

    invoke-virtual {v6, v1}, Ln/a;->n(F)F

    move-result v1

    iget v0, v0, Ll/a;->b:F

    invoke-virtual {v6, v0}, Ln/a;->o(F)F

    move-result v0

    invoke-virtual {v6, v3}, Ln/a;->n(F)F

    move-result v3

    invoke-virtual {v6, v4}, Ln/a;->o(F)F

    move-result v4

    move-object/from16 p7, p1

    move/from16 p8, v1

    move/from16 p9, v0

    move/from16 p10, v3

    move/from16 p11, v4

    move-object/from16 p12, v2

    invoke-virtual/range {p7 .. p12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_25
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget v0, v6, Ln/a;->c:F

    const/high16 v1, 0x441b0000    # 620.0f

    mul-float/2addr v1, v0

    iget v2, v8, Ll/g;->d:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42b00000    # 88.0f

    const-string v4, "SCORE"

    move-object/from16 p7, p0

    move/from16 p8, v0

    move-object/from16 p9, p1

    move/from16 p10, v1

    move-object/from16 p11, v4

    move-object/from16 p12, v2

    move/from16 p13, v3

    invoke-static/range {p7 .. p13}, Ln/a;->h(Ln/a;FLandroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;F)V

    iget v2, v8, Ll/g;->e:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x43780000    # 248.0f

    const-string v4, "AMMO"

    move-object/from16 p7, p0

    move/from16 p8, v0

    move-object/from16 p9, p1

    move/from16 p10, v1

    move-object/from16 p11, v4

    move-object/from16 p12, v2

    move/from16 p13, v3

    invoke-static/range {p7 .. p13}, Ln/a;->h(Ln/a;FLandroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;F)V

    new-instance v2, Lq/c;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Lq/c;-><init>(I)V

    iget-boolean v3, v8, Ll/g;->r:Z

    if-eqz v3, :cond_26

    const-string v3, "GUN"

    invoke-virtual {v2, v3}, Lq/c;->add(Ljava/lang/Object;)Z

    :cond_26
    iget-boolean v3, v8, Ll/g;->s:Z

    if-eqz v3, :cond_27

    const-string v3, "LASER"

    invoke-virtual {v2, v3}, Lq/c;->add(Ljava/lang/Object;)Z

    :cond_27
    iget-boolean v3, v8, Ll/g;->q:Z

    if-eqz v3, :cond_28

    const-string v3, "CATCH"

    invoke-virtual {v2, v3}, Lq/c;->add(Ljava/lang/Object;)Z

    :cond_28
    iget-boolean v3, v8, Ll/g;->t:Z

    if-eqz v3, :cond_29

    const-string v3, "BOMB"

    invoke-virtual {v2, v3}, Lq/c;->add(Ljava/lang/Object;)Z

    :cond_29
    iget-boolean v3, v8, Ll/g;->w:Z

    if-eqz v3, :cond_2a

    const-string v3, "WRAP"

    invoke-virtual {v2, v3}, Lq/c;->add(Ljava/lang/Object;)Z

    :cond_2a
    invoke-virtual/range {p2 .. p2}, Ll/g;->g()Z

    move-result v3

    if-eqz v3, :cond_2b

    const-string v3, "FLIP!"

    invoke-virtual {v2, v3}, Lq/c;->add(Ljava/lang/Object;)Z

    :cond_2b
    invoke-virtual {v2}, Lq/c;->f()V

    const/4 v3, 0x1

    iput-boolean v3, v2, Lq/c;->c:Z

    iget v4, v2, Lq/c;->b:I

    if-lez v4, :cond_2c

    goto :goto_13

    :cond_2c
    sget-object v2, Lq/c;->d:Lq/c;

    :goto_13
    invoke-virtual {v2}, Lq/c;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v3

    if-eqz v4, :cond_2d

    mul-float v3, v0, v23

    move-object/from16 v4, v40

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v3, 0x0

    const/16 v5, 0x3e

    const-string v9, " "

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 p7, v2

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v3

    move-object/from16 p11, v11

    move/from16 p12, v5

    invoke-static/range {p7 .. p12}, Lp/h;->q(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lp/a;I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x43a80000    # 336.0f

    mul-float/2addr v3, v0

    invoke-virtual {v7, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_14

    :cond_2d
    move-object/from16 v4, v40

    :goto_14
    iget v2, v8, Ll/g;->f:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x43cc0000    # 408.0f

    const-string v5, "LIVES"

    move-object/from16 p7, p0

    move/from16 p8, v0

    move-object/from16 p9, p1

    move/from16 p10, v1

    move-object/from16 p11, v5

    move-object/from16 p12, v2

    move/from16 p13, v3

    invoke-static/range {p7 .. p13}, Ln/a;->h(Ln/a;FLandroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;F)V

    iget v2, v8, Ll/g;->h:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x440e0000    # 568.0f

    const-string v5, "HISCORE"

    move-object/from16 p7, p0

    move/from16 p8, v0

    move-object/from16 p9, p1

    move/from16 p10, v1

    move-object/from16 p11, v5

    move-object/from16 p12, v2

    move/from16 p13, v3

    invoke-static/range {p7 .. p13}, Ln/a;->h(Ln/a;FLandroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;F)V

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float v12, v0, v2

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v2, v8, Ll/g;->H:Z

    if-eqz v2, :cond_2e

    iget v2, v8, Ll/g;->g:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "ENDLESS "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_15
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_16

    :cond_2e
    iget v2, v8, Ll/g;->g:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "LVL "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_15

    :goto_16
    const v3, 0x442c8000    # 690.0f

    mul-float/2addr v0, v3

    invoke-virtual {v7, v2, v1, v0, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move-object/from16 v1, p3

    iget-object v0, v1, Li/e;->a:Li/f;

    move-object/from16 v2, v30

    if-ne v0, v2, :cond_2f

    const/4 v0, 0x0

    const/16 v2, 0x96

    invoke-static {v2, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    iget v0, v8, Ll/g;->h:I

    move-object/from16 p7, p0

    move-object/from16 p8, p1

    move-object/from16 p9, p3

    move/from16 p10, p4

    move/from16 p11, p5

    move/from16 p12, v0

    move/from16 p13, p6

    invoke-virtual/range {p7 .. p13}, Ln/a;->j(Landroid/graphics/Canvas;Li/e;ZFII)V

    goto/16 :goto_18

    :cond_2f
    iget v0, v6, Ln/a;->c:F

    const/high16 v1, 0x43820000    # 260.0f

    mul-float/2addr v1, v0

    iget v2, v6, Ln/a;->b:I

    int-to-float v2, v2

    div-float v2, v2, v26

    iget-object v3, v8, Ll/g;->b:Ll/i;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    const/4 v5, 0x1

    if-eq v3, v5, :cond_34

    const/high16 v5, 0x41c80000    # 25.0f

    const/4 v9, 0x3

    if-eq v3, v9, :cond_33

    const/high16 v9, 0x42300000    # 44.0f

    const-string v10, "SPACE FOR MENU"

    const/4 v11, 0x4

    if-eq v3, v11, :cond_32

    const/4 v11, 0x5

    if-eq v3, v11, :cond_31

    const/4 v11, 0x6

    if-eq v3, v11, :cond_30

    goto/16 :goto_17

    :cond_30
    const/high16 v3, 0x42200000    # 40.0f

    mul-float v15, v0, v3

    move-object/from16 v12, v29

    invoke-virtual {v12, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v3, v0

    sub-float v3, v2, v3

    const-string v9, "YOU BEAT ALL THE LEVELS!"

    invoke-virtual {v7, v9, v1, v3, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    mul-float v3, v0, v21

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v5, v0

    add-float/2addr v5, v2

    invoke-virtual {v7, v10, v1, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_17

    :cond_31
    move-object/from16 v12, v29

    mul-float/2addr v9, v0

    invoke-virtual {v12, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    const-string v3, "PAUSED"

    invoke-virtual {v7, v3, v1, v2, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_17

    :cond_32
    move-object/from16 v12, v29

    mul-float/2addr v9, v0

    invoke-virtual {v12, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v3, v0

    sub-float v3, v2, v3

    const-string v9, "GAME OVER"

    invoke-virtual {v7, v9, v1, v3, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    mul-float v3, v0, v21

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v5, v0

    add-float/2addr v5, v2

    invoke-virtual {v7, v10, v1, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_17

    :cond_33
    move-object/from16 v12, v29

    const/high16 v3, 0x42200000    # 40.0f

    mul-float v15, v0, v3

    invoke-virtual {v12, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v3, v8, Ll/g;->g:I

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "LEVEL "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " CLEAR!"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v9, v0

    sub-float v9, v2, v9

    invoke-virtual {v7, v3, v1, v9, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    mul-float v3, v0, v21

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v5, v0

    add-float/2addr v5, v2

    const-string v2, "SPACE FOR NEXT LEVEL"

    invoke-virtual {v7, v2, v1, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_17

    :cond_34
    mul-float v3, v0, v21

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const-string v3, "SPACE TO LAUNCH"

    invoke-virtual {v7, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_17
    iget v2, v8, Ll/g;->y:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_35

    iget-object v2, v8, Ll/g;->x:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_35

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float v11, v0, v2

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v8, Ll/g;->x:Ljava/lang/String;

    const/high16 v3, 0x43480000    # 200.0f

    mul-float/2addr v0, v3

    invoke-virtual {v7, v2, v1, v0, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_35
    :goto_18
    return-void

    :goto_19
    iget-object v2, v6, Ln/a;->i:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_36

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v7, v2, v9, v9, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_36
    iget-object v2, v1, Li/e;->a:Li/f;

    if-eq v2, v3, :cond_37

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v6, v7, v3, v2, v3}, Ln/a;->g(Landroid/graphics/Canvas;ZZZ)V

    :cond_37
    iget-object v2, v1, Li/e;->a:Li/f;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_41

    const/4 v3, 0x4

    if-eq v2, v3, :cond_38

    iget v0, v8, Ll/g;->h:I

    move-object/from16 p7, p0

    move-object/from16 p8, p1

    move-object/from16 p9, p3

    move/from16 p10, p4

    move/from16 p11, p5

    move/from16 p12, v0

    move/from16 p13, p6

    invoke-virtual/range {p7 .. p13}, Ln/a;->j(Landroid/graphics/Canvas;Li/e;ZFII)V

    :goto_1a
    move-object v13, v6

    goto/16 :goto_31

    :cond_38
    iget v1, v6, Ln/a;->c:F

    iget v2, v6, Ln/a;->a:I

    int-to-float v2, v2

    div-float v2, v2, v26

    const/high16 v3, 0x42400000    # 48.0f

    mul-float v5, v1, v3

    invoke-virtual {v12, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v3, 0x42f00000    # 120.0f

    mul-float/2addr v3, v1

    const-string v5, "LEADERBOARDS"

    invoke-virtual {v7, v5, v2, v3, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p10 .. p10}, Ljava/lang/String;->length()I

    move-result v3

    const/high16 v5, 0x43b40000    # 360.0f

    if-lez v3, :cond_3a

    mul-float v3, v1, v21

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v5, v1

    invoke-virtual {v7, v0, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_39
    move/from16 p8, v2

    move-object/from16 v40, v4

    goto/16 :goto_20

    :cond_3a
    if-eqz p9, :cond_39

    invoke-interface/range {p9 .. p9}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3b

    mul-float v0, v1, v21

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float/2addr v5, v1

    const-string v0, "NO SCORES YET - SET ONE!"

    invoke-virtual {v7, v0, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_3b
    const/high16 v0, 0x42380000    # 46.0f

    mul-float/2addr v0, v1

    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v1

    const v5, 0x441d8000    # 630.0f

    mul-float/2addr v5, v1

    mul-float v8, p11, v1

    new-instance v9, Landroid/graphics/Paint;

    iget-object v10, v6, Ln/a;->J:Landroid/graphics/Paint;

    invoke-direct {v9, v10}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    sget-object v11, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12, v10}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11, v10}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    sget-object v10, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    const/4 v13, 0x0

    const/16 v14, 0x1c

    invoke-static {v14, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const v13, 0x3f1eb852    # 0.62f

    mul-float/2addr v13, v0

    sub-float v14, v3, v13

    iget v15, v6, Ln/a;->a:I

    int-to-float v15, v15

    move/from16 p8, v2

    const/4 v2, 0x0

    invoke-virtual {v7, v2, v14, v15, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    invoke-interface/range {p9 .. p9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v14, 0x0

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_40

    move-object/from16 v40, v4

    const/4 v15, 0x1

    add-int/lit8 v4, v14, 0x1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lm/b;

    move-object/from16 p9, v2

    int-to-float v2, v14

    mul-float/2addr v2, v0

    add-float/2addr v2, v3

    sub-float/2addr v2, v8

    sub-float v17, v3, v0

    cmpg-float v17, v2, v17

    if-ltz v17, :cond_3c

    add-float v17, v5, v0

    cmpl-float v17, v2, v17

    if-lez v17, :cond_3d

    :cond_3c
    move/from16 p12, v0

    move/from16 p10, v3

    goto/16 :goto_1f

    :cond_3d
    const/16 v17, 0x2

    rem-int/lit8 v14, v14, 0x2

    if-nez v14, :cond_3e

    const/high16 v14, 0x428c0000    # 70.0f

    mul-float/2addr v14, v1

    sub-float v17, v2, v13

    move/from16 p10, v3

    iget v3, v6, Ln/a;->a:I

    int-to-float v3, v3

    sub-float/2addr v3, v14

    const v18, 0x3e99999a    # 0.3f

    mul-float v18, v18, v0

    add-float v18, v18, v2

    move-object/from16 p2, p1

    move/from16 p3, v14

    move/from16 p4, v17

    move/from16 p5, v3

    move/from16 p6, v18

    move-object/from16 p7, v10

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_1c

    :cond_3e
    move/from16 p10, v3

    :goto_1c
    iget-object v3, v6, Ln/a;->f:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3f

    iget-object v3, v15, Lm/b;->a:Ljava/lang/String;

    iget-object v14, v6, Ln/a;->f:Ljava/lang/String;

    invoke-static {v3, v14}, Ly/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    move/from16 p12, v0

    const/16 v0, 0xff

    const/4 v3, 0x0

    const/16 v14, 0xd6

    invoke-static {v0, v14, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    move/from16 v0, v17

    :goto_1d
    const/high16 v3, 0x41d00000    # 26.0f

    goto :goto_1e

    :cond_3f
    move/from16 p12, v0

    move/from16 v0, v25

    goto :goto_1d

    :goto_1e
    mul-float v14, v1, v3

    invoke-virtual {v9, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v12, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "."

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v14, 0x42a80000    # 84.0f

    mul-float/2addr v14, v1

    invoke-virtual {v7, v0, v14, v2, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v0, 0x43140000    # 148.0f

    mul-float/2addr v0, v1

    mul-float v17, v1, v22

    sub-float v17, v2, v17

    const/high16 v16, 0x41200000    # 10.0f

    mul-float v18, v1, v16

    iget v3, v15, Lm/b;->d:I

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v0

    move/from16 p5, v17

    move/from16 p6, v18

    move/from16 p7, v3

    invoke-virtual/range {p2 .. p7}, Ln/a;->f(Landroid/graphics/Canvas;FFFI)V

    const/high16 v0, 0x432c0000    # 172.0f

    mul-float/2addr v0, v1

    iget-object v3, v15, Lm/b;->b:Ljava/lang/String;

    invoke-virtual {v7, v3, v0, v2, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v0, v15, Lm/b;->c:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget v3, v6, Ln/a;->a:I

    int-to-float v3, v3

    sub-float/2addr v3, v14

    invoke-virtual {v7, v0, v3, v2, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_1f
    move-object/from16 v2, p9

    move/from16 v3, p10

    move/from16 v0, p12

    move v14, v4

    move-object/from16 v4, v40

    goto/16 :goto_1b

    :cond_40
    move-object/from16 v40, v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_20
    const/high16 v0, 0x41900000    # 18.0f

    mul-float/2addr v0, v1

    move-object/from16 v2, v40

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    const v0, 0x44278000    # 670.0f

    mul-float/2addr v1, v0

    const-string v0, "SPACE - REFRESH   BACK - RETURN"

    move/from16 v3, p8

    invoke-virtual {v7, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_1a

    :cond_41
    move-object v2, v4

    iget v0, v6, Ln/a;->c:F

    iget v3, v6, Ln/a;->a:I

    int-to-float v3, v3

    div-float v3, v3, v26

    const/high16 v4, 0x42400000    # 48.0f

    mul-float/2addr v4, v0

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v4, 0x42f00000    # 120.0f

    mul-float/2addr v4, v0

    const-string v8, "CUSTOMIZE"

    invoke-virtual {v7, v8, v3, v4, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    new-instance v4, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v4, v8}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v9, 0x0

    const/16 v10, 0x14

    const/16 v12, 0x5a

    invoke-static {v12, v9, v9, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v8}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v8, v0, v21

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v10, 0x432a0000    # 170.0f

    mul-float/2addr v10, v0

    const-string v12, "BALL STYLE"

    invoke-virtual {v7, v12, v3, v10, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v10, 0x42b80000    # 92.0f

    mul-float/2addr v10, v0

    sget-object v12, Li/e;->h:Ljava/util/List;

    const/high16 v12, 0x43300000    # 176.0f

    mul-float/2addr v12, v0

    const/high16 v13, 0x41200000    # 10.0f

    mul-float/2addr v13, v0

    const/4 v14, 0x0

    :goto_21
    const/16 v15, 0x8

    if-ge v14, v15, :cond_48

    const/16 v16, 0x4

    rem-int/lit8 v15, v14, 0x4

    move-object/from16 v41, v5

    div-int/lit8 v5, v14, 0x4

    int-to-float v15, v15

    mul-float/2addr v15, v10

    add-float/2addr v15, v12

    const/high16 v17, 0x433e0000    # 190.0f

    mul-float v17, v17, v0

    int-to-float v5, v5

    add-float v18, v10, v13

    mul-float v18, v18, v5

    add-float v18, v18, v17

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v0

    move/from16 p10, v12

    add-float v12, v15, v5

    move/from16 p11, v13

    add-float v13, v18, v5

    add-float v17, v15, v10

    move/from16 p12, v3

    sub-float v3, v17, v5

    add-float v17, v18, v10

    sub-float v5, v17, v5

    invoke-virtual {v11, v12, v13, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v3, v0

    invoke-virtual {v7, v11, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v5, v1, Li/e;->d:I

    if-nez v5, :cond_42

    iget v5, v6, Ln/a;->e:I

    if-ne v14, v5, :cond_42

    const/4 v5, 0x1

    goto :goto_22

    :cond_42
    const/4 v5, 0x0

    :goto_22
    iget v12, v6, Ln/a;->e:I

    if-ne v14, v12, :cond_43

    const/4 v12, 0x1

    goto :goto_23

    :cond_43
    const/4 v12, 0x0

    :goto_23
    if-eqz v5, :cond_44

    const/16 v1, 0xd6

    const/16 v6, 0xff

    const/4 v13, 0x0

    invoke-static {v6, v1, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    :goto_24
    move/from16 v1, v17

    goto :goto_25

    :cond_44
    const/16 v6, 0xff

    if-eqz v12, :cond_45

    move/from16 v1, v25

    goto :goto_25

    :cond_45
    const/16 v1, 0x5a

    invoke-static {v1, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v17

    goto :goto_24

    :goto_25
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    if-nez v5, :cond_47

    if-eqz v12, :cond_46

    goto :goto_26

    :cond_46
    move/from16 v1, v26

    goto :goto_27

    :cond_47
    :goto_26
    move/from16 v1, v24

    :goto_27
    mul-float/2addr v1, v0

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v7, v11, v3, v3, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x2

    int-to-float v3, v1

    div-float v3, v10, v3

    add-float v5, v15, v3

    add-float v3, v18, v3

    const/high16 v6, 0x41c00000    # 24.0f

    mul-float/2addr v6, v0

    move-object/from16 p4, p0

    move-object/from16 p5, p1

    move/from16 p6, v5

    move/from16 p7, v3

    move/from16 p8, v6

    move/from16 p9, v14

    invoke-virtual/range {p4 .. p9}, Ln/a;->f(Landroid/graphics/Canvas;FFFI)V

    const/4 v3, 0x1

    add-int/2addr v14, v3

    move-object/from16 v6, p0

    move-object/from16 v1, p3

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v3, p12

    move-object/from16 v5, v41

    goto/16 :goto_21

    :cond_48
    move/from16 p12, v3

    move-object/from16 v41, v5

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v1, 0x43cd0000    # 410.0f

    mul-float/2addr v1, v0

    const-string v3, "BACKGROUND"

    move/from16 v5, p12

    invoke-virtual {v7, v3, v5, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x43020000    # 130.0f

    mul-float/2addr v1, v0

    mul-float v23, v23, v0

    sget-object v2, Li/e;->h:Ljava/util/List;

    const/high16 v2, 0x43150000    # 149.0f

    mul-float/2addr v2, v0

    const/high16 v3, 0x43d70000    # 430.0f

    mul-float/2addr v3, v0

    const/4 v5, 0x0

    :goto_28
    const/4 v6, 0x6

    if-ge v5, v6, :cond_50

    const/4 v8, 0x3

    rem-int/lit8 v12, v5, 0x3

    div-int/lit8 v13, v5, 0x3

    int-to-float v12, v12

    add-float v14, v1, v23

    mul-float/2addr v14, v12

    add-float/2addr v14, v2

    int-to-float v12, v13

    add-float v13, v10, v23

    mul-float/2addr v13, v12

    add-float/2addr v13, v3

    add-float v12, v14, v1

    add-float v15, v13, v10

    invoke-virtual {v11, v14, v13, v12, v15}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v12, 0x41000000    # 8.0f

    mul-float v15, v0, v12

    invoke-virtual {v7, v11, v15, v15, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move-object/from16 v13, p0

    iget-object v14, v13, Ln/a;->k:[Landroid/graphics/Bitmap;

    aget-object v14, v14, v5

    if-eqz v14, :cond_49

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v11, v15, v15, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v7, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    move-object/from16 v6, v41

    const/4 v8, 0x0

    invoke-virtual {v7, v14, v8, v11, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_29
    move-object/from16 v14, p3

    goto :goto_2a

    :cond_49
    move-object/from16 v6, v41

    goto :goto_29

    :goto_2a
    iget v8, v14, Li/e;->d:I

    const/4 v12, 0x1

    if-ne v8, v12, :cond_4a

    iget v8, v13, Ln/a;->l:I

    if-ne v5, v8, :cond_4a

    const/4 v8, 0x1

    goto :goto_2b

    :cond_4a
    const/4 v8, 0x0

    :goto_2b
    iget v12, v13, Ln/a;->l:I

    if-ne v5, v12, :cond_4b

    const/4 v12, 0x1

    goto :goto_2c

    :cond_4b
    const/4 v12, 0x0

    :goto_2c
    if-eqz v8, :cond_4c

    move/from16 p4, v1

    move/from16 p5, v2

    move/from16 p6, v3

    const/4 v1, 0x0

    const/16 v2, 0xd6

    const/16 v3, 0xff

    invoke-static {v3, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v16

    :goto_2d
    move/from16 v1, v16

    goto :goto_2e

    :cond_4c
    move/from16 p4, v1

    move/from16 p5, v2

    move/from16 p6, v3

    const/4 v1, 0x0

    const/16 v2, 0xd6

    const/16 v3, 0xff

    if-eqz v12, :cond_4d

    move/from16 v1, v25

    goto :goto_2e

    :cond_4d
    const/16 v1, 0x5a

    invoke-static {v1, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v16

    goto :goto_2d

    :goto_2e
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    if-nez v8, :cond_4f

    if-eqz v12, :cond_4e

    goto :goto_2f

    :cond_4e
    move/from16 v1, v26

    goto :goto_30

    :cond_4f
    :goto_2f
    move/from16 v1, v24

    :goto_30
    mul-float/2addr v1, v0

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v7, v11, v15, v15, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x1

    add-int/2addr v5, v1

    move/from16 v1, p4

    move/from16 v2, p5

    move/from16 v3, p6

    move-object/from16 v41, v6

    goto/16 :goto_28

    :cond_50
    move-object/from16 v13, p0

    :goto_31
    return-void
.end method

.method public final f(Landroid/graphics/Canvas;FFFI)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p5, v0, v1}, LB/d;->i(III)I

    move-result v2

    iget-object v3, p0, Ln/a;->w:[Landroid/graphics/Bitmap;

    aget-object v2, v3, v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object p5, p0, Ln/a;->N:Landroid/graphics/RectF;

    sub-float v0, p2, p4

    sub-float v1, p3, p4

    add-float/2addr p2, p4

    add-float/2addr p3, p4

    invoke-virtual {p5, v0, v1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p2, p0, Ln/a;->y:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, p5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Ln/a;->E:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, p0, Ln/a;->x:[I

    invoke-static {p5, v0, v1}, LB/d;->i(III)I

    move-result p5

    aget p5, v3, p5

    invoke-virtual {v2, p5}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, p2, p3, p4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method public final g(Landroid/graphics/Canvas;ZZZ)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget v8, v0, Ln/a;->c:F

    if-eqz p4, :cond_0

    iget v1, v0, Ln/a;->a:I

    int-to-float v1, v1

    :goto_0
    move v9, v1

    goto :goto_1

    :cond_0
    const/high16 v1, 0x44020000    # 520.0f

    mul-float/2addr v1, v8

    goto :goto_0

    :goto_1
    iget v1, v0, Ln/a;->b:I

    int-to-float v10, v1

    iget-object v11, v0, Ln/a;->B:Landroid/graphics/Paint;

    iget-object v1, v0, Ln/a;->j:Landroid/graphics/BitmapShader;

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v1, 0x41800000    # 16.0f

    if-eqz p3, :cond_1

    const/high16 v2, 0x41d00000    # 26.0f

    goto :goto_2

    :cond_1
    move v2, v1

    :goto_2
    mul-float v12, v2, v8

    if-eqz p3, :cond_2

    const/high16 v2, 0x41b00000    # 22.0f

    goto :goto_3

    :cond_2
    move v2, v1

    :goto_3
    mul-float v13, v2, v8

    const/4 v2, 0x0

    if-eqz p3, :cond_3

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v8

    goto :goto_4

    :cond_3
    move v3, v2

    :goto_4
    if-eqz p3, :cond_4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v8

    move v14, v4

    goto :goto_5

    :cond_4
    move v14, v2

    :goto_5
    mul-float v15, v8, v1

    if-eqz p2, :cond_5

    sub-float v1, v10, v15

    move v6, v1

    goto :goto_6

    :cond_5
    move v6, v10

    :goto_6
    cmpl-float v1, v3, v2

    if-lez v1, :cond_6

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v2, v2, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v7, v1}, Ln/a;->i(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    :cond_6
    cmpl-float v1, v14, v2

    if-lez v1, :cond_7

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v2, v3, v14, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v7, v1}, Ln/a;->i(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    :cond_7
    move-object/from16 v1, p1

    move v2, v14

    move v4, v9

    move v5, v12

    move/from16 v16, v6

    move-object v6, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v3, v12

    move v4, v13

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    sub-float v14, v9, v15

    move v2, v14

    move v4, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    if-eqz p2, :cond_8

    sub-float v3, v10, v15

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v4, v9

    move v5, v10

    move-object v6, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_8
    iget-object v6, v0, Ln/a;->H:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v8, v1

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v1, 0x18

    const/16 v2, 0x14

    const/16 v3, 0xa0

    invoke-static {v3, v2, v2, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    move-object/from16 v1, p1

    move v2, v13

    move v3, v12

    move v4, v14

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final i(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .locals 11

    iget v0, p0, Ln/a;->c:F

    iget-object v1, p0, Ln/a;->P:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget v3, p2, Landroid/graphics/RectF;->left:F

    iget v4, p2, Landroid/graphics/RectF;->top:F

    iget v5, p2, Landroid/graphics/RectF;->right:F

    iget v6, p2, Landroid/graphics/RectF;->bottom:F

    const/16 v2, 0xa0

    const/16 v7, 0x96

    const/16 v8, 0x9a

    invoke-static {v7, v8, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v2, 0x82

    const/16 v8, 0x78

    const/16 v9, 0x7c

    invoke-static {v8, v9, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Ln/a;->Q:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v1, p0, Ln/a;->H:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v0, 0x5a

    const/16 v2, 0xff

    invoke-static {v0, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public final j(Landroid/graphics/Canvas;Li/e;ZFII)V
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    iget v1, v0, Ln/a;->c:F

    iget v2, v0, Ln/a;->a:I

    int-to-float v2, v2

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v2, v14

    iget-object v3, v11, Li/e;->a:Li/f;

    sget-object v4, Li/f;->a:Li/f;

    iget-object v5, v0, Ln/a;->y:Landroid/graphics/Paint;

    iget-object v6, v0, Ln/a;->L:Landroid/graphics/Paint;

    iget-object v15, v0, Ln/a;->N:Landroid/graphics/RectF;

    const/4 v7, 0x2

    const/4 v14, 0x0

    if-ne v3, v4, :cond_1

    const v3, 0x44048000    # 530.0f

    mul-float/2addr v3, v1

    const v16, 0x43110000    # 145.0f  (KEY2: title lower, 2x gap above centred menu)

    mul-float v12, v1, v16

    int-to-float v8, v7

    div-float v8, v3, v8

    sub-float v8, v2, v8

    iget-object v7, v0, Ln/a;->r:Landroid/graphics/Bitmap;

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v3

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v13, v9

    add-float v9, v8, v3

    add-float/2addr v13, v12

    invoke-virtual {v15, v8, v12, v9, v13}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {v10, v7, v14, v15, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v6}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v9, 0x41e00000    # 28.0f

    mul-float v12, v1, v9

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    const v12, 0x3d8f5c29    # 0.07f

    mul-float/2addr v3, v12

    add-float/2addr v3, v8

    const/high16 v8, 0x40c00000    # 6.0f

    mul-float/2addr v8, v1

    add-float/2addr v8, v13

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "HISCORE: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v13, p5

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12, v3, v8, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_0
    const/high16 v9, 0x41e00000    # 28.0f

    goto :goto_1

    :cond_1
    const/high16 v9, 0x41e00000    # 28.0f

    iget-object v3, v0, Ln/a;->K:Landroid/graphics/Paint;

    const/high16 v7, 0x42580000    # 54.0f

    mul-float/2addr v7, v1

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v7, v11, Li/e;->a:Li/f;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    const/4 v8, 0x1

    if-eq v7, v8, :cond_4

    const/4 v8, 0x2

    if-eq v7, v8, :cond_3

    const/4 v8, 0x5

    if-eq v7, v8, :cond_2

    const-string v7, "BRICK BREAKER"

    goto :goto_0

    :cond_2
    const-string v7, "PAUSED"

    goto :goto_0

    :cond_3
    const-string v7, "LEVEL SELECT"

    goto :goto_0

    :cond_4
    const-string v7, "OPTIONS"

    :goto_0
    const/high16 v8, 0x43340000    # 180.0f

    mul-float/2addr v8, v1

    invoke-virtual {v10, v7, v2, v8, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_1
    iget-object v3, v11, Li/e;->a:Li/f;

    sget-object v7, Li/f;->c:Li/f;

    iget-object v8, v0, Ln/a;->J:Landroid/graphics/Paint;

    move-object/from16 v20, v6

    const/high16 v6, 0x40400000    # 3.0f

    const/high16 v21, 0x41600000    # 14.0f

    if-ne v3, v7, :cond_f

    iget v9, v0, Ln/a;->c:F

    sget-object v1, Li/e;->h:Ljava/util/List;

    sget-object v1, Ll/l;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, LB/d;->k(I)F

    move-result v1

    mul-float v16, v1, v9

    sget-object v1, Ll/l;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x7

    int-to-float v3, v2

    invoke-static {v1}, LB/d;->k(I)F

    move-result v1

    mul-float/2addr v1, v3

    const/high16 v2, 0x44340000    # 720.0f

    sub-float/2addr v2, v1

    const/4 v1, 0x2

    int-to-float v1, v1

    div-float/2addr v2, v1

    mul-float v18, v2, v9

    const/high16 v1, 0x41400000    # 12.0f

    div-float v1, v16, v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v19

    new-instance v7, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v7, v1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v3, 0x28

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v2, Ll/l;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gt v1, v3, :cond_e

    move v2, v1

    :goto_2
    add-int/lit8 v20, v2, -0x1

    const/16 v17, 0x7

    rem-int/lit8 v1, v20, 0x7

    div-int/lit8 v12, v20, 0x7

    int-to-float v1, v1

    mul-float v1, v1, v16

    add-float v1, v1, v18

    const/high16 v20, 0x437a0000    # 250.0f

    mul-float v20, v20, v9

    int-to-float v12, v12

    mul-float v12, v12, v16

    add-float v12, v12, v20

    move-object/from16 p3, v8

    move/from16 v8, p6

    if-gt v2, v8, :cond_5

    const/16 v20, 0x1

    goto :goto_3

    :cond_5
    const/16 v20, 0x0

    :goto_3
    iget v13, v11, Li/e;->c:I

    if-ne v2, v13, :cond_6

    const/4 v13, 0x1

    goto :goto_4

    :cond_6
    const/4 v13, 0x0

    :goto_4
    add-float v14, v1, v19

    move/from16 p4, v3

    add-float v3, v12, v19

    add-float v1, v1, v16

    sub-float v1, v1, v19

    add-float v12, v12, v16

    sub-float v12, v12, v19

    invoke-virtual {v15, v14, v3, v1, v12}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v13, :cond_7

    const/4 v1, 0x0

    const/16 v3, 0xd6

    const/16 v12, 0xff

    invoke-static {v12, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    goto :goto_5

    :cond_7
    if-eqz v20, :cond_8

    const/16 v1, 0xb2

    const/16 v3, 0x22

    invoke-static {v1, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    goto :goto_5

    :cond_8
    const/16 v1, 0x8f

    const/16 v3, 0x94

    const/16 v12, 0x8c

    invoke-static {v12, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    :goto_5
    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v3, v9, v1

    invoke-virtual {v10, v15, v3, v3, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v13, :cond_9

    const/4 v12, -0x1

    goto :goto_6

    :cond_9
    const/4 v12, 0x0

    const/16 v14, 0x78

    invoke-static {v14, v12, v12, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v24

    move/from16 v12, v24

    :goto_6
    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v13, :cond_a

    const/high16 v12, 0x40400000    # 3.0f

    goto :goto_7

    :cond_a
    const/high16 v12, 0x40000000    # 2.0f

    :goto_7
    mul-float/2addr v12, v9

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v10, v15, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v12, -0x1000000

    if-eqz v20, :cond_c

    if-eqz v13, :cond_b

    goto :goto_8

    :cond_b
    const/4 v12, -0x1

    :goto_8
    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3eb33333    # 0.35f

    mul-float v1, v1, v16

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    const v13, 0x3df5c28f    # 0.12f

    mul-float v13, v13, v16

    add-float/2addr v13, v12

    invoke-virtual {v10, v1, v3, v13, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move-object/from16 v29, p3

    move v3, v2

    move-object v1, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object/from16 v28, v7

    move/from16 v30, v9

    const/high16 v22, 0x40400000    # 3.0f

    move/from16 v2, p4

    goto/16 :goto_9

    :cond_c
    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v20

    const/high16 v3, 0x42980000    # 76.0f

    div-float v24, v16, v3

    const/high16 v3, 0x40600000    # 3.5f

    mul-float v3, v3, v24

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    mul-float v1, v1, v24

    sub-float v3, v14, v1

    const/high16 v25, 0x41800000    # 16.0f

    mul-float v25, v25, v24

    sub-float v25, v20, v25

    add-float v26, v14, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v27, v24, v1

    add-float v28, v20, v27

    const/high16 v29, 0x43340000    # 180.0f

    const/high16 v30, 0x43340000    # 180.0f

    const/16 v31, 0x0

    move-object/from16 v1, p1

    move/from16 v32, v2

    move v2, v3

    move/from16 v33, p4

    move/from16 v3, v25

    move-object/from16 v34, v4

    move/from16 v4, v26

    move-object/from16 v25, v5

    move/from16 v5, v28

    move-object/from16 v26, v6

    const/high16 v22, 0x40400000    # 3.0f

    move/from16 v6, v29

    move-object/from16 v28, v7

    move/from16 v7, v30

    move-object/from16 v29, p3

    move/from16 v8, v31

    move/from16 v30, v9

    move-object/from16 v9, v26

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    const/high16 v1, 0x41300000    # 11.0f

    mul-float v9, v24, v1

    sub-float v2, v14, v9

    sub-float v3, v20, v27

    add-float v4, v14, v9

    mul-float v1, v24, v21

    add-float v5, v1, v20

    mul-float v7, v24, v22

    move-object/from16 v1, p1

    move v6, v7

    move-object/from16 v8, v29

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move-object/from16 v1, v34

    if-eqz v13, :cond_d

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v2, v15, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v24, v24, v3

    sub-float v2, v2, v24

    const-string v3, "LOCKED"

    invoke-virtual {v10, v3, v14, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_d
    move/from16 v3, v32

    move/from16 v2, v33

    :goto_9
    if-eq v3, v2, :cond_e

    const/4 v6, 0x1

    add-int/2addr v3, v6

    move-object v4, v1

    move v1, v6

    move-object/from16 v5, v25

    move-object/from16 v6, v26

    move-object/from16 v7, v28

    move-object/from16 v8, v29

    move/from16 v9, v30

    move/from16 v36, v3

    move v3, v2

    move/from16 v2, v36

    goto/16 :goto_2

    :cond_e
    return-void

    :cond_f
    move/from16 v22, v6

    const/4 v6, 0x1

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v6}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v7, 0x2d

    const/4 v12, 0x0

    invoke-static {v7, v12, v12, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v6}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v14, v1, v6

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v6, 0x46

    const/16 v12, 0xff

    invoke-static {v6, v12, v12, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v12, v11, Li/e;->a:Li/f;

    const/high16 v17, 0x42080000    # 34.0f

    const-string v9, " <"

    const-string v13, "> "

    const/high16 v25, 0x41200000    # 10.0f

    const/high16 v26, 0x42200000    # 40.0f

    const/high16 v27, 0x43a50000    # 330.0f

    const/high16 v28, 0x42900000    # 72.0f

    iget-object v14, v11, Li/e;->g:Ljava/util/List;

    if-ne v12, v4, :cond_27

    # KEY2: MENU only -> centre the 5-button block (base 330 -> 450)
    const/high16 v27, 0x43e10000    # 450.0f

    iget v4, v0, Ln/a;->c:F

    invoke-interface {v14}, Ljava/util/Collection;->size()I

    move-result v12

    const/4 v6, 0x0

    :goto_a
    if-ge v6, v12, :cond_18

    move/from16 p3, v12

    const/4 v12, 0x1

    if-gt v6, v12, :cond_10

    const/4 v12, 0x0

    goto :goto_b

    :cond_10
    add-int/lit8 v16, v6, -0x1

    move/from16 v12, v16

    :goto_b
    int-to-float v12, v12

    mul-float v12, v12, v28

    add-float v12, v12, v27

    mul-float/2addr v12, v4

    invoke-static {v6}, Li/e;->d(I)[F

    move-result-object v16

    const/16 v23, 0x0

    aget v31, v16, v23

    move/from16 v32, v2

    mul-float v2, v31, v4

    move/from16 v31, v1

    const/4 v1, 0x1

    aget v16, v16, v1

    mul-float v1, v16, v4

    move-object/from16 v33, v5

    iget v5, v11, Li/e;->b:I

    const/4 v0, 0x1

    if-ne v6, v5, :cond_11

    const/4 v5, 0x1

    goto :goto_c

    :cond_11
    const/4 v5, 0x0

    :goto_c
    if-ne v6, v0, :cond_12

    const/4 v0, 0x1

    goto :goto_d

    :cond_12
    const/4 v0, 0x0

    :goto_d
    mul-float v16, v4, v26

    sub-float v11, v12, v16

    mul-float v16, v4, v21

    add-float v12, v16, v12

    invoke-virtual {v15, v2, v11, v1, v12}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float v11, v4, v25

    invoke-virtual {v10, v15, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v10, v15, v11, v11, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-float v11, v2, v1

    move-object/from16 v34, v7

    const/4 v12, 0x2

    int-to-float v7, v12

    div-float/2addr v11, v7

    move-object/from16 v35, v3

    if-eqz v5, :cond_13

    const/16 v3, 0xff

    const/4 v7, 0x0

    const/16 v12, 0xd6

    invoke-static {v3, v12, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v16

    move/from16 v3, v16

    goto :goto_e

    :cond_13
    const/4 v3, -0x1

    :goto_e
    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v0, :cond_14

    const-string v3, "LEVELS"

    goto :goto_f

    :cond_14
    invoke-interface {v14, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :goto_f
    if-eqz v5, :cond_15

    if-nez v0, :cond_15

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_15
    if-eqz v5, :cond_16

    move/from16 v0, v17

    goto :goto_10

    :cond_16
    const/high16 v0, 0x41e00000    # 28.0f

    :goto_10
    mul-float/2addr v0, v4

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    sub-float/2addr v1, v2

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v5, v2, v1

    if-lez v5, :cond_17

    div-float/2addr v1, v2

    mul-float/2addr v1, v0

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_17
    invoke-virtual {v8}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    sub-float/2addr v1, v2

    invoke-virtual {v10, v3, v11, v1, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v0, 0x1

    add-int/2addr v6, v0

    move-object/from16 v0, p0

    move-object/from16 v11, p2

    move/from16 v12, p3

    move/from16 v1, v31

    move/from16 v2, v32

    move-object/from16 v5, v33

    move-object/from16 v7, v34

    move-object/from16 v3, v35

    goto/16 :goto_a

    :cond_18
    move/from16 v31, v1

    move/from16 v32, v2

    move-object/from16 v33, v5

    const/4 v0, -0x1

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    move-object/from16 v0, p2

    iget v1, v0, Li/e;->b:I

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_19

    const/4 v1, 0x1

    :goto_11
    move-object/from16 v2, p0

    goto :goto_12

    :cond_19
    const/4 v1, 0x0

    goto :goto_11

    :goto_12
    iget v3, v2, Ln/a;->c:F

    # KEY2: OPTIONS gear -> bottom-right corner (screen px, not virtual)
    const/high16 v9, 0x42b40000    # 90.0f  corner margin

    iget v4, v2, Ln/a;->a:I

    int-to-float v4, v4

    sub-float v5, v4, v9           # v5 = gear cx = width - 90

    iget v4, v2, Ln/a;->b:I

    int-to-float v4, v4

    sub-float v14, v4, v9          # v14 = gear cy = height - 90

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float v7, v3, v6

    iget-object v8, v2, Ln/a;->s:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_1c

    if-eqz v1, :cond_1a

    new-instance v3, Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-direct {v3, v9}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v9, 0x5a

    const/4 v11, 0x0

    const/16 v12, 0xd6

    const/16 v13, 0xff

    invoke-static {v9, v13, v12, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setColor(I)V

    const v9, 0x3f933333    # 1.15f

    mul-float/2addr v9, v7

    invoke-virtual {v10, v5, v14, v9, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1a
    sub-float v3, v5, v7

    sub-float v13, v14, v7

    add-float/2addr v5, v7

    add-float v9, v14, v7

    invoke-virtual {v15, v3, v13, v5, v9}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v1, :cond_1b

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/4 v3, 0x0

    const/16 v5, 0xd6

    const/16 v7, 0xff

    invoke-static {v7, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v5, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    move-object/from16 v9, v33

    goto :goto_13

    :cond_1b
    move-object/from16 v9, v33

    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 v1, 0x0

    invoke-virtual {v10, v8, v1, v15, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto/16 :goto_17

    :cond_1c
    move-object/from16 v9, v33

    new-instance v8, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v8, v11}, Landroid/graphics/Paint;-><init>(I)V

    if-eqz v1, :cond_1d

    const/4 v11, 0x0

    const/16 v12, 0xd6

    const/16 v13, 0xff

    invoke-static {v13, v12, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    goto :goto_14

    :cond_1d
    const/16 v11, 0x4a

    const/16 v12, 0x50

    const/16 v13, 0x46

    invoke-static {v13, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    :goto_14
    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/4 v11, 0x0

    :goto_15
    const/16 v12, 0x8

    if-ge v11, v12, :cond_1e

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v12, v11

    const/high16 v13, 0x42340000    # 45.0f

    mul-float/2addr v12, v13

    invoke-virtual {v10, v12, v5, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    const v12, 0x3e3851ec    # 0.18f

    mul-float/2addr v12, v7

    sub-float v13, v5, v12

    sub-float v14, v5, v7

    const v16, 0x3e6147ae    # 0.22f

    mul-float v16, v16, v7

    sub-float v14, v14, v16

    add-float/2addr v12, v5

    const v16, 0x3f0ccccd    # 0.55f

    mul-float v16, v16, v7

    sub-float v4, v5, v16

    invoke-virtual {v15, v13, v14, v12, v4}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float v4, v3, v22

    invoke-virtual {v10, v15, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v4, 0x1

    add-int/2addr v11, v4

    const/high16 v4, 0x44260000    # 664.0f

    goto :goto_15

    :cond_1e
    const/4 v4, 0x1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const v11, 0x3f47ae14    # 0.78f

    mul-float/2addr v11, v7

    invoke-virtual {v10, v5, v5, v11, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v4, 0x90

    const/16 v12, 0x96

    const/16 v13, 0x8c

    invoke-static {v13, v4, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v7, v4

    invoke-virtual {v10, v5, v5, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, v2, Ln/a;->H:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v3, v7

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz v1, :cond_1f

    const/4 v14, -0x1

    goto :goto_16

    :cond_1f
    const/4 v1, 0x0

    const/16 v3, 0x78

    invoke-static {v3, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    :goto_16
    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v10, v5, v5, v11, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_17
    iget v1, v2, Ln/a;->c:F

    iget-object v3, v2, Ln/a;->t:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_20

    mul-float/2addr v6, v1

    # KEY2: skull -> bottom-left corner (screen px)
    const/high16 v4, 0x42b40000    # 90.0f = skull cx

    sub-float v5, v4, v6

    iget v7, v2, Ln/a;->b:I

    int-to-float v7, v7

    const/high16 v8, 0x42b40000    # 90.0f

    sub-float v7, v7, v8           # v7 = skull cy = height - 90

    sub-float v8, v7, v6

    add-float/2addr v4, v6

    add-float/2addr v7, v6

    invoke-virtual {v15, v5, v8, v4, v7}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v4, 0x0

    invoke-virtual {v10, v3, v4, v15, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_20
    iget-wide v3, v2, Ln/a;->v:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_21

    goto/16 :goto_1a

    :cond_21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v7, v2, Ln/a;->v:J

    sub-long/2addr v3, v7

    long-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    const/4 v4, 0x0

    cmpg-float v7, v3, v4

    const/high16 v8, 0x3f800000    # 1.0f

    if-gez v7, :cond_22

    :goto_18
    move v3, v4

    goto :goto_19

    :cond_22
    const v7, 0x3f19999a    # 0.6f

    cmpg-float v9, v3, v7

    if-gez v9, :cond_23

    div-float/2addr v3, v7

    goto :goto_19

    :cond_23
    const v9, 0x400ccccd    # 2.2f

    cmpg-float v9, v3, v9

    if-gez v9, :cond_24

    move v3, v8

    goto :goto_19

    :cond_24
    const v9, 0x40333334    # 2.8000002f

    cmpg-float v9, v3, v9

    if-gez v9, :cond_25

    sub-float/2addr v3, v7

    const v5, 0x3fcccccd    # 1.6f

    sub-float/2addr v3, v5

    div-float/2addr v3, v7

    sub-float v3, v8, v3

    goto :goto_19

    :cond_25
    iput-wide v5, v2, Ln/a;->v:J

    goto :goto_18

    :goto_19
    cmpg-float v4, v3, v4

    if-gtz v4, :cond_26

    goto :goto_1a

    :cond_26
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v5, 0xbe

    int-to-float v5, v5

    mul-float/2addr v5, v3

    float-to-int v5, v5

    const/16 v6, 0xff

    invoke-static {v5, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x41900000    # 18.0f

    mul-float v14, v1, v5

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v5, 0x2

    invoke-static {v5}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/16 v5, 0xa0

    int-to-float v5, v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    const/4 v5, 0x0

    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v4, v5, v8, v8, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iget v3, v2, Ln/a;->a:I

    int-to-float v3, v3

    div-float/2addr v3, v5

    const v5, 0x44278000    # 670.0f

    mul-float/2addr v1, v5

    const-string v5, "courtesy of rottingwife.com"

    invoke-virtual {v10, v5, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_1a
    move/from16 v12, v32

    goto/16 :goto_22

    :cond_27
    move/from16 v31, v1

    move/from16 v32, v2

    move-object/from16 v35, v3

    move-object/from16 v34, v7

    move-object v2, v0

    move-object v0, v11

    iget-object v1, v2, Ln/a;->d:Ljava/lang/String;

    const-string v3, "username"

    invoke-static {v1, v3}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Li/e;->a:Li/f;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    if-eqz v3, :cond_2d

    const-string v4, "TRACKPAD SPEED: "

    const-string v5, "SFX: "

    const-string v6, "OFF"

    const-string v7, "ON"

    const/4 v11, 0x1

    if-eq v3, v11, :cond_2a

    const/4 v11, 0x5

    if-eq v3, v11, :cond_28

    sget-object v14, Lp/p;->a:Lp/p;

    goto :goto_1c

    :cond_28
    if-eqz p3, :cond_29

    move-object v6, v7

    :cond_29
    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Li/e;->g(F)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "QUIT TO MENU"

    const-string v5, "RESUME"

    filled-new-array {v5, v1, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    goto :goto_1c

    :cond_2a
    iget-boolean v3, v0, Li/e;->e:Z

    if-eqz v3, :cond_2b

    iget-object v1, v0, Li/e;->f:Ljava/lang/String;

    const/4 v3, 0x4

    const/16 v11, 0x5f

    invoke-static {v1, v3, v11}, LE/b;->q(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "USERNAME: ["

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_2b
    const-string v3, "USERNAME: "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1b
    if-eqz p3, :cond_2c

    move-object v6, v7

    :cond_2c
    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p4 .. p4}, Li/e;->g(F)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "BACK"

    filled-new-array {v3, v4, v1, v5}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    :cond_2d
    :goto_1c
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_33

    const/4 v4, 0x1

    add-int/lit8 v5, v3, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v7, v0, Li/e;->a:Li/f;

    sget-object v11, Li/f;->b:Li/f;

    if-ne v7, v11, :cond_2e

    const/high16 v7, 0x43870000    # 270.0f

    goto :goto_1e

    :cond_2e
    move/from16 v7, v27

    :goto_1e
    int-to-float v11, v3

    mul-float v11, v11, v28

    add-float/2addr v11, v7

    mul-float v11, v11, v31

    iget v7, v0, Li/e;->b:I

    if-ne v3, v7, :cond_2f

    move v3, v4

    goto :goto_1f

    :cond_2f
    const/4 v3, 0x0

    :goto_1f
    const/high16 v7, 0x43c80000    # 400.0f

    mul-float v7, v7, v31

    const/4 v12, 0x2

    int-to-float v14, v12

    div-float/2addr v7, v14

    sub-float v14, v32, v7

    mul-float v16, v31, v26

    sub-float v4, v11, v16

    add-float v7, v32, v7

    mul-float v16, v31, v21

    add-float v11, v16, v11

    invoke-virtual {v15, v14, v4, v7, v11}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float v4, v31, v25

    move-object/from16 v7, v35

    invoke-virtual {v10, v15, v4, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move-object/from16 v11, v34

    invoke-virtual {v10, v15, v4, v4, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v3, :cond_30

    move/from16 v4, v17

    goto :goto_20

    :cond_30
    const/high16 v4, 0x41e00000    # 28.0f

    :goto_20
    mul-float v4, v4, v31

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    if-eqz v3, :cond_31

    const/4 v4, 0x0

    const/16 v12, 0xff

    const/16 v14, 0xd6

    invoke-static {v12, v14, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v16

    move/from16 v4, v16

    goto :goto_21

    :cond_31
    const/16 v12, 0xff

    const/16 v14, 0xd6

    const/4 v4, -0x1

    :goto_21
    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v3, :cond_32

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_32
    invoke-virtual {v8}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget v12, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v12, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v12, v3

    sub-float/2addr v4, v12

    move/from16 v12, v32

    invoke-virtual {v10, v6, v12, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move v3, v5

    move-object/from16 v35, v7

    move-object/from16 v34, v11

    goto/16 :goto_1d

    :cond_33
    move/from16 v12, v32

    const/4 v4, -0x1

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    :goto_22
    iget-object v0, v0, Li/e;->a:Li/f;

    sget-object v1, Li/f;->f:Li/f;

    if-ne v0, v1, :cond_34

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v1, v31, v0

    move-object/from16 v0, v20

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v1, 0x44200000    # 640.0f

    mul-float v1, v1, v31

    const-string v3, "SPACE - SELECT/CYCLE   BACK - RETURN"

    invoke-virtual {v10, v3, v12, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v1, 0x44278000    # 670.0f

    mul-float v1, v1, v31

    const-string v3, "IN-GAME: B - PAUSE   M - MUTE"

    invoke-virtual {v10, v3, v12, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_34
    return-void
.end method

.method public final n(F)F
    .locals 1

    const/high16 v0, 0x41b00000    # 22.0f

    add-float/2addr p1, v0

    iget v0, p0, Ln/a;->c:F

    mul-float/2addr p1, v0

    return p1
.end method

.method public final o(F)F
    .locals 1

    const/high16 v0, 0x41d00000    # 26.0f

    add-float/2addr p1, v0

    iget v0, p0, Ln/a;->c:F

    mul-float/2addr p1, v0

    return p1
.end method
