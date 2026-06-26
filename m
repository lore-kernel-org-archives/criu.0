Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6F437C103
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 17:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.208.49
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782495158; cv=pass; b=iPATcE97woMZbAgoBQ+SyBIcH3jNUb9x4kBYFWdxrG98+ytf61etm8gwKg4GkhjsINMPSABwQjHgcaqAxkK5BjLnCBWZFdMv0iRsyxV49LAzNHr9HkGoWbyo/3iMCzxJZqc9NuMpuToNciWey4rg0yQSSLqJYfj7Zp37Zr1Znao=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782495158; c=relaxed/simple;
	bh=6pQm3d8g04jTtaZRypHgItPDP7cxXmg4SvzHDOsDaRo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=YebmE2rk3+vy3JUh4YiOq3hS6tBxBMtozQM1bOn0IAY7YaG4kIQE9MSGcg416L8W2E+w31CGc4Ajyplt8dl9mvYcSPoi6lHogu7HRCKHyit93mE5SmACZDM/DGGgjOvxIYKdp3t9dZOB40vktfW+4cBZppBF1y0tOZJcFQqOVGw=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=bqIBBGGo; arc=pass smtp.client-ip=209.85.208.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="bqIBBGGo"
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-693c51a8a19so2326770a12.3
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 10:32:36 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782495155; cv=none;
        d=google.com; s=arc-20260327;
        b=SQXLmhWit3Kbvs3OFgE/9+oRPTlrw8/8i5YHescAPxb6/iAGUXsrE92E9nPLX9aqUO
         tQpMHuKVg6ms27DZbKpr/Jr9I/Gr9Ch4QexhN3ImADOWtXQxbwD9ZtY4xfFyb0cNHiPs
         gU5G7m+tv0WmqHmwnVaQ5Db64dDj/Vh+1kAcmT8Nj38455dfHDiQGUORLaP321BLeCmQ
         ChvndpRuDmVhErFOX1yUmNJVqdPT3bImaNuhEfAWnb2URQ4CfBph9EFqF+JUAuGX7xcu
         gruTZ31SwGb0C1Zux6mmme6WnIEV+yGsAWuHgoLu+PAhIsNC7A7l6Ld2SYF6Nbm/wfz8
         ijhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QtbSd6M+rtjV2bS3P34YeWKoooVNm5hHQetNtKI3R6Q=;
        fh=TDxSGeAPnX45F1PqfPu0UNE+IJtZJDBWZHyXuMzjNUk=;
        b=dEnowfpxBIVAR/cyV5N5fYwp3prZgvX8EDow28g5MpKWXJJfXtFCaJAJRLeYSy3lh+
         +k9n97hoFiJhLz04nvmPcswlFC/l70wmSZNAevEkvbz0F2d9rWbrlHASASjxfOQng8zt
         CFP9t9RimOIOUZxxaJWHydhpsIx/OF5Z4rmVf8oWyWV8tYBGwbdSSB+7ZRWPeDq9D4gW
         +9kLOXYKL8CfbokL3p6PF8amM9VTLGEy9iu54QHYfMjrNYKBG9nGtC3laOfdcCAijWdV
         KJiK4cbqKp7jf30SvVwi2b2ZEjbzH/fO4gGTjR1PEa38wIDg9xS4sMSgMKGVo9UcB4ix
         fuAw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782495155; x=1783099955; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=QtbSd6M+rtjV2bS3P34YeWKoooVNm5hHQetNtKI3R6Q=;
        b=bqIBBGGo9pCCTpM5sSxpqA2KMGmwKZoYleTemt1zgWHJa2GghXPI/gnr+neK38q5L+
         xCAtoV1Hwf3hwf3Nxt1r98x2YUNQbLn2v34+8MVxh85S60IoYIOlWs7LR0ffJQQAPC1Q
         urw8fHsyl9utXYWJFT+5KbpNYuJv9fqQh7EFU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782495155; x=1783099955;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=QtbSd6M+rtjV2bS3P34YeWKoooVNm5hHQetNtKI3R6Q=;
        b=QMUtFHzjmslJ+IG9/7qW4fQ1VPqTrTrhBA4MH+zo3uTVqr21ZogNjAuCBDAPsi+OWD
         sLeVoG2OQNTR6q6HnB1+BOKKgSwqskadq5xkI4r7x+aDozX42a1mCb4BZpnAe+sMB+3v
         d7MYCfqth3COUhTbT+dc4af4aN+uxo7wYEJTpCBpf+tPHSkIfvrBN8oohxI1jyQYLRM0
         dVy2KITyD6Iz18Erm6vGLlhyoG5zvK7RVHngr79Rv3Tb/XGWcB2/qSahecUM3PuYq0DS
         pIqBD8QO9lLJtM3ZJ6sVu75bMVVOn7nuzV815a6Tr3PiU9Pvdl9nzNGC1jBqW2KtL/yg
         gNsQ==
X-Forwarded-Encrypted: i=1; AHgh+RqKt8rNPprQ+QErabqjSjW74zyCZGyXAk660SLKjtaVSXMaKEeywUMQXVjg6V7UW10pmQar@lists.linux.dev
X-Gm-Message-State: AOJu0YwAf4xxwWjOWXkY+ZYXvW0QK3wozVpldHp3a8BTv4/6TIzFKsyk
	ZX0vbmx7UCSwqXIhlZoq/bIO2BPAUKOWQEmsUlzRn4zTOto964PBPV4roRoWsNy6WRw8ZQ6mXpl
	gVMrFpUYBQUbB4zhOjhUvW0eb5k8/7lmc4J4cj8ypDg==
X-Gm-Gg: AfdE7cmzjBNzQnehNl13o1K3PcnlecMq3ouf1gm+mp2wdY6Fwzg0p4YeXrFY3Kz3Okt
	PBikFwmvo3mHp6prVfL+21i1P1GZYXKTGuHX6KMSyi5M1EyBzR/oAKajY/3Y1C0dcNQtolNuVbp
	XEAtB+o5Uk0J7sAktxzpME438MA7ZwsPPCQ8edc478nl5llVb/SoQcNcDYxLYurrJIwdzmOPqCW
	Auhewa+B2OYpTQIma3CbFagk/XPT86GPoaWze8q6NEAcKHUeqr5vDvXZcVXn/p9FAsoQ/rnn5OF
	M/DFi7uQ5Dl9svmSWbiVlG2jpjlX
X-Received: by 2002:a17:907:c248:b0:c12:354f:d56f with SMTP id
 a640c23a62f3a-c12354fe10emr68090466b.3.1782495154791; Fri, 26 Jun 2026
 10:32:34 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
In-Reply-To: <20260615193716.1843340-10-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 19:32:23 +0200
X-Gm-Features: AVVi8Ceic0MiC7DrdLHLhmWlvGPcNmZlg2mU6qbvA3absNz6s7aLr99BrG7uecI
Message-ID: <CAJqdLrrN-FeeOWcc7UXXcFxneUM_d0DhaK62my+ArU2_VPgtQw@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:41 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> The kernel previously enforced that the xstate_size in the signal frame
> must not exceed the current task's fpstate->user_size. This prevents
> restoring signal frames that were saved on another CPU (in case of
> container/process migration) with a different (larger) set of enabled
> xstate features, even if the features to be restored are compatible.
>
> Relax this restriction by removing the strict check against user_size.
> The previous commit introduced infrastructure to calculate the actual
> required size based on the intersection of requested and supported
> features.  We now rely on that validation and only require that the
> provided xstate_size is sufficient for the active features.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  arch/x86/kernel/fpu/signal.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
> index 1e7cc114c186..083f03d2d002 100644
> --- a/arch/x86/kernel/fpu/signal.c
> +++ b/arch/x86/kernel/fpu/signal.c
> @@ -36,14 +36,23 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *buf_fx,
>         if (__copy_from_user(fx_sw, &buf_fx->sw_reserved[0], sizeof(*fx_sw)))
>                 return false;
>
> -       /* Check for the first magic field and other error scenarios. */
> +       /* Check for the first magic field and other error scenarios.
> +        *
> +        * Do not enforce that fx_sw->xstate_size matches the task's
> +        * fpstate->user_size. The frame could be saved on another CPU with a
> +        * different set of xtate features. The actual set of used features is
> +        * defined in the xsave header. If the buffer contains any unsupported
> +        * feature states, it will be rejected.
> +        */
>         if (fx_sw->magic1 != FP_XSTATE_MAGIC1 ||
>             fx_sw->xstate_size < min_xstate_size ||
> -           fx_sw->xstate_size > fpstate->user_size ||
>             fx_sw->xstate_size > fx_sw->extended_size ||
>             fx_sw->extended_size - fx_sw->xstate_size < FP_XSTATE_MAGIC2_SIZE)
>                 goto err_setfx;
>
> +       if (!access_ok(buf_fx, fx_sw->extended_size))
> +               goto err_setfx;
> +
>         /*
>          * Check for the presence of second magic word at the end of memory
>          * layout. This detects the case where the user just copied the legacy
> --
> 2.54.0.1189.g8c84645362-goog
>
>
