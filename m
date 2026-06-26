Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83BA3E1D05
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 13:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.45
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782481911; cv=pass; b=Dzp71hpxw6SnZn7EvYnnfG68FutFyuYZB902FlzpTGqUOdNAVKOMYYb0XSgpWYFCSDSNyCYOarnKVrFYsmS2tMHpalwahgtby1BfXBBLXRO43n2BTvJMT9cZooFdy1YqHomXff5/zGq4GhJHFEoFlWuP4uyrMFAyxy6DnRi6zhI=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782481911; c=relaxed/simple;
	bh=ZaNwVBTMoNQIz+3muKWRXlzcXqTH/802vJivEFNoo8Y=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=XoK+xFrF8yJQ/6ZO96QgaR4pmYkLFg9L/e2C8IU5agUIB9SLzqaHQQd/owKhUSBTtbpFqChVQzYpq22SgR2EI2EfSg2ABuxsrWEf0UC+N+Jtu1Pu2AmQSXznqdfxbzbjs7lBsFxvsUGBmJKh/KObL9hjVMUil3tV0AT80jmYquQ=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=HCbEjHU/; arc=pass smtp.client-ip=209.85.218.45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="HCbEjHU/"
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c0115a3794bso180167166b.0
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 06:51:47 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782481906; cv=none;
        d=google.com; s=arc-20260327;
        b=GHNivNQpc6euLWj9zISqb2HqywikX+s7cQ0nuXoD5Ck6XUprewMsaF/CUlsZ+9srmm
         o/788iyuq/Zv7EjS/oafixqCTdtHb6lDh7DI/GdIAo6YL+ES1VTv6vvbdCE3yFRs1nuQ
         loBUcWpXUIqu09tPSUthWQowTLNFRVJ9Bfhf2zyA1l33t2Uyr6jztFwTfGCdWN2Ay4MU
         twOeGVTPxsTMUPA1QMqe1hWbjHeT+xkSxrx01k9pRThtuUE8tM+ijLvSXtnf9HNxBUao
         eAd9VSna4SGZbBlh3njPCUW91qGgClDHSgpKW99M9lRYl5R2twSzj420wHcHayRP1QIr
         ICgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dCktafZ9yYQVLXN7VBMlVTncxJK+tv9LoKBLUxtvaio=;
        fh=enOUg9AYDa6oA6dSBboNVxcGqtGo1FYImvn9oRTh8YU=;
        b=By7Qp/uQ63tMfjySSpVdm0eODxXErsksvvFIepJ9g4AGEPiR/UgAKxXKj/ktNM6GQL
         t7mbfBByUEiNh5dY6hhPxNJZRWm7emLYdqycrtgp3ljTLoyCj/Yw8PdUYftwW2lbdIeW
         HIUmLhPE7cICNjyq8ftzrZptlaCBn5r44DD/ci27rozGhHN0kz8swxNhNAkf3rSNu38L
         M1dOKhZa5YPr0Sr7aNhT4GWHGmKQgEAhP8IyqLC56PvOHF21dRhHfeEWeZ6gwVjTqIMN
         mAkwjSevaQzejhjMCawKuT7yJD1wJu7xjEK15IG7i6FQK8yxul8CrlZtyduZJO8L2asZ
         w9Eg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782481906; x=1783086706; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=dCktafZ9yYQVLXN7VBMlVTncxJK+tv9LoKBLUxtvaio=;
        b=HCbEjHU/3j8LMxTZjwwU+sf5ZY/tBX1PP8djctVT1jaypmKy3pW0aatDrrCwiv0gjV
         NeSqgq2yi6DBWDzeyy3jCx9FAL8rKg7OgZeLzQpSO2V18PfhBMk28L1yCJvu/ECGBCit
         sL+N/0SNprwkELV/motCpj79/0yyTrySdrwPI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782481906; x=1783086706;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=dCktafZ9yYQVLXN7VBMlVTncxJK+tv9LoKBLUxtvaio=;
        b=mMRNlI62FPLmBk3QLTmiprAmni+nkC+bz0MRBSG1Y670/oJWUAxU6abwNvZJzQPeYL
         4cpygZOrZc3PukxX1HyQhLQPO5Z9Qw0TmdGTpMZjLnB00XiGYW8xFhy78jgeUMrNP3mF
         +hjfb7h6RWXEL97+TG9iNPP5JzY6WULBrEBTiDgSxoNVFTIwuo1KzBJFFJ7HdPIFVNWM
         2eHBHxwNEbSTDjLs3HWTB4FXEeozKFZVqGyxH5TZ+QkzSuCx15li6j7JBQ+8ga2HXWhv
         HQOxn/Ww2C1DkTXIyCDjwz0nsFzCOiHJw2aH53EIuGQg1XP405lpxMSIUXTwphtQfD2e
         /bQg==
X-Forwarded-Encrypted: i=1; AHgh+RoalY2ZpjLViBC34HLxK+iDha7vO4JkHIYzD5/UOdCdg/GOWPnJCHAzBX60SlfgOGgCvqOy@lists.linux.dev
X-Gm-Message-State: AOJu0Ywx1OCDa3tymYzdKoc1fbZQQKSkfygAPO3YQV81FISlIZRn0Tgb
	vxNn9X5sHk92ZQe/FxbDZzLK0HDAxi/OoyHYtjORnSyFeJDknbKFHgUDHf9oukliLruZYtMo7oD
	rbBUtn37Zz+EIWrd/vofwEQ3J15jnGfP+Y3Nd/Sl2AA==
X-Gm-Gg: AfdE7cm3YJBGA7OV5ZyAa6SM9QQBJtq//oeEo0CzPCXHtsaTbyV8TIH6b+5ZBmYBSMC
	Tt8/dHxXtde2RYbuUzf5F7aHFvUDiZN2wPGQE3gaUAgb0TDT3uyPfTVt/z330WPo8rghG1ZAyL2
	dOuZeciVA7ZShdeQhszt5z7jcTP5QJPvAVUGkaryKTfyvoem2VXwi2x4oWQ+NjUJNrlYH6sWQ3F
	QP9SMnMQbTzGVwbFHFk7DZlHnxCiuITTlYq7ihMlo4h5n5H3lfg7OeTA4JbRupJDGbQEUajngsq
	akbOHIBsZwENUG8/XulOjEITfo7G
X-Received: by 2002:a17:906:f58c:b0:c12:34ec:ad1f with SMTP id
 a640c23a62f3a-c1234ecbf4cmr24001566b.59.1782481906107; Fri, 26 Jun 2026
 06:51:46 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-2-avagin@google.com>
In-Reply-To: <20260615193716.1843340-2-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 15:51:34 +0200
X-Gm-Features: AVVi8CekFhgeV688-g4G2o4KQ8eedoTQgXtbfLPWVvjKELofTcHRinSeQJD5vBs
Message-ID: <CAJqdLrrtjreaPomsoBbyNC3X7L4-JYho1GUXjKKfPVyJAdVRcA@mail.gmail.com>
Subject: Re: [PATCH 01/10] x86/fpu: Document signal frame portability
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:37 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> The x86 signal frame is designed to be self-describing, with the
> 'xstate_size' field in the software-reserved bytes indicating the actual
> size of the context. This design is required for portability, allowing a
> signal frame created on a system with a specific set of xstate features
> to be restored on a machine with a different (larger) set of features.
>
> Document this contract in the uabi headers and Documentation/. This
> requirement is critical for checkpoint/restore tools like CRIU, which
> should be able to migrate processes across machines with heterogeneous
> FPU capabilities. Note that portability is generally limited to CPUs
> from the same vendor (e.g., Intel vs. AMD) due to potential differences
> in xstate layouts.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  Documentation/arch/x86/xstate.rst      | 13 +++++++++++++
>  arch/x86/include/uapi/asm/sigcontext.h | 13 +++++++++++++
>  2 files changed, 26 insertions(+)
>
> diff --git a/Documentation/arch/x86/xstate.rst b/Documentation/arch/x86/xstate.rst
> index cec05ac464c1..facd97b26bf1 100644
> --- a/Documentation/arch/x86/xstate.rst
> +++ b/Documentation/arch/x86/xstate.rst
> @@ -172,3 +172,16 @@ are extended to control the guest permission:
>
>  Note that some VMMs may have already established a set of supported state
>  components. These options are not presumed to support any particular VMM.
> +
> +Signal Frame Portability
> +------------------------
> +
> +The signal frame is designed to be self-describing and portable. This is
> +especially important for checkpoint/restore tools like CRIU, which may restore
> +a process on a different host than where it was checkpointed. A signal frame
> +created on a machine with fewer CPU features can be successfully restored on a
> +machine with more CPU features.
> +
> +Note that signal frame portability is generally guaranteed only between CPUs
> +from the same vendor. Different vendors may use different offsets for the same
> +xstate features in the xsave area, making frames incompatible between them.
> diff --git a/arch/x86/include/uapi/asm/sigcontext.h b/arch/x86/include/uapi/asm/sigcontext.h
> index d0d9b331d3a1..d52313345f21 100644
> --- a/arch/x86/include/uapi/asm/sigcontext.h
> +++ b/arch/x86/include/uapi/asm/sigcontext.h
> @@ -34,6 +34,19 @@
>   * fpstate+extended_size-FP_XSTATE_MAGIC2_SIZE address) is set to
>   * FP_XSTATE_MAGIC2 so that you can sanity check your size calculations.)
>   *
> + * The xstate_size field indicates the actual size of the xstate context
> + * (including the fxregs_state and xstate_header). This size is used in
> + * conjunction with the pointer to the xstate context to locate
> + * FP_XSTATE_MAGIC2. Note that on 32-bit systems, the fpstate pointer points
> + * to a legacy struct fregs_state (112 bytes) that precedes the xstate
> + * context, so the xstate context starts at fpstate + 112. This makes
> + * the signal frame self-describing and portable: a signal frame created on a
> + * machine with a certain set of xstate features can be restored on a machine
> + * with a different (larger) set of features, as long as the latter supports
> + * all features present in the frame. Note that this portability is generally
> + * limited to CPUs of the same vendor, as different vendors may use different
> + * xstate layouts.
> + *
>   * This extended area typically grows with newer CPUs that have larger and
>   * larger XSAVE areas.
>   */
> --
> 2.54.0.1189.g8c84645362-goog
>
>
