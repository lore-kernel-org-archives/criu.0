Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8B43EA949
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 14:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.208.48
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782484366; cv=pass; b=Imqfchk3l7tKMfmvPdMJFtto95BbivA0MHiAtzaV4l344lVDuMsDJuQfDSGTZOOsMOHBzA2cUxaUZZU2HM8qyLitLDgXI9K3e2BYMy/n1AZAhkUGQ0w/RljE1CSmUS8lZ9jSK48ZwWtRxfOxO7OZJEEcmF54QnbI83Q4UGDxOTc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782484366; c=relaxed/simple;
	bh=K9nak2bJG/7KrGwLVO8VN8NlsS1XegFuBTy9ISqTeig=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=lKWQjXCyCV+c/ddgABzndS9jc/ANbeR4lQdlbIF3IBFOrzkHvG9YG6YHZ43dunxSNTAHsa7aSnkegLl1gJmDVu/kjPJmpFxAOUdHFFKyL8K3In9rZJsI+3VaQiZp/IYGRVB/WJ/e4kt7DLlXqAdAbIYfGQwWEIKFj7xgKF0GKFQ=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=VvrYbR4W; arc=pass smtp.client-ip=209.85.208.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="VvrYbR4W"
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-697ebe536b6so1631993a12.1
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 07:32:44 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782484364; cv=none;
        d=google.com; s=arc-20260327;
        b=dHw1ZKdTcdLRw/1JulRWWB/3avH8+9/WHTN/457iaSIMfuKgPPyaEFZ9lWQiT+rYho
         DBwAZlvoWICr7Nlvqwjwsu4Nhfj76YdCGFgtZ4Hj7hRFJRnbvftYSd+Y/AGHgD5T47so
         O1icQWM0kwbz+iuSTTx8YJ1HhG4O+e0CbAdfwfvd+Aoh4jbg4/sXc2L3kqNRXziXt0XR
         UBAb8noXfY9adkOl5ZDkI38KN97+Oa3CVvRcVC9fHftfeGfaufPROH8EBnLo/uHdKjYk
         hUoMks3FtfRol2ROzqD3hPgFPYKUhcaausz+5KAh85lMiwEnMtZYBQ1/ZRCI4ZzxBCTh
         1JMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fCqB70bIROTGwLL6jOXL0Sfsa8dAPazcpGjVF/lvBno=;
        fh=EMdPO5YyfevmmRVZPQ8meers2FJ+SenhWgo4Xf4ah9A=;
        b=i5QVr3op4Yf95PCcoe+ekFLJ5gFQqsqN0m7qYCxDScVMsNzD4aeGzCwccbFKNuTlb5
         HEgo0Yzr0OKtOpaHMMkP7T0vaR076NuOJ2/rDTIL6oid0tbE+ITVRuuM8xPnPgzpreMQ
         rQq3iLne2fu4j3jqUrE+PqMKVyCZ8rrKts6gkgH82S5gJ4XRXSDgQT47c8niHv7HGjfl
         5dmvLcR8twCMdEl//eLYXjwvYHlKxNV2JPziBE2DG0zZ0M+Sb38oKOhjiITssfzdKsdk
         vNx0C+fZOwph+OolNB6sN3k5gBic6DQeLZc8HCZx5VRk+V09hbWdtRKWxZBONanjqeJd
         Shhw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782484364; x=1783089164; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=fCqB70bIROTGwLL6jOXL0Sfsa8dAPazcpGjVF/lvBno=;
        b=VvrYbR4W5yFdnKiVHUQ5Exh8wT61YS8FF72E2WJ8vyErguNh136w810+Too4bDh3Tf
         9HiBeRUiLabLpuPX1AlZ+HHkbpPFY1CziNL0bWEgyc/5fx3XOj9pUja34eiZPlYIzJ7X
         ICBV5XfHhmMp+D6jbM71znjjA2fFZJbuy1Vk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782484364; x=1783089164;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=fCqB70bIROTGwLL6jOXL0Sfsa8dAPazcpGjVF/lvBno=;
        b=Xr2t3DN6y+RBTcacTn3wrYGLSwWPctV/4VT0scnzXkGPh7+WYkIAqVXpCVg5XqRsmM
         N02b/U6E2NckwqB5CDll2CPj0mVb7irMxvieEpfcGJLDa75PHg8hmc5VKCADDaNMBlrW
         4lEMkLM8ESRrD15BzLHquaIlMAa8BgRGLOwI862OEm5esqXRybp+Y6OIDMIrWiTNij5E
         LAQIMiIUyohV7WYkNSMoS6WWWxPXWD2hI/sW9YE3Rmpvt+2ARZqzZcWplCuGkD1UAGCD
         s8PgoLCsijDE0+D1/obptUviByIo/t4gwLkNygTKy+ds49OuJokw5kkl8k1UQCCVdG1a
         Iatg==
X-Forwarded-Encrypted: i=1; AHgh+RqKXbPMhZ/+AsudXusAzT8+6gua0FQRTQpkeB1o9r1NXJ8/Ie/CE0CGU41sivUomdcz8jtB@lists.linux.dev
X-Gm-Message-State: AOJu0Yzxo6CNp0uSN5FH4Po8eetoHEyycwGUvpu4sSGvenLJDKPaL5WD
	FlOPfl8r0SfH9G+JTCAWZtMfZ2c/vT8E5NsNLyWI4I9a8p2P6pOFpkcSl+c5MOcFBNfp6WazgWs
	k34fIHuvdXqB9iDUljpvQgv4qtx7TFYOTn6k2LN4uKg==
X-Gm-Gg: AfdE7cn/x3Bk514UtNYuZQ4VVxk3C4FH4fNiNO45d6Yu0TMeNkGwJRDyD/LCgxRsbbS
	tYwuMEwMKWpwezEPOQp5oxGnqJJQmyCZ4DsOnCCByPPRN424AzOQgpoczT9Bc8wnLE4mP588HH0
	LK0OHQ8MOPytc9J+zXT0hf3L4pUWi260zMZwyGMHtxqOlGa4DIh72g4fXTpzX3yr4/hIgeXmIpm
	27r2gmOc6FnrLUNY7HadFpk6Y/3NhIp49dgRafu1qOqM6+vs0opDZBlsvQVGDYWAQfqy/Sabql3
	cipXxgq0X55BobiiUczYs+2CdCDU
X-Received: by 2002:a17:907:786:b0:bc6:14b3:e835 with SMTP id
 a640c23a62f3a-c12335eee34mr53729966b.32.1782484363467; Fri, 26 Jun 2026
 07:32:43 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-6-avagin@google.com>
In-Reply-To: <20260615193716.1843340-6-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 16:32:31 +0200
X-Gm-Features: AVVi8Cen1L6YpdcUDNlBhxOD04MpXAQVQlImjgCNDJULMcC_ZUvm1ioGxJ8Fb_w
Message-ID: <CAJqdLrrLmg1ROanhzR9F_PcGixvR_9WL8xzF98vh+dT7vr5xHw@mail.gmail.com>
Subject: Re: [PATCH 05/10] x86/fpu: Fix potential underflow in xstate_calculate_size()
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:39 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> xstate_calculate_size() calculates the size required for a given set of
> xfeatures. It determines the topmost feature by finding the most
> significant bit in xfeatures using fls64(xfeatures) - 1.
>
> If xfeatures is 0, fls64(0) returns 0, and topmost becomes -1.
> Previously, topmost was unsigned int, so -1 underflowed to UINT_MAX.
> This caused the subsequent check `topmost <= XFEATURE_SSE` to fail, and
> the code proceeded to access xstate arrays using topmost (UINT_MAX) as
> an index, leading to an out-of-bounds access.
>
> Fix this by checking if xfeatures only contains legacy features (FP/SSE)
> or is empty (xfeatures <= XFEATURE_MASK_FPSSE) before calculating
> topmost.
>
> Fixes: d6d6d50f1e80 ("x86/fpu/xstate: Consolidate size calculations")
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  arch/x86/kernel/fpu/xstate.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
> index a7b6524a9dea..ed39d7051d0d 100644
> --- a/arch/x86/kernel/fpu/xstate.c
> +++ b/arch/x86/kernel/fpu/xstate.c
> @@ -589,12 +589,13 @@ static bool __init check_xstate_against_struct(int nr)
>
>  static unsigned int xstate_calculate_size(u64 xfeatures, bool compacted)
>  {
> -       unsigned int topmost = fls64(xfeatures) -  1;
> -       unsigned int offset, i;
> +       unsigned int topmost, offset, i;
>
> -       if (topmost <= XFEATURE_SSE)
> +       if (xfeatures <= XFEATURE_MASK_FPSSE)
>                 return sizeof(struct xregs_state);
>
> +       topmost = fls64(xfeatures) -  1;
> +
>         if (compacted) {
>                 offset = xfeature_get_offset(xfeatures, topmost);
>         } else {
> --
> 2.54.0.1189.g8c84645362-goog
>
>
