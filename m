Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE6D400DF6
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 17:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.48
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782493533; cv=pass; b=KFPQOyWrl+Ow99w0iVAysj7I/gVrfZiHv1vR2VF8Xa1gVLQYsnfHh0d1L5MzihbpshzNbRbU3bMm5qrSelGruh8/ilzB/BNN3bY65l+G/jJTMv9oa9h6hbuEGIRW+U8OLyXTT0ujOy+VL9HK+WIEs+Xz40T633ZRrhhJ4lUi5g8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782493533; c=relaxed/simple;
	bh=0nr/1ShpbezfpSO8faXDn+axGWCKhZp0qKFRskh06ws=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=BQqODseCBBuN2gVCUwNXJ8TTVu6EeDNENMKfRZEJM6tY9xakF3o/fEamAUmrGzHJexaBIdqCkQc9Dl40DoLK4njvi+wpNjrzj61nYV3Hq7v9l2Cdlue5/xAWxKmiFJ4K+dAysY5urUzvHi/f28TfkxtTTg/U4aw1SPl8PQB9kkc=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=ODMLB1t8; arc=pass smtp.client-ip=209.85.218.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="ODMLB1t8"
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c1226a096a2so109215366b.2
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 10:05:30 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782493529; cv=none;
        d=google.com; s=arc-20260327;
        b=aQH4krVlPqL+A5lQSK09fbEhbhnnBoPsDHgJIQyE1bHxgpzWwjfb7uPviCw30i+D7V
         qXvuV7O7iYaSFoBAzFnRIwjrUxjq02vNCIQctaDuhxQ/Vf1foIdM1aI0DSq/Q/sAYNj5
         ffi3B6DEn2hek2dn9y/L9RJUlweihIoSBGzHxf1ehe8YeBAEDMDrueXSl66hRhXIYCT4
         kZV8x1dxumO+np6bga3wbZFPAyNZNOzJcRUAXqr/wWxjvQHZG7OqDpRNG4ihi6/uj99w
         pejlBNlJGIIK9dz+c48HVN0fmnvQmh1NBU9QzMHnfE1K7seM09nTq+ycouP0fUz1BzOj
         jWzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wjgIwaUdzeYONCokPd01U5xnbnQfk16M7eeEgwLwjt0=;
        fh=8bcjzXLpiuEECbuGZr/XL6B2FBbe4g6B4lkEq+OmXYU=;
        b=Y13WBiBEcdSs2tH+3ZNxtCYP/0R06XDe080nfmj1pMs0Ryg3zrChjFnEbPypqszL1P
         YekUxjHJ7b7P0ndc+1YzJRuWzdM+LyMMXVHmhZFlu2qThXD81wF7JZYHcidiQuHKBRop
         zVxU4QXrnh4nmFb+2TgIp4KQhe4P2j5Mc91Wp1obX5k/z0LDdozUGIZNZJsezNvOeMNF
         CLEQj2o9ip+pkhetQKhca2qHsUNNnQcCPVcQqkBU4p2tw4+smI8npdg0avl/uGpH7oy7
         KfGfIrirwYoD6c9CHwjsuWTU3QBGToBvwnoJ/3WCOc+hHXtrY43mhdYEJCScF/LBrby/
         Fnqg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782493529; x=1783098329; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=wjgIwaUdzeYONCokPd01U5xnbnQfk16M7eeEgwLwjt0=;
        b=ODMLB1t8lt8XT3Art2dvp2LGT70x7ubKDdfiOc1qbe30fm5W1y+xXphhbzAwM9y/aZ
         dnpCSg/m35AKa17Fc+TVejUx0aG04G2P3vN9BLQVLsxLFTS+ujZp/PgZi00d8AStJnCf
         /0W2C1V8kP4oZvxtQcKOVsy4xA4HQMig05uj8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782493529; x=1783098329;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=wjgIwaUdzeYONCokPd01U5xnbnQfk16M7eeEgwLwjt0=;
        b=j53UMMQktgAvqfDeOOeQWM4tYEdYDlHUeRuXsKG0MzN4WhgeobNicwhZS0l04xGcNq
         hr5k/ZzhAv0MvKby3m/4fHgPC7r3o2jmZyhufZOqKtMArYWQASTVa/PvtcUq0aRSfnB8
         KZ3AF6tSN0My+2NARMBsmEokyVaOc439HlQyOxUyZaNxHJEe9h95TuMW3oV21Utz5qRB
         hb8gN0izSwTD3OfDf7f5BlX/V2d70rV5HQ3lGfoPYJg4HXoJfIC9m/E21hBl5fWjMX8w
         UTwlbJkuX17e7nVz+qciwqXuj+UXzpqkLVXVSqgkt+YE9Un4L0UFgAeaxX1e+9HnY17W
         r5IQ==
X-Forwarded-Encrypted: i=1; AHgh+Ro34fvCyHo8O9N2VWvIWb5TKE+kKPrWb9hIsNTn0AcDrDOfCiLUt9Zn6ttqi/B5r9dLkIx/@lists.linux.dev
X-Gm-Message-State: AOJu0YwKUnJB22T/mu7yI6qK402TtaEgFxO/bK4LKXVdcXtYcwr2NmX0
	0uTcxQLKKTybWqFEA2b2zegz9ukrvaH6UISg6+Ia1IIi5zGlgdyZAr6oEvUcvxz/eNcSdxoItav
	GhsGKO+L8RSep6K44xR93GMI9hx9WFuUCLpmCMs4ygg==
X-Gm-Gg: AfdE7ck6DJ5NuU/OkRK4jbrQdrWDUfnyV3IWlbg09B+ZuL+x4FlMEGdZOsw9yZ0zw6M
	+GCMdaxjsCqhuNo3I+9p0jSnALZpiQOmv/pfOL/PY1kFh7KrU11JWzkAX7louSRLXq2fWJ10StL
	yZInQntuJ4fQHoLyS2g73NMyuGZxmYFDUjsHDbUsaVkobMsmxBjD3ffY4LbPlN357XNIga/cOQQ
	AWZeCtPdw9gsjWI0m8wPmFmSUd2LkXpTaAjeWp06S9D4qfkfGzBAJAA9mNMkmr+n9Qrmfkgzcpe
	eztZ0fNJyLhHQZsGR8pK6Nncfe5N
X-Received: by 2002:a17:907:9719:b0:c0d:5c7b:cf0a with SMTP id
 a640c23a62f3a-c1205ef0e7amr499120866b.27.1782493529086; Fri, 26 Jun 2026
 10:05:29 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-3-avagin@google.com>
In-Reply-To: <20260615193716.1843340-3-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 19:05:17 +0200
X-Gm-Features: AVVi8CcZxBpEABnKGbwjOlbYmAIj_pq500nTiwXEcNynXlORXJIFh9OwX6EBZj4
Message-ID: <CAJqdLrpui9UZA14TXS-q4BxL2HieAhfK2FFXuFwwMy-r9w5wpA@mail.gmail.com>
Subject: Re: [PATCH 02/10] x86/fpu: Clean up and rename variables in signal
 frame handling
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:38 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Clean up signal frame handling code by renaming several variables for
> clarity and consistency, and moving masking logic closer to its usage.
>
> - Rename 'fxbuf' to 'buf_fx' in check_xstate_in_sigframe() for consistency.
> - Rename label 'setfx' to 'err_setfx' in check_xstate_in_sigframe() to
>   indicate it is an error path.
> - In __restore_fpregs_from_user(), rename 'ufeatures' to 'task_xfeatures'
>   and 'xrestore' to 'xrestore_mask'.
> - Move the masking logic 'xrestore_mask &= task_xfeatures' from
>   restore_fpregs_from_user() into __restore_fpregs_from_user().
> - Rename 'xrestore' to 'xrestore_mask' in restore_fpregs_from_user() to
>   match the name in __restore_fpregs_from_user() and __fpu_restore_sig().
> - In __fpu_restore_sig(), rename 'buf' to 'buf_f' to distinguish it from
>   'buf_fx', and 'user_xfeatures' to 'xrestore_mask'.
>
> No functional changes.
>
> Suggested-by: Ingo Molnar <mingo@kernel.org>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  arch/x86/kernel/fpu/signal.c | 40 ++++++++++++++++++------------------
>  1 file changed, 20 insertions(+), 20 deletions(-)
>
> diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
> index 20b638c507ca..42c3d78bd849 100644
> --- a/arch/x86/kernel/fpu/signal.c
> +++ b/arch/x86/kernel/fpu/signal.c
> @@ -24,15 +24,15 @@
>   * Check for the presence of extended state information in the
>   * user fpstate pointer in the sigcontext.
>   */
> -static inline bool check_xstate_in_sigframe(struct fxregs_state __user *fxbuf,
> +static inline bool check_xstate_in_sigframe(struct fxregs_state __user *buf_fx,
>                                             struct _fpx_sw_bytes *fx_sw)
>  {
>         int min_xstate_size = sizeof(struct fxregs_state) +
>                               sizeof(struct xstate_header);
> -       void __user *fpstate = fxbuf;
> +       void __user *fpstate = buf_fx;
>         unsigned int magic2;
>
> -       if (__copy_from_user(fx_sw, &fxbuf->sw_reserved[0], sizeof(*fx_sw)))
> +       if (__copy_from_user(fx_sw, &buf_fx->sw_reserved[0], sizeof(*fx_sw)))
>                 return false;
>
>         /* Check for the first magic field and other error scenarios. */
> @@ -40,7 +40,7 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *fxbuf,
>             fx_sw->xstate_size < min_xstate_size ||
>             fx_sw->xstate_size > x86_task_fpu(current)->fpstate->user_size ||
>             fx_sw->xstate_size > fx_sw->extended_size)
> -               goto setfx;
> +               goto err_setfx;
>
>         /*
>          * Check for the presence of second magic word at the end of memory
> @@ -53,7 +53,7 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *fxbuf,
>
>         if (likely(magic2 == FP_XSTATE_MAGIC2))
>                 return true;
> -setfx:
> +err_setfx:
>         trace_x86_fpu_xstate_check_failed(x86_task_fpu(current));
>
>         /* Set the parameters for fx only state */
> @@ -240,15 +240,17 @@ bool copy_fpstate_to_sigframe(void __user *buf, void __user *buf_fx, int size, u
>         return true;
>  }
>
> -static int __restore_fpregs_from_user(void __user *buf, u64 ufeatures,
> -                                     u64 xrestore, bool fx_only)
> +static int __restore_fpregs_from_user(void __user *buf, u64 task_xfeatures,
> +                                     u64 xrestore_mask, bool fx_only)
>  {
>         if (use_xsave()) {
> -               u64 init_bv = ufeatures & ~xrestore;
> +               u64 init_bv = task_xfeatures & ~xrestore_mask;
>                 int ret;

We had an off-list discussion about this place with Andrei. Here we
implicitly assume that:

[new code]
init_bv = task_xfeatures & ~xrestore_mask
xrestore_mask &= task_xfeatures

is equivalent to:

[old code]
xrestore_mask &= task_xfeatures
init_bv = task_xfeatures & ~xrestore_mask

For xrestore_mask is is obvious.
For init_bv, it may be not that obvious.

If we consider a function bv(x, y) = x & ~y, then we want to ensure
that the following properly holds:
bv(x, y) = bv(x, (y & x)).

bv(x, (y & x)) = x & ~(y & x) = x & (~y | ~x) = (x & ~y) | (x & ~x) =
bv(x, y) | 0 = bv(x, y).

>
> +               /* Restore enabled features only. */
> +               xrestore_mask &= task_xfeatures;
>                 if (likely(!fx_only))
> -                       ret = xrstor_from_user_sigframe(buf, xrestore);
> +                       ret = xrstor_from_user_sigframe(buf, xrestore_mask);
>                 else
>                         ret = fxrstor_from_user_sigframe(buf);
>
> @@ -266,20 +268,18 @@ static int __restore_fpregs_from_user(void __user *buf, u64 ufeatures,
>   * Attempt to restore the FPU registers directly from user memory.
>   * Pagefaults are handled and any errors returned are fatal.
>   */
> -static bool restore_fpregs_from_user(void __user *buf, u64 xrestore, bool fx_only)
> +static bool restore_fpregs_from_user(void __user *buf, u64 xrestore_mask, bool fx_only)
>  {
>         struct fpu *fpu = x86_task_fpu(current);
>         int ret;
>
> -       /* Restore enabled features only. */
> -       xrestore &= fpu->fpstate->user_xfeatures;
>  retry:
>         fpregs_lock();
>         /* Ensure that XFD is up to date */
>         xfd_update_state(fpu->fpstate);
>         pagefault_disable();
>         ret = __restore_fpregs_from_user(buf, fpu->fpstate->user_xfeatures,
> -                                        xrestore, fx_only);
> +                                        xrestore_mask, fx_only);
>         pagefault_enable();
>
>         if (unlikely(ret)) {
> @@ -324,7 +324,7 @@ static bool restore_fpregs_from_user(void __user *buf, u64 xrestore, bool fx_onl
>         return true;
>  }
>
> -static bool __fpu_restore_sig(void __user *buf, void __user *buf_fx,
> +static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx,
>                               bool ia32_fxstate)
>  {
>         struct task_struct *tsk = current;
> @@ -332,7 +332,7 @@ static bool __fpu_restore_sig(void __user *buf, void __user *buf_fx,
>         struct user_i387_ia32_struct env;
>         bool success, fx_only = false;
>         union fpregs_state *fpregs;
> -       u64 user_xfeatures = 0;
> +       u64 xrestore_mask = 0;
>
>         if (use_xsave()) {
>                 struct _fpx_sw_bytes fx_sw_user;
> @@ -341,14 +341,14 @@ static bool __fpu_restore_sig(void __user *buf, void __user *buf_fx,
>                         return false;
>
>                 fx_only = !fx_sw_user.magic1;
> -               user_xfeatures = fx_sw_user.xfeatures;
> +               xrestore_mask = fx_sw_user.xfeatures;
>         } else {
> -               user_xfeatures = XFEATURE_MASK_FPSSE;
> +               xrestore_mask = XFEATURE_MASK_FPSSE;
>         }
>
>         if (likely(!ia32_fxstate)) {
>                 /* Restore the FPU registers directly from user memory. */
> -               return restore_fpregs_from_user(buf_fx, user_xfeatures, fx_only);
> +               return restore_fpregs_from_user(buf_fx, xrestore_mask, fx_only);
>         }
>
>         /*
> @@ -356,7 +356,7 @@ static bool __fpu_restore_sig(void __user *buf, void __user *buf_fx,
>          * to be ignored for histerical raisins. The legacy state is folded
>          * in once the larger state has been copied.
>          */
> -       if (__copy_from_user(&env, buf, sizeof(env)))
> +       if (__copy_from_user(&env, buf_f, sizeof(env)))
>                 return false;
>
>         /*
> @@ -420,7 +420,7 @@ static bool __fpu_restore_sig(void __user *buf, void __user *buf_fx,
>                  *
>                  * Preserve supervisor states!
>                  */
> -               u64 mask = user_xfeatures | xfeatures_mask_supervisor();
> +               u64 mask = xrestore_mask | xfeatures_mask_supervisor();
>
>                 fpregs->xsave.header.xfeatures &= mask;
>                 success = !os_xrstor_safe(fpu->fpstate,
> --
> 2.54.0.1189.g8c84645362-goog
>
>
