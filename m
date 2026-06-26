Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A429932A3FE
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 14:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.42
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782483765; cv=pass; b=pHCCUpNMOW8ltsRtZeFh+Tmkjz7hAvY6ya74HvuwQBCBRenDDJImu6xlJmDw5k5iqVAg3RbNQ7MKlTziWt9nz/XAP3HOjLLg6qGwBejVMkUZoDT9ydUOKu9dZiHyHkqs4Myan8KLTtXaNEfi357j0zz6pQDiM1HUQFCMrBOQOqA=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782483765; c=relaxed/simple;
	bh=XK6C8whkHV2M1MgKxFbmvPtF+C3XjomMl1a0DLg3zYc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=OfmeInIfOVudGd/Qg/cpsRVIg9+3i2r+zAgG36NRm+0Elaucplzq9mQWbN8h6aMcPayh+f0zH8N7Xq3nVuFF32LrBlTSY3tzNL9Nn+6ebtgYrNXUp+nxI7OKgoIKTOsEb/OvsysfcOD3C2DJjL2BNVP/2/3HaSSeoU3W+mG0LSg=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=LBGnEROw; arc=pass smtp.client-ip=209.85.218.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="LBGnEROw"
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c0d6c75c58cso175575266b.1
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 07:22:43 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782483762; cv=none;
        d=google.com; s=arc-20260327;
        b=kSvpUqg+M3SULntrzAE9JLl173shR6lMXjv1at9wQNILJZIyDh+BNajRz6J7j6kp/w
         30wqeKJpuCYsJRMphaOSytrFFESP3fWSuSjVGs1jUY5rFm/Mxrw0tv/GdOqKbi2VQGPK
         NAmlYrnZLdDPXsltDWULSViXCuKpBy9mJHs4hDYK92dck5FbnmBF+UU1e4seTLUM5qwp
         XSCeLUutAVoKyktW+PMuqsKxmgMPD/0QJ9yawKVMzICKZkV6zpUvPxYq9Y7LLp8qbZZ8
         BMIJEt3BBLBHEIZD343Bib3O7Y+nmUL9lmB3YmvgZ/mOVMXYQHKA2V6A/Br7UQUJM5Du
         snsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G/QPV+NKer35pMgkp2RicRJ5J0aTKo9d7BujyrXBCIc=;
        fh=SPji2VDmKZi4dEPjeri1DE/9SUoG6e3uIRmuvp65VFU=;
        b=Qj8FrP/KXUcV0JxYojl1AcTQFQqtE+SZY/DX1WTGs+jnR2R0ADr/yyCEEiK2hlFrpF
         dt4zJoCoX66Zs7eRgDK+/8Ad+5HVfqZTejUOHtGBtfnFNHwSjaVGV1mO2vCrI0uDmN2H
         308VF32+WLKChhhXlA+VNkqQHbl/pPLO0h2M6sCqWYR/OL/5uTQ7cTTFIIjP2sLauqya
         9j+gArITAsbpRcTIut+Qa5IOIPAvgnQ/gC9Fq9z9NBpnbK0XoXUXENHeCro6upt/hWLW
         J6N8EaU0+xOPd72sbJAmXU55c8GdvDMA9n/zqTKMhJ5nQoMdeIUOhaWu6ZEyrDtPsZ8N
         BZ3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782483762; x=1783088562; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=G/QPV+NKer35pMgkp2RicRJ5J0aTKo9d7BujyrXBCIc=;
        b=LBGnEROwSFZNPmyFWV1XL0r45NCPx5sdx5Z7RGMbxX3xoW6U9N2bFIry+u+9CmCEnT
         4rLaRFYMwM2cgvW7yNzPJhLAdda5H0rGxemXEN9Mw0Uqo+9YaWG/LSaKg4ibizK1ebey
         Ai2Gzb2hnrogOJCI5L1rxCfb0pHLGjegHrqZY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782483762; x=1783088562;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=G/QPV+NKer35pMgkp2RicRJ5J0aTKo9d7BujyrXBCIc=;
        b=Q0CC+dBGyLZtc1n1PM2Vr6a7J/eZOXd3wk4sxMjnjYWiLT+FfREZ/pTPsvBC9QfFCj
         DoJYlQiayQv9C12RJy2tJr9TJ0hCvA20/6PAlCPb2VnkIamiX6Pt1Eax3so95AjFmQcM
         9a+XGMc05J7gL6EgO+wAPu6ABi/3ue2aQBKu3rKnZiZmEPaiXYGjDWNKI4PKDQ1mmD6f
         YWoo4Ky0ZcpO4NgKjEGPpc3Yo/UItnE/iKpQxhz5pILKXxL3F9mIRPpyRlg1iLZeI8Ly
         3JbGwafJRSEOh4vUtbcOjpbntKvngpxDcfLH2L8sHc9hn3MTDiqKEY8UAbiiojJRWIn/
         m0cg==
X-Forwarded-Encrypted: i=1; AHgh+RokBtJzuLEGYKrBr7F9x5KSvfAjP3hf3G9S6aPu5Si/kiYWybnZ8naTs17AxUuWYzvR8APg@lists.linux.dev
X-Gm-Message-State: AOJu0Yz1JQJXFf9EhPHNLloziBz3mTO9PN9qD5z8ZNUqag7mOUZvMFxY
	ebh9z91YnX7Teyldybpd7NFca3Kpw2m/7BRP9WHb031PRY/z6mVJri6G1wzZ6s5IjdO5+9O1N0+
	TffE330WZeFwfPM4EJ+Am/f0e1npkimkV/NVJ+A0QmQ==
X-Gm-Gg: AfdE7ckkvaHDpGCe1G4c2qWxcBZGYAVQrra7YPEltfFpHq2mS41Ih9x+dlMV/CqAoFw
	kNC3oWAglXpAxrJtrloMZR0wyvEFzqkyPCrgKk5WHOtmFlUmC9Q7GAOQsxuPf0LXuUZEsEn8HYN
	mTsKC45igctYI/7+q6WnRjhRiQ1FaARN+M94/kREGP3iIQIj9SPCnSOK4gYP3hEZLCFv7mpOZJ0
	rRUheBzrZdmjxRRaKmug7CwWIN1MAcurbFWTVwz2DGSrXmD9iHFx0OCaXxGcYIEdubl9Zh5t31U
	W/6b+W412Muu69jCJCVNIc52nXP7zZ/mKYuoN9U=
X-Received: by 2002:a17:907:981:b0:bfe:ed25:c562 with SMTP id
 a640c23a62f3a-c1233753957mr44560766b.51.1782483761817; Fri, 26 Jun 2026
 07:22:41 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-5-avagin@google.com>
In-Reply-To: <20260615193716.1843340-5-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 16:22:30 +0200
X-Gm-Features: AVVi8Cfp4P1wPhdcsdAUklt4x0b6XeMDNT-vbLY_i9rw_19LWNxQ2gprODDaHXY
Message-ID: <CAJqdLrriLqn425jNfLxduVphgnLzgqyoPMKtzST-5doDRNku7g@mail.gmail.com>
Subject: Re: [PATCH 04/10] x86/fpu: Document reasoning of FX-only fallback
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:39 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Add a comment to check_xstate_in_sigframe() to explain reasoning behind
> falling back to the FX-only state when signal frame metadata is
> inconsistent.
>
> The fallback is intended to preserve backward compatibility with legacy
> user-space processes that are not aware of XSAVE states and might only
> fill or copy just the legacy FP state.
>
> This fallback is dangerous as it can trigger silent corruptions of
> user-space state by resetting extended registers if the process was
> using them but the frame metadata was malformed.
>
> XSAVE was introduced 15 years ago, we may need to consider removing this
> fallback entirely or introducing a sysctl to enable/disable it.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  arch/x86/kernel/fpu/signal.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
> index 6a14b528ac7f..85021c5ea649 100644
> --- a/arch/x86/kernel/fpu/signal.c
> +++ b/arch/x86/kernel/fpu/signal.c
> @@ -54,6 +54,14 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *buf_fx,
>         if (likely(magic2 == FP_XSTATE_MAGIC2))
>                 return true;
>  err_setfx:
> +       /*
> +        * The fallback to FX-only state is used to preserve backward
> +        * compatibility with user-space processes that are not aware of xsave
> +        * states.
> +        *
> +        * In all other cases, returning false (to trigger SIGSEGV) is
> +        * preferred to avoid silent user-space state corruption.
> +        */
>         trace_x86_fpu_xstate_check_failed(x86_task_fpu(current));
>
>         /* Set the parameters for fx only state */
> --
> 2.54.0.1189.g8c84645362-goog
>
>
