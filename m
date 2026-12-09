Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840550;
	b=wi+doy6WkjPt+lXyFBkoSdytLPBXkZC8vEi3F7ylWVKdjHj0v5hOvRQgA9JhDXazFXdL
	 amRwfTPY17wW5OBZCiLm9SiFy5SGrqsJm52eH63XC6d+JIpjLo6sCVZHinr0qN6/vu7k/
	 SEHgjtmhBKD8i3StxZiI0nzi4aZ+31NvnLAZVsGf9PByNKG385gpH5cIYumN26Dnk7QTl
	 y21Omy/dl7jo6jYwPA9cLyFlQLBI2N+K4wzEwuq2KZtw9go0CIqkjD8+IcVgvC/Y7YrBx
	 NMXJ5cOr48xQTMGoKtjsL+mzHlOW1uLRlMbnEGqZMlecyrJMDo4I03JlNl353EunAyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
	b=d5Pw3j/0ND2twhqJRyGBvSEw7zrFBAJmXv2ZWX4e/gLAJorPSqIu5g/dQlZQq3NrEox8
	 EU/3HTsU+uJebNTsofGMcpt4ta3vCT3cHh83T/0bA1PANl+Y3Eo/ijOgSsYRg+A/dn9bH
	 ulCVbWZ/IQhVQsjaUMvMU80a2rDhJAHwbga6cQaMxFXvxPqepp96qlj24I2Bp/YSdLdM9
	 w+2H6HZ4m5wyqRjQIxffEQiGz+V6Fdo4Mdje8rE2kY1smR6mESd7/rMGIrc2Qxr2Qkv9v
	 IPewxztFG+O4kQ89Xfuow8mLC+1nz1ZmgZQdmJZHJF1e3LC1KJPFCC86KFAMDCvcOkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B0YDwWAC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BD9606A31D
	for <criu@lists.linux.dev>; Wed,  9 Dec 2026 18:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B0YDwWAC
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so14261cf.0
        for <criu@lists.linux.dev>; Wed, 09 Dec 2026 10:22:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840549; cv=none;
        d=google.com; s=arc-20260327;
        b=S/Vmt2qZ7oQEfXo+krV+BtTSSJIa97xwZCd3RM4KzSkwDy4CJvgqaLP+Zjb1fDQTKf
         dcxCtvKY9xKB/D0Yx8X+qoCHJ5se3ZGVYyh3pnnDPTWT2RDhB2MNs47Q++PPAzHbTMA8
         yLPPY6JxSo1oxCye78fNRCmtg4zCphkvLA8Gltdt9hkN3ZygWEOJQ6JUVTeh7Sbs7xx9
         6269I/UowI0KgJuhIWK4K74OMhwjxkTvNz5lmzYTDjmXvzH+rHzKp3cQ7nQFpeKHecoB
         rRMWdKVH84KrsN5N33bGtSqi9dM/L8azMXGeqzYu/BwHDE4nPZffUaZxiXs/bQ9pBfOy
         eiNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
        fh=r0SC32Q5BJUdJScxQ/04Hbo9ihaGhHjX4gFw8vBhe2c=;
        b=WIIAKD0n6NgEuJmzcEziH4ISThWmLVXE/aBHQGdanWKVjme1JDZHg+33WV4z48sMJX
         N0yxe+Z7wbvbvc49qyPKiG8HGG23/1XYSHCEujhza2vYS4jtBvXUvuyxSA97R2Pw/I2Y
         /Lfe7mV0ZADtnovDl1KYeCD/oMU0s5erpkSeSLm52eWaq4BJnYLT+NbE05NXn7Ok4j1B
         AWkCYwGa/kXOHGsvT362tOOe+9+ljuAlMsuPfHYbg7oXLip04RcHXYRBFDFC825huv6M
         tX6p2XfRlLfTqpLZf8ruknMH/YMXGWtioj5iX27LkMc/QE1hOTZv63JhvWNuwUKARcrT
         tjzA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796840549; x=1797445349; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
        b=B0YDwWACUVgx8YEKRc2qcKrk0l4rNtS7EaR0x3ZzrIpMz7AETSGtxe4uVF+9YvdfKP
         dvqGo/qmKsHJ8kuSb1aoe8650MVLGxi0sX3IKOPey7aGt29D2MZaOg9xnJcbH0w209m9
         2C4xEEJ6BSGoEU61woAGEcGKm8Vqdkp9D1woqIouMPw1z5KtpMlkIy64RwXiJFSiVcwa
         4veYgq4Pc7QcNdygZZIWCbWUDJM95PwD8mVueYOfzP4EVXIPuVQ0Hsy5lRCMz8pwi5J/
         3BKTXqxBaG83Kq45P8/nKgkwS4KMnZP76SiWWLdjG5PUZ4jmPN/LFz9kolfUBvePHydh
         u1Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840549; x=1797445349;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFgSCOEj9uTOCqzuq/sA7WayqB4R/VX27Uhid9UWAhs=;
        b=dmlXFQ4+hkKD+gJIrmiv4rJX5vEGe7Dt/Ia0LjYWCPVRO+aCsUJD3mxbSThsVTK+r5
         R6O1d2jk2H+ieXhGocS9vR4KI+HBS95j84zoeYkUQNvn3rH784NqbDc36/TF4OxWx5L+
         jCjIq+ZIX9iRoA5Ui6W/m+1SMcnRnejpTJ9C2yNlziDpVffml4tcDb/ZgJOxPBzeRO9B
         fsIIjPEEwCdwh1kWbBn3sTPwWcp1NcqK8+Nt4c0uYjVz2t8DjwBSJXZWHgXfXfPXkQwg
         I3Ih9EQAbuIo/vF21TBITClsPJka5ZgiW8nt/Rn/VtIIvhWp5wo/oKWvqBpkivipo44k
         BYhQ==
X-Forwarded-Encrypted: i=1; AL+hErFPrHZsOS8q2OfoWVN3Tv0faIa7Lu4WPOe+f+6qHuIo+Ari4HU4b9Ad8qUKtO2qJk7kJIHy@lists.linux.dev
X-Gm-Message-State: AB4q+uGRAHGNCSTd+mSI3YQvb01IXyChfuNehLkqwCGU+BSXgShqlDGD
	T0SlxdwLD4SVsFvaNFhe21X7pVabURZIrXDXhyLLEn92PbHEgzHk9RrKpg7GR5nNnP80rSDatnu
	pPWRyjoCfoy1key63AFUO40uTJnT1yL/RbUeXx4VO
X-Gm-Gg: AZFdTZeOs2pqB2aEDQ+Ie/4QMnv1bWSuR67gHOf6ZkQnN3r98ri27wjVeSll1ozswdV
	fvopXZ9UuVqLuqtc9fWrMTY7EBrLgbu0tF5wVQZN5GU6eb7iON9+Aylg+PjtDR4iw5p/bZoWS5G
	mqcWboVR7/tu8SQg0uoSDC6WO1ac8wE6sS17py4zE3HuOwnrpmcsQ3Zi9wO6DODexA6vq6FOd+U
	jBl6Y+GlzhN5U7iNZcdqMkQVTw5f2D4P6Fotn3fmmTKqmiH5Qa/X+iQv2dtbbH7gMWQkwxjNyya
	9a7f3kdIn5v2sbFTfYB5hnknke8OiNn1Z7Ege9wHuT/HfHpVQwYo0aaobwhFMyoTAxja/NvxIzP
	TuiXZB7fOiImtJs/gsBXhhXSIhNpeK+Bpi+FRm6z9hwsmtz94EqLujw8a
X-Received: by 2002:a05:622a:2281:b0:55e:3713:54d9 with SMTP id
 d75a77b69052e-55e8075b19amr11406691cf.31.1796840548448; Wed, 09 Dec 2026
 10:22:28 -0800 (PST)
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Post: <mailto:criu@lists.linux.dev>
List-Help: <mailto:criu+help@lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:criu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com> <20260929232621.3745312-2-avagin@google.com>
 <0131d36a-c5f2-4c3e-8559-998ef25f5efd@intel.com>
In-Reply-To: <0131d36a-c5f2-4c3e-8559-998ef25f5efd@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Wed, 9 Dec 2026 10:22:15 -0800
X-Gm-Features: Aa3M54phRv1yM4kgHhlu48vVdfZh0doMbmS7ihmqaebF1l8hTfKqj0PolKgEgF4
Message-ID: <CAEWA0a5fKDaH1KbxrMTo_4ymyg7TuFgtA1UEzCtqCYJ-70yZNQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:12=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 9/29/2026 4:26 PM, Andrei Vagin wrote:
> > check_xstate_in_sigframe() currently enforces that fx_sw->xstate_size i=
n
> > the signal frame must not exceed the current task's fpstate->user_size.
> > This prevents checkpoint/restore tools (such as CRIU) from migrating a
> > process that was saved on a CPU with a larger set of enabled xstate
> > features to a CPU with fewer features, even if the process did not
> > actively use any of the unsupported features.
> >
> > Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> > buffer") introduced validation in check_xstate_in_sigframe() to
> > calculate the required buffer size from the intersection of
> > fx_sw->xfeatures and fpstate->user_xfeatures, and to shrink
> > fx_sw->xstate_size to that required size.
> >
> > Remove the fx_sw->xstate_size > fpstate->user_size check so that signal
> > frames with a larger xstate_size can be restored when all active
> > features are supported. Because fx_sw->xstate_size is no longer bounded
> > by fpstate->user_size before reading the trailing FP_XSTATE_MAGIC2
> > marker, check for unsigned overflow when comparing fx_sw->xstate_size
> > against fx_sw->extended_size and use get_user() instead of __get_user()
> > when reading FP_XSTATE_MAGIC2.
>

Hi Chang,

Thank you for the review.

> I think this patch does three pieces of things:
>
>   1. __get_user() =3D> get_user()
>      Looks like 22a78a25438d2 ("Merge __{get,put}_user() removal branch")
>      has already made in mainline
>   2. Tighten the validation to reject untouched dynamic states as below
>   3. Then, relax the checker to allow a larger sigframe as explained
>      above
>
> Logically, the stricter validation (2) prepares the ground for the
> relaxation in (3). Would it make sense to split these changes?

I think it makes sense. Will split it.

>
> > When allowing a larger xstate_size, the kernel must still reject the
> > signal frame (resulting in SIGSEGV) if the XSAVE header (xstate_bv)
> > marks any unsupported feature as active. On the direct restore path,
> > XRSTOR raises #GP if any bit in xstate_bv is 1 while the corresponding
> > bit in XCR0 is 0, but this does not cover dynamically enabled features
> > (such as AMX XFEATURE_XTILE_DATA) that are enabled in XCR0 while
> > disabled for the task via MSR_IA32_XFD and fpstate->user_xfeatures.
> > Because __restore_fpregs_from_user() masks xrestore_mask (EDX:EAX) with
> > fpstate->user_xfeatures before executing XRSTOR (as kernel-mode XRSTOR
> > must not trigger an XFD #NM trap), XRSTOR would ignore XFD-disabled
> > components and silently drop their active state.
> >
> > Therefore, explicitly validate in check_xstate_in_sigframe() that
> > xbuf->header.xfeatures (xstate_bv) only contains features present in th=
e
> > intersection of fx_sw->xfeatures and fpstate->user_xfeatures. A
> > concurrent user-space modification of xbuf->header.xfeatures between
> > this check and XRSTOR cannot compromise the kernel: the restore mask
> > (EDX:EAX) is derived from the kernel copy of fx_sw and masked with
> > fpstate->user_xfeatures, so XRSTOR will either fault with #GP (if a bit
> > outside XCR0 is set) or ignore any bit not enabled in the restore mask
> > without touching its memory area or raising a kernel-mode #NM.
> ...
> >
> > +             /*
> > +              * Reject XFD-disabled features present in XCR0 that XRST=
OR
> > +              * would otherwise ignore when masked out of EDX:EAX, as =
well
> > +              * as any other active features not in xfeatures. Concurr=
ent
> > +              * user-space changes after this check cannot affect the =
kernel
> > +              * because XRSTOR is masked with xfeatures.
> > +              */
> > +             if (xstate_bv & ~xfeatures)
> > +                     return false;
>
> I think this makes sense though, let me make sure the implications:
>
> For migration, I remember you mentioned a #GP makes the failure
> explicit. With this change, however, migration could instead fail
> through silent state resetting, without a #GP. Then, this looks like
> effectively establishing silent state loss as the behavior for this type
> of migration failure going forward.
>
> If so, perhaps better to document this limitation when migrating from a
> CPU with more features to one with fewer features, including the
> possibility of state being silently reset instead of #GP.

I think it's the other way around.

When the check fails, check_xstate_in_sigframe() returns false. Then
fpu__restore_sig() fails, and rt_sigreturn() raises SIGSEGV. That's what
the #GP leads to as well: XRSTOR fault other than #PF also makes
fpu__restore_sig() fail. So the failure is still explicit.

The silent reset is what happens today. A frame larger than
fpstate->user_size fails the "xstate_size > user_size" test and goes to
err_setfx, which restores FX/SSE only and returns success. For example,
moving from a CPU with AVX-512 to one without:

  frame                          before               after
  ----------------------------   ------------------   -------------------
  inactive features the target   FX-only restore,     full restore
  lacks                          silently reset

  active feature the target      FX-only restore,     SIGSEGV
  lacks                          silently reset

  XTILE_DATA active, not         FX-only restore,     SIGSEGV
  enabled for the thread         silently reset

So this patch replaces the silent fallback with either a full restore or
SIGSEGV.

Thanks,
Andrei
