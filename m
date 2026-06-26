Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E153EFFC5
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 17:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.208.42
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782494940; cv=pass; b=koT7XrTT8EECwcnIBg1hS1c0fNlKqBSPLk7ZZeY8v6G6AXaKF1qiQW+AvF4f2YPV2OpJ11KRrJ6XxY10rQwjj1dIqlSf3nyCTIFMw4otb7FdU4GNKFpmAUh46YKZ9CksCxQlrZOLUSSyYHjUUZBI/TMk9AnlJWbBHzawOJYjTio=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782494940; c=relaxed/simple;
	bh=c97UNfnvFu0qLKHGSgO8yhN1ViqGjB7r50ucWXzmgWE=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=P03FKqYFiMz2/UiyQMfh4SKUjW9azc+aJ7eEWv17y2Tc8lMiRpA5XCvPlTd6GIJx7agWRIsYpOfhyl0F69Kjv8NsnVTcJpoi3gqI+FsxoGv2zV0tIUkIsNCYqk6PeH8QmSkEq2K8bwUc6SZU5dArcTunh1VWNSoeKDQvhMXjxrQ=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=Xqo1enAS; arc=pass smtp.client-ip=209.85.208.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="Xqo1enAS"
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-69532288224so2705288a12.0
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 10:28:58 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782494937; cv=none;
        d=google.com; s=arc-20260327;
        b=FG3g+Sr0qnbDL8CvTcs+ZA3ahqMWvZFZ8B/aZcwr/mWfZC/Q7BncOtXptRgw4R3lk8
         gnJtK0FnCeL/ls/SKbYuuHWsbyyWZhtvjAfEhaNrba3nG8s/wLHlFrKInNKVCp1bVDLs
         jj5W1ojHjbRmZpmXUidZTY08ctJXPQ9p2bd4/k97YowMYzMKYgBScBKxPZ1LewoizxCp
         Y3xN+PNVYg4pjiiGCiI+0MVUbHZjdE0VIaFG3KMPplYDpNByjBowuakDDis6vS9QwGor
         z7XJcdkfyWdrYvdT01mqtXlcLzmq2IBAiNPtQHk69OJMS9c1tk2djQiwphyPJ/a9L2Dl
         9mqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qihh5Sk7XiJxh7fP0LY8cKj6jSzzjLFEbiLVB9nkh+M=;
        fh=kjqID5zHysUHJ6fPJrwALKowmHhY7c5FOfW+cJJmQWk=;
        b=swrHBe7KQBEYug2jdg7Obn2O4/ENuUMhYQQFUBP0gUaGBLNDGvMhsoKuRnhaLBD7p1
         vQ6N4WQSIF70R9Dt/gYUkNBU8T5vgekTsLw3BhJfrK2O73n7YuNogzEmwBQTLm8CmIA3
         eXx9bSAY3E2qqPpcQSs/JoHiJw8sSF5xzWz3G99QhnA19ygJ84aoOfDsQrmhMp/YL7HS
         54K4vI5SqvjBhdXzTQEvwxRa2LVTFKWY5+6K1eOXqLuRF9kePdvqXoNIVUNTJntBEzGB
         oDNDX9W2Uci6+zEDPYr4iZmj3ZIthYT25ibXo0X3q19Gqh1XE+sXqWF25xHZtCiETZGU
         PiQg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782494937; x=1783099737; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=qihh5Sk7XiJxh7fP0LY8cKj6jSzzjLFEbiLVB9nkh+M=;
        b=Xqo1enAS0sPJaeuWrymiZD/9jtSmVFyHpt2A4JYMs+fio4m/ENy5Yi/j4Ld1XFekie
         fQP8OxW4soApmG7VZ42t1H84ZMCNTlAcVxfPkxG1i0r0JDUNm8s6m0lMMPwCowY7ybjs
         3bUs65ntDjWZ3PoaDGqxuQleDi0b3o/YX4fAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782494937; x=1783099737;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=qihh5Sk7XiJxh7fP0LY8cKj6jSzzjLFEbiLVB9nkh+M=;
        b=MurOrA4ESw7LZYfDpQeH3jYmeESPtWis5CE8NH6PtPNqpcxLcoWhYFdV/J+ePh3p5f
         zWvdojjYQEiICCUfVc0RZ5USu2kueQqjiS7f4oMYUu9rjROqkYFFr80xOSPX2s3+Lgq0
         yOGXyOfJ5fnCMlhfloUrGPkafYR1/BgszCLaZeChXdIDIKvL02hY10rFRJblH+h6JE9m
         K1rgjhLb5I4KTQF79yQccIRoCPkJtarQn/jqsK3qCL9fskli9QIBDRSuWGWcq6rZ3Mfe
         grnO5jXrYmB4r5DUOQZPfEN07NBWVBefLTeWgD+8GZuKixRWpPbH/FYWzGIQhGOwCMxZ
         5TfQ==
X-Forwarded-Encrypted: i=1; AHgh+Rp8vlvKIjX9OfSy3lFHiniM46BFgQbtyc0u772Yh7BgFK9JBnwWFdxq7R9NcRunN1izXeOi@lists.linux.dev
X-Gm-Message-State: AOJu0Yxfz+UPQCaRkRcl4YbpHb0+wT5Lf+2SO/fvKvH+00klJIG4B1Xr
	aN5xGpEoUJH3sqx6H0cxuDhyusgaGH+ngKko+2qVqo0l7PmasSxF6BahM60skgQFY3azqdy2WSP
	YfPQGRYxdFaAs7Guik1XVavJoFkUfo5JhDSc52Gie4Q==
X-Gm-Gg: AfdE7cmXTbbCRoYcSdG7XyPgfupyhjLER2YGxNUXCd4IRjNZJjC+rJsVX0zQhFtg2lk
	of0hAWgRdTLEUnAZJjbhDWh91E6k2rFdYftM3JUtxS4siGDXklSn20x/LzPqLypxDzcXbkoPHeY
	nro0I+3V/cLtbrZk9tLN6B0cM9jKEu2uDcxJeZOVZiKFqiQlnOqUHgZ5zMACURFHSt1bXqLvRjw
	At7K/67pXVSvrXf+78YFRuvXDgDcIL9ChvD+a+AJAml+Lcwgp5Vif+IZIGkr9VaBB5C/M6g2FEQ
	Kv1Qtn3wM+zjIgNiduV/HqaLYlf6
X-Received: by 2002:a17:907:3e05:b0:bfd:6cf6:1952 with SMTP id
 a640c23a62f3a-c1205e9e122mr579197766b.28.1782494937069; Fri, 26 Jun 2026
 10:28:57 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-8-avagin@google.com>
In-Reply-To: <20260615193716.1843340-8-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 19:28:45 +0200
X-Gm-Features: AVVi8CeV41L6w5qEsJYRAW1mnWCgPY1wQbRPvvnjbsp5RdABXa11ibP60SQZw60
Message-ID: <CAJqdLrrvw0qcgWzrzpef2U=3S1OpRn3MTPw+vkBCOrk-JqoSfg@mail.gmail.com>
Subject: Re: [PATCH 07/10] x86/fpu: Pre-fault only required size of xstate buffer
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:40 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> The kernel previously used the default task FPU state size (user_size)
> to fault in the user buffer when restoring FPU registers from a signal
> frame. This can lead to attempting to fault in memory past the end of
> the actual frame if the frame was smaller than the default size.
>
> Introduce consistency checks to calculate the actual required size for the
> features enabled in the xfeatures mask, ensure that the provided
> xstate_size is sufficient, and shrink it to the actual required size. Use
> this validated size to fault in the user buffer.
>
> Keep the strict check that the provided xstate_size does not exceed the
> default user_size for now.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  arch/x86/kernel/fpu/signal.c | 40 ++++++++++++++++++++++++++++--------
>  arch/x86/kernel/fpu/xstate.c |  2 +-
>  arch/x86/kernel/fpu/xstate.h |  2 ++
>  3 files changed, 34 insertions(+), 10 deletions(-)
>
> diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
> index 85021c5ea649..1e7cc114c186 100644
> --- a/arch/x86/kernel/fpu/signal.c
> +++ b/arch/x86/kernel/fpu/signal.c
> @@ -29,7 +29,8 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *buf_fx,
>  {
>         int min_xstate_size = sizeof(struct fxregs_state) +
>                               sizeof(struct xstate_header);
> -       void __user *fpstate = buf_fx;
> +       struct fpstate *fpstate = x86_task_fpu(current)->fpstate;
> +       void __user *buf = buf_fx;
>         unsigned int magic2;
>
>         if (__copy_from_user(fx_sw, &buf_fx->sw_reserved[0], sizeof(*fx_sw)))
> @@ -38,8 +39,9 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *buf_fx,
>         /* Check for the first magic field and other error scenarios. */
>         if (fx_sw->magic1 != FP_XSTATE_MAGIC1 ||
>             fx_sw->xstate_size < min_xstate_size ||
> -           fx_sw->xstate_size > x86_task_fpu(current)->fpstate->user_size ||
> -           fx_sw->xstate_size > fx_sw->extended_size)
> +           fx_sw->xstate_size > fpstate->user_size ||
> +           fx_sw->xstate_size > fx_sw->extended_size ||
> +           fx_sw->extended_size - fx_sw->xstate_size < FP_XSTATE_MAGIC2_SIZE)
>                 goto err_setfx;
>
>         /*
> @@ -48,11 +50,27 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *buf_fx,
>          * fpstate layout with out copying the extended state information
>          * in the memory layout.
>          */
> -       if (__get_user(magic2, (__u32 __user *)(fpstate + fx_sw->xstate_size)))
> +       if (__get_user(magic2, (__u32 __user *)(buf + fx_sw->xstate_size)))
>                 return false;
> +       if (unlikely(magic2 != FP_XSTATE_MAGIC2))
> +               goto err_setfx;
>
> -       if (likely(magic2 == FP_XSTATE_MAGIC2))
> -               return true;
> +       if (fx_sw->xstate_size != fpstate->user_size ||
> +           fx_sw->xfeatures != fpstate->user_xfeatures) {
> +               unsigned int xsize;
> +               u64 xfeatures;
> +
> +               /* Calculate size of enabled features only. */
> +               xfeatures = fx_sw->xfeatures & fpstate->user_xfeatures;
> +
> +               xsize = xstate_calculate_size(xfeatures, false);
> +               if (fx_sw->xstate_size < xsize)
> +                       return false;
> +
> +               fx_sw->xstate_size = xsize;
> +       }
> +
> +       return true;
>  err_setfx:
>         /*
>          * The fallback to FX-only state is used to preserve backward
> @@ -279,7 +297,8 @@ static bool restore_fpregs_from_user_compat(void __user *buf_f, void __user *buf
>   * Attempt to restore the FPU registers directly from user memory.
>   * Pagefaults are handled and any errors returned are fatal.
>   */
> -static bool restore_fpregs_from_user(void __user *buf, u64 xrestore_mask, bool fx_only)
> +static bool restore_fpregs_from_user(void __user *buf, u64 xrestore_mask,
> +                                    bool fx_only, size_t xstate_size)
>  {
>         struct fpu *fpu = x86_task_fpu(current);
>         int ret;
> @@ -313,7 +332,7 @@ static bool restore_fpregs_from_user(void __user *buf, u64 xrestore_mask, bool f
>                 if (ret != X86_TRAP_PF)
>                         return false;
>
> -               if (!fault_in_readable(buf, fpu->fpstate->user_size))
> +               if (!fault_in_readable(buf, xstate_size))
>                         goto retry;
>                 return false;
>         }
> @@ -339,6 +358,7 @@ static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx)
>  {
>         bool fx_only = false;
>         u64 xrestore_mask = 0;
> +       size_t xstate_size;
>
>         if (use_xsave()) {
>                 struct _fpx_sw_bytes fx_sw_user;
> @@ -348,13 +368,15 @@ static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx)
>
>                 fx_only = !fx_sw_user.magic1;
>                 xrestore_mask = fx_sw_user.xfeatures;
> +               xstate_size = fx_sw_user.xstate_size;
>         } else {
>                 xrestore_mask = XFEATURE_MASK_FPSSE;
> +               xstate_size = sizeof(struct fxregs_state);
>         }
>
>         if (likely(!buf_f)) {
>                 /* Restore the FPU registers directly from user memory. */
> -               return restore_fpregs_from_user(buf_fx, xrestore_mask, fx_only);
> +               return restore_fpregs_from_user(buf_fx, xrestore_mask, fx_only, xstate_size);
>         }
>
>         return restore_fpregs_from_user_compat(buf_f, buf_fx, xrestore_mask, fx_only);
> diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
> index ed39d7051d0d..b7d0d78d2081 100644
> --- a/arch/x86/kernel/fpu/xstate.c
> +++ b/arch/x86/kernel/fpu/xstate.c
> @@ -587,7 +587,7 @@ static bool __init check_xstate_against_struct(int nr)
>         return true;
>  }
>
> -static unsigned int xstate_calculate_size(u64 xfeatures, bool compacted)
> +unsigned int xstate_calculate_size(u64 xfeatures, bool compacted)
>  {
>         unsigned int topmost, offset, i;
>
> diff --git a/arch/x86/kernel/fpu/xstate.h b/arch/x86/kernel/fpu/xstate.h
> index 38a2862f09d3..c73cf2444de6 100644
> --- a/arch/x86/kernel/fpu/xstate.h
> +++ b/arch/x86/kernel/fpu/xstate.h
> @@ -55,6 +55,8 @@ extern int copy_sigframe_from_user_to_xstate(struct task_struct *tsk, const void
>  extern void fpu__init_cpu_xstate(void);
>  extern void fpu__init_system_xstate(unsigned int legacy_size);
>
> +extern unsigned int xstate_calculate_size(u64 xfeatures, bool compacted);
> +
>  extern void __user *get_xsave_addr_user(struct xregs_state __user *xsave, int xfeature_nr);
>
>  static inline u64 xfeatures_mask_supervisor(void)
> --
> 2.54.0.1189.g8c84645362-goog
>
>
