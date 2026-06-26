Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6D237AA79
	for <criu@lists.linux.dev>; Fri, 26 Jun 2026 15:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.218.45
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782486760; cv=pass; b=pcS+ysV9kup1S6aDHUOxehIpXGVkevkYtyUCgrTpSovHUODypQG18ng2ZmuI9iAPOOGCZDUFhfa7VOP3MnY3gn+QYm6IyhtpiuDoCmpSHseaznHymI3Zgj324NzHg4iDUC4SHyEwh+Oo4e3Aa7xH69RJXeMecVpo/bcY+upxwSU=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782486760; c=relaxed/simple;
	bh=k2vmZ0OEt/7Gt5nc7w6Y1rasndwYh5edDavmz7GR7ss=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=SvFUpCH4qC4FuEyRLiEN1JrctEYnNXSSa/1rtDe5had35U2xN89qRD92rHTZyIKCKMy7mW3Qdbsu50uU/LDm7ox2XxJxA4FTnk3wyVJxDxEOnWOWtuj4SAnYkocmcyfqOtuykkG+l55A5s/nCofWYIJATByG64x14HhO8+Q42VU=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=c4yKy/n+; arc=pass smtp.client-ip=209.85.218.45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="c4yKy/n+"
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c11ff0c5e43so112694666b.0
        for <criu@lists.linux.dev>; Fri, 26 Jun 2026 08:12:31 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782486750; cv=none;
        d=google.com; s=arc-20260327;
        b=bnFnulFDAN1Q8rW/m0HWoKg/yZ693w+YezCHJ7Ad3Yv3rdBmC0nzmjttQtAjJyuS1A
         ODm5GqtUYXk3mYWXNFxpk7jCUz5Gbil8ntsYIiDn1P2igW/AeVZLpm37+IxhHTmq+gJG
         lFixiAPTdOestTQ+ypyUuf+G41g15/Jgyww4M8Qy0D191XoM78JcToypizkiPz6oKIjR
         xltjny0LFitKJdc50E4USv8NIjAH4575COaZ9LHCkjDkwR1z7SySO8h2kbSlv7HSIu76
         Pb36LJBgnrPByllIaFjeSVrGjonk4QN/UWcp1UGYVklhPGgQYjy01RbZPv/Vj/gwYf2n
         RvwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WfaZyIOP8/tGvqgwplS/0GtGmLbsFN2SgdJgOTIuKWc=;
        fh=nLO9Y5QCMUL23mZ+BF8IpWfFU4Siu4e6VjBHFiMA/sU=;
        b=WIWzDQ2yFIrYcRbQdaw+AglvOlrn9YMNgkDQY7WNWTdoESiJ6xuOBuqrsBb+q+Xu/Y
         A3GQPjXOh8/G/NGDCz9phRfuumis9ubN7N3p9j8X9wreCDXo13HNH0PKXQrxUSw8ctAS
         hKYaRH5F70FTnZIPRv9u/qebiw6s41wgHGfDas3lkssz/X7ZlqMm1U0WS9PG0CYBCnaK
         fyuRz/eFag0fGJCel7hlfpA8A2CAKPM9sIVxnvg+yN31IDIR+9KK5V6VWDV0MutUk7LG
         njKxGXi+MnxrBiMz4GUBQqdN7aFA8w5YdHvCRAOTGZx3KltlR9Uj8Uoc168TJUoyRWie
         ptSA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1782486750; x=1783091550; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=WfaZyIOP8/tGvqgwplS/0GtGmLbsFN2SgdJgOTIuKWc=;
        b=c4yKy/n+FI6hjgrhTqqWN2IuXpMwcMkQFjCM/WXYatQqDyQkvtgvKQxcA0XbMz3unK
         wz+EcMQwrKOKu/PGmdqVLNHYBTcG4McDp/2A4Yx4v2gnTpmmedltt4XqayTK8U5xeAJs
         LldZx4UT7i+Ps97+oSkYGMT5FvGsIIKDo3KXo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782486750; x=1783091550;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=WfaZyIOP8/tGvqgwplS/0GtGmLbsFN2SgdJgOTIuKWc=;
        b=Tcnwd6+nJwM7pE+Hjwe/EFCLppd3zS/ZZh4sN8FSjV9IxL1mDFJSdMf5vPNLJGn5wJ
         J2VcsvkupiI8EI3BVZgZPronHkC3eGU0TfYqZCAFVRY+fzNakbAbFaKgg2mZXFKi+Qjx
         zkvQZZPTG/5R7W4aiZ4NQ/xI13JqjUnFU3IEplmwYwemYkcfnyAbF6HvnsW8Y0VeoIKk
         IeU3WQkw64xRjB62R9Rbv9rEMdt/KccuzDI9Pt2S4VsqD164r4MtjAWGIlX0diYmRieD
         p2VtWNu+8njFazLkRPglDOvufji8PEAMFuHp+40AkDq2h1IXVmu6wbjAtwijmo5CSyXr
         CkOg==
X-Forwarded-Encrypted: i=1; AFNElJ+3RI3QgKM+1USfV0Gc62yYGt3wJgV9dg9uZM2dZiwQsbegUdRA9T8geNV7fIybuT7fM6Ut@lists.linux.dev
X-Gm-Message-State: AOJu0YxpmYJI8chwzSlyZA4wPD8iV5Alel9yzw9Dkt3vhWhiGIWfqq5M
	I4U3PtAlWCdAsM0BzQjZm6ZOgAMIvHe3eQYeE3xkJSplGfLVnz/mpMN3uwC7wzg3/Y5E2CgFIYw
	qiSOMmPQ3zK0rhN+Dm3NwQNY2dk24aHjM9lPpwf/lNg==
X-Gm-Gg: AfdE7cnpIsOglTnYGepmXl7UWzT1BtShfN9X3IH/rY/uV1o8jXjait/h5RcJ50/vztz
	fy1bI8XYcJG2QO9uuoYLrlf9kRpQ1z1fCHKHNiBEYfB7CfveuTjipKL1GvVBy5bCAfRGezCIjEd
	nRcmlI3A97clpDDfCgb9vswk9kKAySf9MC08BqaVUsWlDDMCVSLXHT5CwlhD6p4oTvlVU/0HlAZ
	X3kTJXpKIYGtO2nEo9tX97zdKW+boa/dKu8wkZejuQHJFSUTsmhFYbW0w/qjooWEdZkSZHEIJJF
	wJnRZuTmp9jKBOWwqjnmhBPzlu5z
X-Received: by 2002:a17:907:1c0c:b0:c12:2375:c077 with SMTP id
 a640c23a62f3a-c122375ce77mr215070466b.42.1782486749815; Fri, 26 Jun 2026
 08:12:29 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-11-avagin@google.com>
In-Reply-To: <20260615193716.1843340-11-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Fri, 26 Jun 2026 17:12:18 +0200
X-Gm-Features: AVVi8CdWvSM5O-3OhggeLKF3s4e0eIk3__BIEOZJ6OoRMpD8ouvgaAHkqhgkvvc
Message-ID: <CAJqdLrrWTyeyCVChomhYTx4=Bo7tO-cWV-7npnLBoWAO2gZ_UQ@mail.gmail.com>
Subject: Re: [PATCH 10/10] selftests/x86: Check restoring FPU state with
 larger xstate_size
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 15. Juni 2026 um 21:42 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Add two new test cases to sigframe_fpu_portability.c:
>
> The first test case (test_larger_xstate_size) verifies that the kernel
> can restore FPU state from a signal frame that has xstate_size larger
> than the current task's fpstate->user_size, but the buffer doesn't
> contain states of any unsupported features. This test case emulates a
> case when a process is migrated from a newer cpu to an older cpu, but
> the process doesn't use any unsupported features.
>
> The second test case (test_unsupported_xfeatures) verifies that the
> kernel correctly rejects restoring FPU state from a signal frame if it
> contains states of any unsupported features.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  .../selftests/x86/sigframe_fpu_portability.c  | 129 +++++++++++++++++-
>  1 file changed, 128 insertions(+), 1 deletion(-)
>
> diff --git a/tools/testing/selftests/x86/sigframe_fpu_portability.c b/tools/testing/selftests/x86/sigframe_fpu_portability.c
> index 462219905303..b349efcf05c3 100644
> --- a/tools/testing/selftests/x86/sigframe_fpu_portability.c
> +++ b/tools/testing/selftests/x86/sigframe_fpu_portability.c
> @@ -27,6 +27,14 @@
>   * - test_insufficient_xstate_size:
>   *   Verifies that the kernel rejects a frame if xstate_size is too small for
>   *   the features enabled in xfeatures.
> + *
> + * - test_larger_xstate_size:
> + *   Verifies that the kernel restores state from a frame with xstate_size
> + *   larger than the current task's size, if no unsupported features are active.
> + *
> + * - test_unsupported_xfeatures:
> + *   Verifies that the kernel rejects a frame if it contains unsupported
> + *   features in the xsave header.
>   */
>
>  #define SIGFRAME_XSTATE_HDR_OFFSET     512
> @@ -203,15 +211,134 @@ static void test_insufficient_xstate_size(void)
>         clearhandler(SIGSEGV);
>  }
>
> +static char fpu_buffer[8192] __attribute__((aligned(64)));
> +#define UNSUPPORTED_XFEATURE (1ULL<<62)
> +
> +static void __handle_larger_xstate_size(int sig, siginfo_t *si, void *ucp, bool mod_xhdr)
> +{
> +       ucontext_t *uc = ucp;
> +       void *fp = uc->uc_mcontext.fpregs;
> +       struct _fpx_sw_bytes *sw = get_fpx_sw_bytes(fp);
> +       size_t copy_size;
> +       uint64_t *ymmh_p, xfeatures;
> +       struct xsave_buffer *xbuf;
> +
> +       if (sw->magic1 != FP_XSTATE_MAGIC1) {
> +               sig_print("magic1 is not valid\n");
> +               return;
> +       }
> +
> +       copy_size = sw->xstate_size;
> +       if (copy_size > sizeof(fpu_buffer)) {
> +               sig_print("fpu_buffer is too small\n");
> +               return;
> +       }
> +
> +       memset(fpu_buffer, 0, sizeof(fpu_buffer));
> +       memcpy(fpu_buffer, fp, copy_size);
> +
> +       xbuf = (struct xsave_buffer *)fpu_buffer;
> +       sw = get_fpx_sw_bytes(fpu_buffer);
> +
> +       sw->xstate_size += 64;
> +       sw->extended_size += 64;
> +       xfeatures = get_fpx_sw_bytes_features(xbuf);
> +       set_fpx_sw_bytes_features(fpu_buffer, xfeatures | UNSUPPORTED_XFEATURE);
> +
> +       *(uint32_t *)((char *)fpu_buffer + sw->xstate_size) = FP_XSTATE_MAGIC2;
> +
> +       if (mod_xhdr) {
> +               xfeatures = get_xstatebv(xbuf);
> +               set_xstatebv(xbuf, xfeatures | UNSUPPORTED_XFEATURE);
> +       }
> +
> +       ymmh_p = (uint64_t *)(fpu_buffer + ymm_offset);
> +       ymmh_p[0] = TEST_YMMH_VAL;
> +       ymmh_p[1] = TEST_YMMH_VAL + 1;
> +
> +       /* Update fpregs to point to the new buffer */
> +       uc->uc_mcontext.fpregs = (fpregset_t)fpu_buffer;
> +}
> +
> +static void handle_larger_xstate_size(int sig, siginfo_t *si, void *ucp)
> +{
> +       __handle_larger_xstate_size(sig, si, ucp, false);
> +}
> +
> +static void test_larger_xstate_size(void)
> +{
> +       uint64_t v[4] = {0, 0, 0, 0};
> +
> +       sig_err_buf[0] = 0;
> +       sethandler(SIGUSR1, handle_larger_xstate_size, 0);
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
> +       else if (v[2] == TEST_YMMH_VAL && v[3] == TEST_YMMH_VAL + 1)
> +               ksft_test_result_pass("YMM state restored correctly with larger xstate_size\n");
> +       else
> +               ksft_test_result_fail(
> +                               "Got upper bits: 0x%lx 0x%lx (expected %lx %lx)\n",
> +                              v[2], v[3], TEST_YMMH_VAL, TEST_YMMH_VAL + 1);
> +
> +       clearhandler(SIGUSR1);
> +}
> +
> +static void handle_unsupported_xfeatures(int sig, siginfo_t *si, void *ucp)
> +{
> +       __handle_larger_xstate_size(sig, si, ucp, true);
> +}
> +
> +static void test_unsupported_xfeatures(void)
> +{
> +       uint64_t v[4] = {0, 0, 0, 0};
> +
> +       sig_err_buf[0] = 0;
> +
> +       sethandler(SIGUSR1, handle_unsupported_xfeatures, 0);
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
> +               sig_print("raise(SIGUSR1) returned (expected SIGSEGV)\n");
> +       }
> +
> +       clearhandler(SIGUSR1);
> +       clearhandler(SIGSEGV);
> +
> +       if (sig_err_buf[0])
> +               ksft_test_result_fail("%s\n", sig_err_buf);
> +       else
> +               ksft_test_result_pass("Unsupported feature in xsave header triggered SIGSEGV\n");
> +}
> +
>  int main(void)
>  {
>         ksft_print_header();
> -       ksft_set_plan(2);
> +       ksft_set_plan(4);
>
>         check_avx_support();
>
>         test_shrunk_xstate_size();
>         test_insufficient_xstate_size();
> +       test_larger_xstate_size();
> +       test_unsupported_xfeatures();
>
>         ksft_finished();
>         return 0;
> --
> 2.54.0.1189.g8c84645362-goog
>
>
