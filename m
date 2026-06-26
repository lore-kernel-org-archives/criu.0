Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B336A3644A0
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 15:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.41
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782486178; cv=pass; b=b9tf/VtYWYAZxddv6lUPhHlxJOEvXU+7yr7NHmEpsqAK4dldVDJ8+LTvRg53H7ujEdvZoQ5mfFVw5hm6y752th10xarUbOftPNDcCotoPiGUgdF7HkepDXbMtkI5xuPoJX2+SG02s9igwEDrRKjLWbasNrRPrLz7RpUEuQezwM8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782486178; c=relaxed/simple;
	bh=MX6nszjw6FvV+4LbE94KDNBMLJ4n7wXzuduN5214Z0o=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fDEdbH3XzTULSrWA5pbvaxrYo8ibSzfuNl6q7Z1NOLEP9Xg7arGFCcRmLF+t6dk56WU2HRAiUq6XE1pqKMHi+hrcD5Xq7qvlmlj0G6U0VdkE7IjPsMh+N3aIE/wj9XpFiN5DPgM+avs/dOzFhalT6EDPcRl/V8920htSmATsxIg=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=AEVPaniv; arc=pass smtp.client-ip=209.85.218.41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="AEVPaniv"
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c0bce8840b6so105144766b.2
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 08:02:54 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782486173; cv=none;
        d=google.com; s=arc-20260327;
        b=enjA5XE2epicv22GngTMKKYZaYZfQrwnAPOb/jBqF5NvbnEPunrKyd3+Tvgu4sPg5T
         DOTsrZdacD8aqKLYzn1nok06rkaqZr730+dm2ke/xVYjXoJmBlRcpnKpHNElEE7pXvtA
         CFLYhMsGFLB7jsZNmiWPIwYGdRLgspLbIk2+xf0i8lqe97wP1tv3kYJuZ7ELyfIZ8Un7
         PFQH/8AA/sKUV6uB+flnJDVE/C13JuJqnn37BBUE3yfm1MzY13nkLTcYldtC6ZnbFjg5
         yrbCok5TJ/sa4VatsKMgmx8lnZyGJHtzjAjiA9MCHv6XGg227hWLnSsHSZl0IM+XpUhi
         US4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zPpu6zscupvTVQ6lkdl56iPEApjBGdXG6E2wt6zKePQ=;
        fh=SYWHHyeDc5eUSlgeMrHQcljOjoWbb1WnN/gZWHx8vZc=;
        b=DmeMWnE2Q4ESWPSFWyZB77FuYlqyQW36zqctUuynHW8kc+jdiSUJcPPJy0waDA3WHV
         cASrSSvbH4Y4ui52oZOdKh+o+3va78io3PFVzUrTnXkgp7SvCR7R+y7AZBan6wor8gD1
         AR/lEROb/z93mlsmAG+2hi/UoCmc+u3sAJRpH8/PsULf1hn8Zf8TV3YPsgm80ajOB/Jl
         e2OFtA+NTrDrYIk+odeoo3PyMdj5AZh/bowj2gExJ3HuLLVsO76b/HYO9NJoWOMKX2pS
         8tE3Weoobba4Sm7ZhEFo/QFAX2+p7PtZFYvoYrLevV55bVhz4m8tq/8hatpAdUIE5DjR
         Hd1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782486173; x=1783090973; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=zPpu6zscupvTVQ6lkdl56iPEApjBGdXG6E2wt6zKePQ=;
        b=AEVPanivZeVVnwgfCQP3LiwiGZ8IVp56hEd/Mtjgy9aBLz4vJMO7kji2ZaDXErU1xA
         zCs1socVEgON9mUwaC2vPWjyU5Da+kfHYuOCgO7+zVNBz5kSR9QsfOv63KlEiCwlP4o9
         oS4JlFATTc2ssijl72JdkT91vOcGx1qvZoTN8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782486173; x=1783090973;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=zPpu6zscupvTVQ6lkdl56iPEApjBGdXG6E2wt6zKePQ=;
        b=CDIXAfwmidlLL95wyVd5xZM/q1S1xMLcwzQ4/BJbNYGsOFJC7JwWWXJQVgtJA9/QxS
         Mm000DCn/cGlia6ZUzx7Y8I/R6W0FU3gLiBqtDCe5jeInw6YQ9x9Uv9DOBWPPZfVTGft
         bMmzDgKQHhwZTUCa0bFrHBAXd4avFfJ2QWH8JifWWHyPQMCoEFH2mJFzrI2NTyIoUv/p
         XcCYagS4jC2VXMpLrycQXfNepqa6iEcS9RQS3g/fNtDL5jpwQ9dvlY0Ltgb6jhXqooJ6
         q/tecPTvMQ8Mu8eLc7bKhC4eg78Gdn6KFVkCbVVyPzSpKPX0gvUaihWb01wbSm5VSY3q
         Yv2A==
X-Forwarded-Encrypted: i=1; AHgh+RreWh9VRXQCH/JKpm+47xKm7qXmJzcYkrqTxDkurB9bxLrrfLVkNdND4fqcEF7BapBKEmj0@lists.linux.dev
X-Gm-Message-State: AOJu0YwRR5V0wP/RZMDE2HEGZQ161uCu2Z07JE0LC7vY6FnnZpYrpnc5
	X0bj8/xu2MRWV9UnGy+//T5qooL5espcdWjcARpn2wqST+yq7ULBh9KGRGIY2qDB3EvRpsYJQbF
	E4B7MRgtSYP5UNHvoLfNy+5Ao+0q34t/6wKfMkksmUeuHe9eW3s0+cvgX+Hma
X-Gm-Gg: AfdE7clEUAu5JPAiIx4xSzLMdjuhidaDT2nquyxI0OzzlkwFgYYpjCcW09BLRmbYz8Z
	gEnB1D7Cc+t9PM2c+Ic3AKUVDYOVronIAe9ce/Bl3owEsvBpH+liLFiOiJFNd713vPnkn8uBvbL
	5tS5BVDwyiS8/uNCO5fFNUfFMZN46EijIcDFRpH8Fam+rF9ggxE9/PEm+7uQPUvD9wN8C8nGpFG
	lWZW1sdCqVCTS5//w364jrwt11nSbIVij5RjIsPXaXCgJaVBAwC8IR15kPolYhHkxY8Q98yqHoA
	PRo3BnZoD0gKQEqsZlzK7NFa4d9h
X-Received: by 2002:a17:907:3c8e:b0:c0d:b01b:ea96 with SMTP id
 a640c23a62f3a-c1205f0d4ddmr492286166b.43.1782486172347; Fri, 26 Jun 2026
 08:02:52 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-9-avagin@google.com>
In-Reply-To: <20260615193716.1843340-9-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 17:02:40 +0200
X-Gm-Features: AVVi8CemA5WEQ2mligePy3ULMpgX5O-Hzzuhmh6qJcXplQcp6Wk9zAhgP5ZdWuU
Message-ID: <CAJqdLrqR7Bbb-b2HVm6CkgAARDBkBFZiee1dKXkEczhG0DEEGA@mail.gmail.com>
Subject: Re: [PATCH 08/10] selftests/x86: Add a sigframe insufficient
 xstate_size test
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:40 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Extend sigframe_fpu_portability to include an insufficient xstate_size
> check (test_insufficient_xstate_size). Verify that the kernel correctly
> rejects signal frames where the xstate_size is too small for the enabled
> features in the xfeatures mask.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  .../selftests/x86/sigframe_fpu_portability.c  | 68 +++++++++++++++++--
>  1 file changed, 62 insertions(+), 6 deletions(-)
>
> diff --git a/tools/testing/selftests/x86/sigframe_fpu_portability.c b/tools/testing/selftests/x86/sigframe_fpu_portability.c
> index 169548892f92..462219905303 100644
> --- a/tools/testing/selftests/x86/sigframe_fpu_portability.c
> +++ b/tools/testing/selftests/x86/sigframe_fpu_portability.c
> @@ -12,19 +12,24 @@
>  #include <sys/syscall.h>
>  #include <asm/prctl.h>
>  #include <stddef.h>
> +#include <setjmp.h>
>
>  #include "helpers.h"
>  #include "xstate.h"
>
>  /*
> - * This test verifies the FPU portability of the signal frame.
> - * It verifies that the kernel correctly restores the xstate context even
> - * if the frame size has been manually reduced (shrunk), as long as the
> - * FP_XSTATE_MAGIC2 marker is correctly placed.
> + * This test verifies the FPU portability and consistency of the signal frame.
> + *
> + * - test_shrunk_xstate_size:
> + *   Verifies that the kernel restores state from a frame with xstate_size
> + *   shrunk to only include active features.
> + *
> + * - test_insufficient_xstate_size:
> + *   Verifies that the kernel rejects a frame if xstate_size is too small for
> + *   the features enabled in xfeatures.
>   */
>
>  #define SIGFRAME_XSTATE_HDR_OFFSET     512
> -
>  #define XSTATE_SSE_ONLY_SIZE   (SIGFRAME_XSTATE_HDR_OFFSET + XSAVE_HDR_SIZE)
>  #define XFEATURE_MASK_FPSSE    ((1 << XFEATURE_FP) | (1 << XFEATURE_SSE))
>
> @@ -148,15 +153,66 @@ static void test_shrunk_xstate_size(void)
>         clearhandler(SIGUSR1);
>  }
>
> +static sigjmp_buf segv_jmpbuf;
> +
> +static void handle_segv(int sig, siginfo_t *si, void *ucp)
> +{
> +       siglongjmp(segv_jmpbuf, 1);
> +}
> +
> +static void handle_insufficient_xstate_size(int sig, siginfo_t *si, void *ucp)
> +{
> +       ucontext_t *uc = ucp;
> +       void *fp = uc->uc_mcontext.fpregs;
> +       struct _fpx_sw_bytes *sw = get_fpx_sw_bytes(fp);
> +
> +       /* The origin frame contains an AVX state. */
> +       sw->xstate_size = XSTATE_SSE_ONLY_SIZE;
> +
> +       *(uint32_t *)(fp + sw->xstate_size) = FP_XSTATE_MAGIC2;
> +}
> +
> +static void test_insufficient_xstate_size(void)
> +{
> +       uint64_t v[4] = {0, 0, 0, 0};
> +
> +       sig_err_buf[0] = 0;
> +       sethandler(SIGUSR1, handle_insufficient_xstate_size, 0);
> +       sethandler(SIGSEGV, handle_segv, 0);
> +
> +       v[0] = 0x1111111111111111ULL;
> +       v[1] = 0x2222222222222222ULL;
> +       v[2] = 0x3333333333333333ULL;
> +       v[3] = 0x4444444444444444ULL;
> +       write_ymm0(v);
> +
> +       if (sigsetjmp(segv_jmpbuf, 1) == 0) {
> +               raise(SIGUSR1);
> +               sig_print("Inconsistent size was NOT rejected\n");
> +       }
> +
> +       clearhandler(SIGUSR1);
> +       clearhandler(SIGSEGV);
> +
> +       if (sig_err_buf[0])
> +               ksft_test_result_fail("%s\n", sig_err_buf);
> +       else
> +               ksft_test_result_pass("Inconsistent size correctly rejected\n");
> +
> +       clearhandler(SIGUSR1);
> +       clearhandler(SIGSEGV);
> +}
>
>  int main(void)
>  {
>         ksft_print_header();
> -       ksft_set_plan(1);
> +       ksft_set_plan(2);
>
>         check_avx_support();
>
>         test_shrunk_xstate_size();
> +       test_insufficient_xstate_size();
> +
>         ksft_finished();
>         return 0;
>  }
> --
> 2.54.0.1189.g8c84645362-goog
>
>
