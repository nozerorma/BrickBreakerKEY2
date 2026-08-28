.class public final Lj/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public b:Z


# direct methods
.method public constructor <init>()V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lj/a;->a:Ljava/util/HashMap;

    sget-object v0, Ll/h;->a:Ll/h;

    const-wide v1, 0x407b800000000000L    # 440.0

    const-wide v3, 0x3fa47ae147ae147bL    # 0.04

    invoke-virtual {p0, v1, v2, v3, v4}, Lj/a;->d(DD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->b:Ll/h;

    const-wide v1, 0x4074a00000000000L    # 330.0

    invoke-virtual {p0, v1, v2, v3, v4}, Lj/a;->d(DD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->c:Ll/h;

    const-wide v1, 0x3faeb851eb851eb8L    # 0.06

    const-wide v3, 0x4084a00000000000L    # 660.0

    invoke-virtual {p0, v3, v4, v1, v2}, Lj/a;->d(DD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->d:Ll/h;

    const-wide v6, 0x3fbeb851eb851eb8L    # 0.12

    const-wide v2, 0x407f400000000000L    # 500.0

    const-wide v4, 0x408c200000000000L    # 900.0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lj/a;->c(DDD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->e:Ll/h;

    const-wide v1, 0x3fa999999999999aL    # 0.05

    const-wide v3, 0x4066800000000000L    # 180.0

    invoke-virtual {p0, v3, v4, v1, v2}, Lj/a;->d(DD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->f:Ll/h;

    const-wide v6, 0x3fd6666666666666L    # 0.35

    const-wide v2, 0x407f400000000000L    # 500.0

    const-wide v4, 0x4062c00000000000L    # 150.0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lj/a;->c(DDD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->g:Ll/h;

    const-wide v6, 0x3fd999999999999aL    # 0.4

    const-wide/high16 v2, 0x4079000000000000L    # 400.0

    const-wide v4, 0x4091300000000000L    # 1100.0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lj/a;->c(DDD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->h:Ll/h;

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const-wide v2, 0x4082c00000000000L    # 600.0

    const-wide v4, 0x4095e00000000000L    # 1400.0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lj/a;->c(DDD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->i:Ll/h;

    const-wide v6, 0x3fe6666666666666L    # 0.7

    const-wide/high16 v2, 0x4079000000000000L    # 400.0

    const-wide/high16 v4, 0x4054000000000000L    # 80.0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lj/a;->c(DDD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    sget-object v0, Ll/h;->j:Ll/h;

    const-wide v6, 0x3fe999999999999aL    # 0.8

    const-wide v2, 0x4072c00000000000L    # 300.0

    const-wide/high16 v4, 0x4099000000000000L    # 1600.0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lj/a;->c(DDD)[S

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lj/a;->a(Ll/h;[S)V

    return-void
.end method

.method public static b(II)D
    .locals 9

    int-to-double v0, p1

    const-wide v2, 0x3fa999999999999aL    # 0.05

    mul-double/2addr v2, v0

    const-wide v4, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v4, v0

    int-to-double v6, p0

    cmpg-double v8, v6, v2

    if-gez v8, :cond_0

    div-double/2addr v6, v2

    goto :goto_0

    :cond_0
    sub-double/2addr v0, v4

    cmpl-double v0, v6, v0

    if-lez v0, :cond_1

    sub-int/2addr p1, p0

    int-to-double p0, p1

    div-double v6, p0, v4

    goto :goto_0

    :cond_1
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    :goto_0
    return-wide v6
.end method


# virtual methods
.method public final a(Ll/h;[S)V
    .locals 4

    :try_start_0
    new-instance v0, Landroid/media/AudioTrack$Builder;

    invoke-direct {v0}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    new-instance v1, Landroid/media/AudioFormat$Builder;

    invoke-direct {v1}, Landroid/media/AudioFormat$Builder;-><init>()V

    const/16 v3, 0x5622

    invoke-virtual {v1, v3}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    array-length v2, p2

    mul-int/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v0

    const-string v2, "build(...)"

    invoke-static {v0, v2}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, p2

    invoke-virtual {v0, p2, v1, v2}, Landroid/media/AudioTrack;->write([SII)I

    iget-object p2, p0, Lj/a;->a:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final c(DDD)[S
    .locals 9

    const/16 v0, 0x5622

    int-to-double v0, v0

    mul-double/2addr p5, v0

    double-to-int p5, p5

    new-array p6, p5, [S

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, p5, :cond_0

    sub-double v5, p3, p1

    int-to-double v7, v4

    mul-double/2addr v5, v7

    int-to-double v7, p5

    div-double/2addr v5, v7

    add-double/2addr v5, p1

    const-wide v7, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v5, v7

    div-double/2addr v5, v0

    add-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v4, p5}, Lj/a;->b(II)D

    move-result-wide v7

    mul-double/2addr v7, v5

    const/16 v5, 0x7fff

    int-to-double v5, v5

    mul-double/2addr v7, v5

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v7, v5

    double-to-int v5, v7

    int-to-short v5, v5

    aput-short v5, p6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-object p6
.end method

.method public final d(DD)[S
    .locals 10

    const/16 v0, 0x5622

    int-to-double v0, v0

    mul-double/2addr p3, v0

    double-to-int p3, p3

    new-array p4, p3, [S

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p3, :cond_1

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v3, p1

    int-to-double v5, v2

    mul-double/2addr v3, v5

    div-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    if-ltz v3, :cond_0

    move-wide v6, v4

    goto :goto_1

    :cond_0
    const-wide/high16 v6, -0x4020000000000000L    # -0.5

    :goto_1
    invoke-static {v2, p3}, Lj/a;->b(II)D

    move-result-wide v8

    mul-double/2addr v8, v6

    const/16 v3, 0x7fff

    int-to-double v6, v3

    mul-double/2addr v8, v6

    mul-double/2addr v8, v4

    double-to-int v3, v8

    int-to-short v3, v3

    aput-short v3, p4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object p4
.end method
