Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C1C3F1ADB
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 17:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.46
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782494464; cv=pass; b=lcEv28OY0cbURJnTfgUNRIcw9hM3EsBhNQZ9/vUWS94t0hstQb1oFlFsB5EQKrih+ENEKOs1Cp1cm0YwkDPO40UIW1Sco210DVsrE6KdRmTDfSs1MH0l6izwfFGGGVxiadQwuIjWa1SaWbDLCCFlO38/2LaEu0ltspmlh06aApY=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782494464; c=relaxed/simple;
	bh=gNA27ywzlacLL8Nbd2RBXp0+iArdfC9M0WpBKVYzCWk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=XbYN0lxygAxJjX5kGRsACShCbFydQJBtG78K76FGn61kTu8CHCD7QIE5nMrz4Xwi1KlgQfLC3uM6cidGFuSbNNWbjEwYTsvYjS64jcwFY/wSk4E5GJqO6zq4y6riaKmKxj/8dLsOPLNdGfao630e/iLLetfL2FkNACFpnEH4nYg=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=VTDccLO+; arc=pass smtp.client-ip=209.85.218.46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="VTDccLO+"
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c0c964d6470so138383966b.3
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 10:21:02 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782494461; cv=none;
        d=google.com; s=arc-20260327;
        b=KwFex1T6Cg6SDUWS54Hm/DR158nkDaZNrNlrOBg/JE7z/cKH70Ud4ogqBjDckoumds
         MijfbYg/av3xK1/jhllLnnnzkXyUV6xK4I/ZgtYMONMekEdXaWjcTqP2BhV5X2Xsx0ef
         wgDZ+/BtZL193deh999yXdGOr0tD66qhW6820EFuvhv49zrMXbejEhl61xeb7YUIFp1D
         n/v2HxxAkr3Cp6cnA3X1A0yE4ZNBBp4JwnAwtshTDRqZFE0eXT7qeEHZTLFX6ZCAaB/V
         0vsIGqEYD4T8cNk5KtI5YOHm3ty1Uv7XvhJjCjQMLMbTlavwXOMqLiprkElPnC73InTD
         zsEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h0XkRUcGRM3YBVx/VECV/MZ1JA2yYRJnoHEH1GSUsHw=;
        fh=n81FbU0X0bEBFTjoYD+O6aBiG7qMAOsyDK7mA6/Q4gA=;
        b=NY6RRxxfuEdIKE72aeYFYj4kThZCHDMcafiZWTo9P82LFeUuIRUtPouQXWrOQj8WV0
         bZwl4hAGyu16RthGDNLrviOCFD8WkxsZICNQCQh1vSUG4ZrURr22djOzUF41swBWh4yK
         PZc5NQYFARVh4PDyGyFqbdTc7OGVvtEmDwAN5/f17SMeQn4axlQ7lrGVVFWy7uUmD8C3
         DVph5dDQc98zhYxwy/D4DOD+fDU8EYv048G6LRDaf2/8RFBVE6oqGk4vCOPNHIIIVSgC
         LnzWezuTgHit6eI7GGDKeA3iq913X9TMUH404VXZKr5pJ1fDTf+bSrH2Fo2BZg54AEs/
         FRKg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782494461; x=1783099261; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=h0XkRUcGRM3YBVx/VECV/MZ1JA2yYRJnoHEH1GSUsHw=;
        b=VTDccLO+TdfriaGihNQ7UImlMNLvAVWo5HfqPgTlOSjdSpgvyVKbxYVVW298tOIbcP
         12biVcJnoMXwHqygfx1OknJMJT3r85tWPzqDGJ3f1Uux16SizJSBFklWYtGUrmHXvMr7
         qDBdzbwwhzrPaGkegue3x+0EYH0wDmXVkBpro=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782494461; x=1783099261;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=h0XkRUcGRM3YBVx/VECV/MZ1JA2yYRJnoHEH1GSUsHw=;
        b=f8vP3TVutpeXEUz+Q1X3n8iOpC4tMEkwKCVQLuWitr0Sl6NuYtpNp0xyDb0L0vmhsN
         nCQDplAeTJiU4rBnFLxcr5HlN8vWIb4JiAvNVs8Rjs97evn/TYeY7r8X2ArAzjDJosFE
         UfpABFetHRlEi734/PNQ5xdpNlNd2l92dFHon7c6hYNDIioew9wjFoh7/4FPDRof8N7q
         tqCR3t1H+452SBFngIt4+zGlf/73DBv+qmIdp6PjsZ9MfjNG+ZFezBSXziJnTK6utQhr
         pQNtVemiK31+O0FC2yUKlVqrVK1Ac63pehEdTmWtpik+syb8MhE2DZQtmdzeRHXvm5ML
         mIEQ==
X-Forwarded-Encrypted: i=1; AHgh+Rremj57CqMrlGSO9Dv2HRIp2pnVq/ryARm7IVdhz0jxnl8wM4Gk5PUHzlpulsDzl9Q2nu1W@lists.linux.dev
X-Gm-Message-State: AOJu0Yz6TDqMWJ8mhBv+WHCSjS1ubLq5jsvL+jCzLc1iu3nPIFBRUSCw
	uZU4YrCY2bI9Y/oIbRWPa2ZEAm1d+GiO1DCf9s7k6cFklQEGyb2ywqAESyFKRukLA5CdMYf+Ty3
	vRkGJoH6MJb7eCoMRho5SBKyBMAL9uWueU2L6ZDGhAA==
X-Gm-Gg: AfdE7cn7pmMjMEkeMj0+3+aWk1q02QDLYRTPsDP0T/9Tt+1UO3bjTwMPJobOaCXgg/x
	h7b+fhE7cTPHIMARPyFglDMmLnamWyctpqjuT4/mRSrp0YQBHlvUJSUpT4oA/jTotrlS5/OZ/zr
	pSfF871qsJGcambM6kaf4l10N7p9sSY6JA6ZctOMQRQuPvLNK8/YOrJEYoSaUMfnK/Xx0PT2Bwm
	XFFLCzXR/hiDdFs53jZPe9Y5kYQeOpyO890dbuhBB65UW3PkNlA1Mdc5LQLAAYXnFsPf/ySGEnQ
	nMGpa6fQkTe9ezR40dybJyeMNmdwQyBzTFjnyt4=
X-Received: by 2002:a17:907:c706:b0:c12:330e:ea76 with SMTP id
 a640c23a62f3a-c12330efd64mr100053366b.37.1782494461037; Fri, 26 Jun 2026
 10:21:01 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-4-avagin@google.com>
In-Reply-To: <20260615193716.1843340-4-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 19:20:49 +0200
X-Gm-Features: AVVi8Cc72CCJrRHvuSHWeoiGIbjpbjX7MMo1UZTBk2RINUoxxOsRFEds7w-GkfM
Message-ID: <CAJqdLroe+VF0_bG3VhjO=FCgNg3kp5=ekt=r95zHB5LcEiMHzw@mail.gmail.com>
Subject: Re: [PATCH 03/10] x86/fpu: Split __fpu_restore_sig to extract compat path
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:38 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Split __fpu_restore_sig to move the restore part for the legacy/compat
> FPU state (when buf_f is present) to a separate helper function.
>
> The legacy 32-bit FP frame duplicates the FP state portion of the
> FX/XSAVE frame. For backward compatibility, the legacy FP frame is
> treated as the source of truth, and its state is folded into the
> FX/XSAVE state before restoring the registers.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  arch/x86/kernel/fpu/signal.c | 50 +++++++++++++++++++++++++++---------
>  1 file changed, 38 insertions(+), 12 deletions(-)
>
> diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
> index 42c3d78bd849..6a14b528ac7f 100644
> --- a/arch/x86/kernel/fpu/signal.c
> +++ b/arch/x86/kernel/fpu/signal.c
> @@ -264,6 +264,9 @@ static int __restore_fpregs_from_user(void __user *buf, u64 task_xfeatures,
>         }
>  }
>
> +static bool restore_fpregs_from_user_compat(void __user *buf_f, void __user *buf_fx,
> +                                           u64 xrestore_mask, bool fx_only);
> +
>  /*
>   * Attempt to restore the FPU registers directly from user memory.
>   * Pagefaults are handled and any errors returned are fatal.
> @@ -324,14 +327,9 @@ static bool restore_fpregs_from_user(void __user *buf, u64 xrestore_mask, bool f
>         return true;
>  }
>
> -static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx,
> -                             bool ia32_fxstate)
> +static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx)
>  {
> -       struct task_struct *tsk = current;
> -       struct fpu *fpu = x86_task_fpu(tsk);
> -       struct user_i387_ia32_struct env;
> -       bool success, fx_only = false;
> -       union fpregs_state *fpregs;
> +       bool fx_only = false;
>         u64 xrestore_mask = 0;
>
>         if (use_xsave()) {
> @@ -346,11 +344,33 @@ static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx,
>                 xrestore_mask = XFEATURE_MASK_FPSSE;
>         }
>
> -       if (likely(!ia32_fxstate)) {
> +       if (likely(!buf_f)) {
>                 /* Restore the FPU registers directly from user memory. */
>                 return restore_fpregs_from_user(buf_fx, xrestore_mask, fx_only);
>         }
>
> +       return restore_fpregs_from_user_compat(buf_f, buf_fx, xrestore_mask, fx_only);
> +}
> +
> +#if defined(CONFIG_X86_32) || defined(CONFIG_IA32_EMULATION)
> +/*
> + * Restore FPU state from a signal frame when a legacy 32-bit FP frame
> + * (buf_f) is present.
> + *
> + * The legacy FP frame duplicates the FP state portion of the FX/XSAVE
> + * frame (buf_fx). For backward compatibility, the legacy FP frame is
> + * treated as the source of truth, and its state is folded into the
> + * FX/XSAVE state before restoring the registers.
> + */
> +static bool restore_fpregs_from_user_compat(void __user *buf_f, void __user *buf_fx,
> +                                           u64 xrestore_mask, bool fx_only)
> +{
> +       struct task_struct *tsk = current;
> +       struct fpu *fpu = x86_task_fpu(tsk);
> +       struct user_i387_ia32_struct env;
> +       union fpregs_state *fpregs;
> +       bool success;
> +
>         /*
>          * Copy the legacy state because the FP portion of the FX frame has
>          * to be ignored for histerical raisins. The legacy state is folded
> @@ -435,6 +455,13 @@ static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx,
>         fpregs_unlock();
>         return success;
>  }
> +#else
> +static bool restore_fpregs_from_user_compat(void __user *buf_f, void __user *buf_fx,
> +                                                  u64 xrestore_mask, bool fx_only)
> +{
> +       return false;
> +}
> +#endif
>
>  static inline unsigned int xstate_sigframe_size(struct fpstate *fpstate)
>  {
> @@ -449,8 +476,7 @@ static inline unsigned int xstate_sigframe_size(struct fpstate *fpstate)
>  bool fpu__restore_sig(void __user *buf, int ia32_frame)
>  {
>         struct fpu *fpu = x86_task_fpu(current);
> -       void __user *buf_fx = buf;
> -       bool ia32_fxstate = false;
> +       void __user *buf_fx = buf, *buf_f = NULL;
>         bool success = false;
>         unsigned int size;
>
> @@ -471,7 +497,7 @@ bool fpu__restore_sig(void __user *buf, int ia32_frame)
>         if (ia32_frame && use_fxsr()) {
>                 buf_fx = buf + sizeof(struct fregs_state);
>                 size += sizeof(struct fregs_state);
> -               ia32_fxstate = true;
> +               buf_f = buf;
>         }
>
>         if (!access_ok(buf, size))
> @@ -482,7 +508,7 @@ bool fpu__restore_sig(void __user *buf, int ia32_frame)
>                                            sizeof(struct user_i387_ia32_struct),
>                                            NULL, buf);
>         } else {
> -               success = __fpu_restore_sig(buf, buf_fx, ia32_fxstate);
> +               success = __fpu_restore_sig(buf_f, buf_fx);
>         }
>
>  out:
> --
> 2.54.0.1189.g8c84645362-goog
>
>
