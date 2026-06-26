Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B7C3750D6
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 14:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.44
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782484766; cv=pass; b=KwJhCx+RsjrRJskh6jShbHqxBMC+sH479Fg2kMLg5+AGBdwHq53eTA1Z2SEgaB/H7e45TjSMJ+xoVVnPyCNNQDs/oJRdw1oK42bl9vks3h8yVukqmVXOvQ5OeLptAxAy+Mg/7tyxDh+pRVZqjJb7BMb1PKeSzbg48fgVBvfHQ+A=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782484766; c=relaxed/simple;
	bh=TUkNqmGwKwANVEHj90ff8ORg4PEJmT1inGZiQM89Qk0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=nH+k94mBZ2YclaE6M+IF6y64T4VAHQPAaTU8Mrk7UFTBTpT5JF6vShh5hl6RUYcRxCFLb/CdKNEyoCE/FXYMesi5oQgx69GmmCvF++BI0bvPFthpnmjuJ/rHCGoPUTAHhXa24fgnzvlgeGVwqgq6CLGJHiykxmw6r8cI5ix6m9Q=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=dAxR7A7x; arc=pass smtp.client-ip=209.85.218.44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="dAxR7A7x"
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-bebb72b845aso172623066b.3
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 07:39:24 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782484763; cv=none;
        d=google.com; s=arc-20260327;
        b=kEBMGSTkFKzoHU+YWAols/wmh0Ilu3814JkPPd6freDjgUCTy8cG4Ua6Jgr5AAiArj
         0O3L11XX+5dXjEiBimGGxkf2kRL1ZBD6QCDakgcvb8S65iIc4DX3erTyfiJgUT/kzu9u
         JFVzElwcLyFIMEaG87a4MhQOHhvcaACKaoXcV2Rbgtan0mCmyEkRzUfg3+OHc+pohYSx
         Sm+3QI6f6mf1bjCdXd+m/lJClSwwNvOwjFWPHcnT7+EextM7p4jILE/7f3Xe6OHgNOZK
         x9lnHmIyxPfDuFswgG5T1je1L2XgwaLwx9Y3M4xVwl0diR1W71thzdDn7MKmTMhlVRmJ
         jxDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ucsk+rnIc8b+TtaG3ua/XlY8OEqH7mw1UEgQCD592bw=;
        fh=W+t3giL4+WgoEjrrQTwrxHU3NdddamEYiZJKQmJgERI=;
        b=G81KR5qjvEAS07cU18tLWRSlfdjMZcnpAzHBJFLsLOa+9LsfaRWNPhjlCYHO2UMYkn
         zIqcvSYg18qRtMcrx9Lr7uNCOWezkINyjP9k9ks8ozhRvjWAG266YzLT3ZM8G/NxcPoO
         IBi3mn3Sl5MTK/3tEUkUenW5/T9u8MTsPOQAf7yTKUR4p388fe+2dtujZo1w7wZA7Vyr
         cVhPaPLcD1/gs3CsiKRexXeE9mWbx0NWnnIDKruzbGsVtGb3/lMfNbiaFc51+UDVLol4
         MG6o2Gd8gIn77RyNUAfKkzvCK5dmGr5qiBYF6BPQopkJu15V21Vo03p1R46cnSCoWWvb
         mmCA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782484763; x=1783089563; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=ucsk+rnIc8b+TtaG3ua/XlY8OEqH7mw1UEgQCD592bw=;
        b=dAxR7A7xOfbiwoZGa3yPkjGJQJxuxaI+dyBUXa10YJ0+KP2wz0kpFx8hQPrxelmum7
         oKBt1ZSstNtPJFW0/LhR4ca+3UZbXDzz0Qw9ev/DgYkwDfa49YeQkhoVPciLm+jcqtYG
         5j6UCsLxf1f1g5+8DAPT+7RD4CH7EhxSaIETc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782484763; x=1783089563;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=ucsk+rnIc8b+TtaG3ua/XlY8OEqH7mw1UEgQCD592bw=;
        b=iDNneIJQuZm1CCREcHwnvBq19bQyRMUcyAkc3MyKIAm6JuBLbVsFbju8+jZUPdFgdB
         ZJirP/kx09jfpsXHtxOtMyPO/PHOyFFjbXT03qf8cS8UQNVuNywvueqqLrLjbs+dO/5v
         VWeTXG1yCaiBlkuDveR48XbloMoGMt0yvf+gFOcVz4OGk0u/kU3hOaq/dJgHh7Y3GPWL
         I4lWy6b7UJmoJ/urOJcNql23sMDvNsNe6YXvebjaBH/hN0bnCS/IW/EqRYYr4G8CnM1X
         ok2H/3Y08EbUcs2XZN3v4u6Qz3TDIUxa7EEEfvQY1KG4vMaHRhNVj+sSEZHvNRmP0z4T
         i3qQ==
X-Forwarded-Encrypted: i=1; AHgh+Rrd2B9mP/oXQwKS80TfiwKY3DXkSgG9Zdu8/e2Ng1qnVd20oGTNWftt/pDMzSnJhYEl10hl@lists.linux.dev
X-Gm-Message-State: AOJu0Yw51TUOHwp6XlRjwjwuBv+flGBxVmnXT5VR6SQbBmxaxHLQnTq+
	aBqrAjtlnKLVVycJenGGUQgr38W79b8Vwq+a7MRSZs9qbXgH+sDPl9mvLqUCs3IOtiKfWvSgdDf
	twHecngn7QfPo6RPV0MBpoixV91HJOq7MyMX/CT17GQ==
X-Gm-Gg: AfdE7clPtO2A7S+y+t7ibc5Us8L5tO8x3LiQ9SGRDDeLWIEI5TzIpzUntNEthGObz8/
	IugogeJg31IgbT0ZpyS/fYQpKADPQRy/Kf8LKlwev0XOF6p9r9iWth6Pyo2CUkTpssgoh+f4U0P
	/318SFYBW+e9wrtYQ0Fz1mMCZAk5rHRpwRHl57VmcC0CUVHR6OJY7N5/rWenaRIaP7MK0BZl37A
	rQjz5LpJ7HZ0oDO/jh8KroxbLNa7vTPl9fFYEmrLwe3XBETP0N6NwzHZHD9FcUbAOjLI1rhCExK
	LqOgk363FWHpSNw2nWnGdEDmcgKi
X-Received: by 2002:a17:907:9617:b0:c0f:beeb:dbd8 with SMTP id
 a640c23a62f3a-c1205eadd68mr478704166b.27.1782484763029; Fri, 26 Jun 2026
 07:39:23 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-7-avagin@google.com>
In-Reply-To: <20260615193716.1843340-7-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 16:39:10 +0200
X-Gm-Features: AVVi8CfcjCiKY9-36YDIUZTzBBaAcQltso5SKmTOwZdufjhGUQvLwFMP_ui42-g
Message-ID: <CAJqdLronSB4rWmxaaeEFgU4EaGu8HzoxW1UOp6bX31axuijHdw@mail.gmail.com>
Subject: Re: [PATCH 06/10] selftests/x86: Add a test for signal frame FPU portability
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:40 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Add a new selftest tools/testing/selftests/x86/sigframe_fpu_portability.c
> that verifies that the kernel correctly restores the xstate context even
> if the frame size has been manually reduced, as long as the
> FP_XSTATE_MAGIC2 marker is correctly placed at the end of the specified
> xstate_size.
>
> This test simulates a scenario where a signal frame is created on a
> system with fewer xstate features and restored on a system with more
> features.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  tools/testing/selftests/x86/Makefile          |   5 +-
>  .../selftests/x86/sigframe_fpu_portability.c  | 162 ++++++++++++++++++
>  tools/testing/selftests/x86/xstate.c          |   5 -
>  tools/testing/selftests/x86/xstate.h          |  12 ++
>  4 files changed, 178 insertions(+), 6 deletions(-)
>  create mode 100644 tools/testing/selftests/x86/sigframe_fpu_portability.c
>
> diff --git a/tools/testing/selftests/x86/Makefile b/tools/testing/selftests/x86/Makefile
> index 434065215d12..72071deda978 100644
> --- a/tools/testing/selftests/x86/Makefile
> +++ b/tools/testing/selftests/x86/Makefile
> @@ -19,7 +19,8 @@ TARGETS_C_32BIT_ONLY := entry_from_vm86 test_syscall_vdso unwind_vdso \
>                         test_FCMOV test_FCOMI test_FISTTP \
>                         vdso_restorer
>  TARGETS_C_64BIT_ONLY := fsgsbase sysret_rip syscall_numbering \
> -                       corrupt_xstate_header amx lam test_shadow_stack avx apx
> +                       corrupt_xstate_header amx lam test_shadow_stack avx apx \
> +                       sigframe_fpu_portability
>  # Some selftests require 32bit support enabled also on 64bit systems
>  TARGETS_C_32BIT_NEEDED := ldt_gdt ptrace_syscall
>
> @@ -138,3 +139,5 @@ $(OUTPUT)/avx_64: CFLAGS += -mno-avx -mno-avx512f
>  $(OUTPUT)/amx_64: EXTRA_FILES += xstate.c
>  $(OUTPUT)/avx_64: EXTRA_FILES += xstate.c
>  $(OUTPUT)/apx_64: EXTRA_FILES += xstate.c
> +
> +$(OUTPUT)/sigframe_fpu_portability_64: CFLAGS += -mno-avx -mno-avx512f
> diff --git a/tools/testing/selftests/x86/sigframe_fpu_portability.c b/tools/testing/selftests/x86/sigframe_fpu_portability.c
> new file mode 100644
> index 000000000000..169548892f92
> --- /dev/null
> +++ b/tools/testing/selftests/x86/sigframe_fpu_portability.c
> @@ -0,0 +1,162 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#define _GNU_SOURCE
> +#include <stdio.h>
> +#include <signal.h>
> +#include <string.h>
> +#include <sys/ucontext.h>
> +#include <stdlib.h>
> +#include <stdint.h>
> +#include <stdbool.h>
> +#include <cpuid.h>
> +#include <unistd.h>
> +#include <sys/syscall.h>
> +#include <asm/prctl.h>
> +#include <stddef.h>
> +
> +#include "helpers.h"
> +#include "xstate.h"
> +
> +/*
> + * This test verifies the FPU portability of the signal frame.
> + * It verifies that the kernel correctly restores the xstate context even
> + * if the frame size has been manually reduced (shrunk), as long as the
> + * FP_XSTATE_MAGIC2 marker is correctly placed.
> + */
> +
> +#define SIGFRAME_XSTATE_HDR_OFFSET     512
> +
> +#define XSTATE_SSE_ONLY_SIZE   (SIGFRAME_XSTATE_HDR_OFFSET + XSAVE_HDR_SIZE)
> +#define XFEATURE_MASK_FPSSE    ((1 << XFEATURE_FP) | (1 << XFEATURE_SSE))
> +
> +static uint32_t ymm_offset;
> +static uint32_t xstate_size_ymm;
> +
> +/*
> + * Avoid using printf() in signal handlers as it is not
> + * async-signal-safe.
> + */
> +#define SIGNAL_BUF_LEN 1024
> +static char sig_err_buf[SIGNAL_BUF_LEN];
> +
> +static void sig_print(const char *msg)
> +{
> +       int left = SIGNAL_BUF_LEN - strlen(sig_err_buf) - 1;
> +
> +       strncat(sig_err_buf, msg, left);
> +}
> +
> +static void check_avx_support(void)
> +{
> +       struct xstate_info xstate;
> +       unsigned long features;
> +       long rc;
> +
> +       /*
> +        * Check if the kernel supports AVX (XFEATURE_YMM).
> +        * This also confirms that the OS has enabled XSAVE.
> +        */
> +       rc = syscall(SYS_arch_prctl, ARCH_GET_XCOMP_SUPP, &features);
> +       if (rc != 0)
> +               ksft_exit_skip("ARCH_GET_XCOMP_SUPP not supported\n");
> +
> +       if (!(features & (1 << XFEATURE_YMM)))
> +               ksft_exit_skip("AVX not supported by kernel/hardware\n");
> +
> +       xstate = get_xstate_info(XFEATURE_YMM);
> +       if (!xstate.size)
> +               ksft_exit_skip("AVX not supported by hardware\n");
> +
> +       ymm_offset = xstate.xbuf_offset;
> +       xstate_size_ymm = xstate.xbuf_offset + xstate.size;
> +}
> +
> +#define TEST_YMMH_VAL (0x5656565656565656UL)
> +
> +__attribute__((target("avx")))
> +static void read_ymm0(uint64_t *v)
> +{
> +       asm volatile ("vmovdqu %%ymm0, %0" : "=m"  (*(char (*)[32])v));
> +}
> +
> +__attribute__((target("avx")))
> +static void write_ymm0(uint64_t *v)
> +{
> +       asm volatile ("vmovdqu %0, %%ymm0" : : "m"  (*(char (*)[32])v));
> +}
> +
> +static void handle_shrunk_xstate_size(int sig, siginfo_t *si, void *ucp)
> +{
> +       ucontext_t *uc = ucp;
> +       void *fp = uc->uc_mcontext.fpregs;
> +       struct _fpx_sw_bytes *sw = get_fpx_sw_bytes(fp);
> +       struct xsave_buffer *xbuf;
> +       uint64_t xfeatures, *ymmh_p;
> +
> +       if (sw->magic1 != FP_XSTATE_MAGIC1) {
> +               sig_print("magic1 is not valid\n");
> +               return;
> +       }
> +
> +       xbuf = (struct xsave_buffer *)fp;
> +
> +       /* Shrink the frame to just YMM size */
> +       sw->xstate_size = xstate_size_ymm;
> +
> +       xfeatures = get_xstatebv(xbuf);
> +       xfeatures &= XFEATURE_MASK_FPSSE | (1 << XFEATURE_YMM);
> +       set_xstatebv(xbuf, xfeatures);
> +       /* Also update sw->xfeatures as the kernel relies on it */
> +       set_fpx_sw_bytes_features(fp, xfeatures);
> +
> +       *(uint32_t *)(fp + sw->xstate_size) = FP_XSTATE_MAGIC2;
> +
> +       ymmh_p = (uint64_t *)(fp + ymm_offset);
> +       ymmh_p[0] = TEST_YMMH_VAL;
> +       ymmh_p[1] = TEST_YMMH_VAL+1;
> +
> +       /* clear everything after MAGIC2. */
> +       if (sw->xstate_size + 4 < sw->extended_size)
> +               memset(fp + sw->xstate_size + 4, 0, sw->extended_size - sw->xstate_size - 4);
> +}
> +
> +static void test_shrunk_xstate_size(void)
> +{
> +       uint64_t v[4] = {0, 0, 0, 0};
> +
> +       sig_err_buf[0] = 0;
> +       sethandler(SIGUSR1, handle_shrunk_xstate_size, 0);
> +
> +       v[0] = 0x1111111111111111ULL;
> +       v[1] = 0x2222222222222222ULL;
> +       v[2] = 0x3333333333333333ULL;
> +       v[3] = 0x4444444444444444ULL;
> +       write_ymm0(v);
> +
> +       raise(SIGUSR1);
> +       v[0] = v[1] = v[2] = v[3] = 0;
> +       read_ymm0(v);
> +
> +       if (sig_err_buf[0])
> +               ksft_test_result_fail("%s\n", sig_err_buf);
> +       else if (v[2] == TEST_YMMH_VAL && v[3] == (TEST_YMMH_VAL + 1))
> +               ksft_test_result_pass("YMM state restored correctly from shrunk frame\n");
> +       else
> +               ksft_test_result_fail(
> +                               "Got upper bits: 0x%lx 0x%lx (expected %lx %lx)\n",
> +                              v[2], v[3], TEST_YMMH_VAL, TEST_YMMH_VAL + 1);
> +
> +       clearhandler(SIGUSR1);
> +}
> +
> +
> +int main(void)
> +{
> +       ksft_print_header();
> +       ksft_set_plan(1);
> +
> +       check_avx_support();
> +
> +       test_shrunk_xstate_size();
> +       ksft_finished();
> +       return 0;
> +}
> diff --git a/tools/testing/selftests/x86/xstate.c b/tools/testing/selftests/x86/xstate.c
> index 97fe4bd8bc77..40062b28c001 100644
> --- a/tools/testing/selftests/x86/xstate.c
> +++ b/tools/testing/selftests/x86/xstate.c
> @@ -42,11 +42,6 @@ static inline uint64_t xgetbv(uint32_t index)
>         return eax + ((uint64_t)edx << 32);
>  }
>
> -static inline uint64_t get_xstatebv(struct xsave_buffer *xbuf)
> -{
> -       return *(uint64_t *)(&xbuf->header);
> -}
> -
>  static struct xstate_info xstate;
>
>  struct futex_info {
> diff --git a/tools/testing/selftests/x86/xstate.h b/tools/testing/selftests/x86/xstate.h
> index 6ee816e7625a..c531667b66ad 100644
> --- a/tools/testing/selftests/x86/xstate.h
> +++ b/tools/testing/selftests/x86/xstate.h
> @@ -3,6 +3,8 @@
>  #define __SELFTESTS_X86_XSTATE_H
>
>  #include <stdint.h>
> +#include <stdlib.h>
> +#include <string.h>
>
>  #include "kselftest.h"
>
> @@ -160,6 +162,11 @@ static inline void set_xstatebv(struct xsave_buffer *xbuf, uint64_t bv)
>         *(uint64_t *)(&xbuf->header) = bv;
>  }
>
> +static inline uint64_t get_xstatebv(struct xsave_buffer *xbuf)
> +{
> +       return *(uint64_t *)(&xbuf->header);
> +}
> +
>  /* See 'struct _fpx_sw_bytes' at sigcontext.h */
>  #define SW_BYTES_OFFSET                464
>  /* N.B. The struct's field name varies so read from the offset. */
> @@ -175,6 +182,11 @@ static inline uint64_t get_fpx_sw_bytes_features(void *buffer)
>         return *(uint64_t *)(buffer + SW_BYTES_BV_OFFSET);
>  }
>
> +static inline void set_fpx_sw_bytes_features(void *buffer, uint64_t features)
> +{
> +       *(uint64_t *)(buffer + SW_BYTES_BV_OFFSET) = features;
> +}
> +
>  static inline void set_rand_data(struct xstate_info *xstate, struct xsave_buffer *xbuf)
>  {
>         int *ptr = (int *)&xbuf->bytes[xstate->xbuf_offset];
> --
> 2.54.0.1189.g8c84645362-goog
>
>
