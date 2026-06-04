Received: from mail-oa1-f74.google.com (mail-oa1-f74.google.com [209.85.160.74])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8055494A1A
	for <criu@lists.linux.dev>; Thu,  4 Jun 2026 16:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.74
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1780592175; cv=none; b=r4nto2fxsiG/Llf+joTgxLNnZP5pPX0C7IIdagnXazfDlqksU0YAHIoUvyjH6mBvmMXqTJv50HztBBdYMxBUQmkQyyHSNCLS4hsOyE0lhdeIUuyb8HCrRUqrlzTulWQdERgrpGZwrkBygXrN4J9gjuhZWZ9k7dhdwoCMW0K35Xk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1780592175; c=relaxed/simple;
	bh=89gFSp3LYbN1yDbqPUvEu3alJDQfZzbkenkTFIOVnVM=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=VcNMDloBZmwgQkr6OUeJMgLFTtpbNqguAjlhTQOuijgnTerFAuwe8snI2aUGHV35uRTuc1oLHj8SUYofbJlaDnLtk4ayN8Dij3Vgs16QtsmsvJxrVBw39VykG2/FI3sgCOcC4h8/DiXSUMhzI7SNUoWQ16O/IquNQaoZbPs2S1o=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=tsiZnThB; arc=none smtp.client-ip=209.85.160.74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="tsiZnThB"
Received: by mail-oa1-f74.google.com with SMTP id 586e51a60fabf-43d129461c9so1993948fac.3
        for <criu@lists.linux.dev>; Thu, 04 Jun 2026 09:56:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1780592171; x=1781196971; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:from:to:cc:subject:date:message-id:reply-to;
        bh=WaIxq3w6aYgqO9bRvTJvHh7gA/sJPH3yio3cl316AWk=;
        b=tsiZnThB+ryTs/ETS57KwZ5s/2Zi9AewJPlPU0mauDZsmY6qIZDyCRv/e+5OxM3gY7
         0quqEd9+pNd/0HlpNuFWfXEpV+dAmYvVTBsIY8kCIqPSY8sW8M3rO7t8SkYKyP+0Dqyx
         FXaP/n+vvNmcProLl+f/dVxpg4bgyIqiPeIkEoBP4/cs9zXPSOxYsgKJ5Vd6OulXrgzC
         uwWGEnfVAWO/N/JBs66jk2/rocPahFWgMnuqnrwUjmh5hJr77Pa9ll8K9fbAieGC5cHP
         24iwKWOjTCe0f5nxeMrl/QjsFOcjeRN8rMEGmpCQbFRxO8TscCvpmbP02mzcDuEQmd0b
         d7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1780592171; x=1781196971;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=WaIxq3w6aYgqO9bRvTJvHh7gA/sJPH3yio3cl316AWk=;
        b=XIwE2es2imA8oVJtcy+dobLV2Z6X1VPHBvegGGtIHWKc2NbttQ0Ee7oy62KX37Xuw+
         SB1jbzpiBafYUJD/S5yr60ZsrpnXkgmZ8BpkGJuKEujmBEGaIyFAclMCuCbZ+pCGxjyY
         PDAmZhbEbmFyUIIXAxIm49XCt7c/zvvcZn+kG5IFBJ5AyfcRQD0JyCg5/nlw1MohJSz6
         8w00tnuSuj+wF3z860sPPuhQ1wW9adSTa/xNnK5slG4J2FgRawdhjeVf9Ay2Vblb8ZHs
         FWuEb3Vi0dNMkHBSrv9h3xjjB3aIBnMrSUrEtEhulBijpujnK2kGlU3ZZfIoqgcZ9aVn
         wNgw==
X-Forwarded-Encrypted: i=1; AFNElJ+6z9x+RGD9zSFEztBBfgV2HNpYxQVTGNgiIzfO4vKoieLsFALTJVkD+czOUkh7KyHVY5K6@lists.linux.dev
X-Gm-Message-State: AOJu0YztdRRGU6M1fd4HIhI18jmkiVtC7598T52o7/1a3BdVvqByb0Uq
	RujFxLD0XBW4mBfO2qg4wXWr72VxZen1Jnl7GPu4+tL9d/Hl+E8V1hxYQexfk86l2dv7wXTrBaY
	71C+I1g==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:994:c1d4:29a9])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:2201:b0:69d:e235:8868
 with SMTP id 006d021491bc7-69e4807c400mr4963336eaf.36.1780592171361; Thu, 04
 Jun 2026 09:56:11 -0700 (PDT)
Date: Thu,  4 Jun 2026 16:56:04 +0000
In-Reply-To: <20260604165604.1195243-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260604165604.1195243-1-avagin@google.com>
X-Mailer: git-send-email 2.54.0.1032.g2f8565e1d1-goog
Message-ID: <20260604165604.1195243-5-avagin@google.com>
Subject: [PATCH 4/4] selftests/x86: Add a consistency test for signal frames
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Extend sigframe_portability test to include a consistency check.  Verify
that the kernel correctly rejects signal frames where the xstate_size is
too small for the enabled features in the xfeatures mask.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 .../selftests/x86/sigframe_portability.c      | 77 +++++++++++++++----
 1 file changed, 63 insertions(+), 14 deletions(-)

diff --git a/tools/testing/selftests/x86/sigframe_portability.c b/tools/testing/selftests/x86/sigframe_portability.c
index 54ba182a792f..04685a1c3aaa 100644
--- a/tools/testing/selftests/x86/sigframe_portability.c
+++ b/tools/testing/selftests/x86/sigframe_portability.c
@@ -17,13 +17,14 @@
 #include "xstate.h"
 
 /*
- * This test verifies the portability of the signal frame.
- * It simulates a scenario where a signal frame is created on a system with
- * fewer xstate features and restored on a system with more features.
+ * This test verifies the portability and consistency of the signal frame.
+ * Portability: A frame created on a system with fewer features can be
+ *              restored on a system with more features.
+ * Consistency: The kernel rejects frames where xstate_size is insufficient
+ *              for the features enabled in xfeatures.
  */
 
 #define SIGFRAME_XSTATE_HDR_OFFSET	512
-
 #define XSTATE_SSE_ONLY_SIZE	(SIGFRAME_XSTATE_HDR_OFFSET + XSAVE_HDR_SIZE)
 #define XFEATURE_MASK_FPSSE	((1 << XFEATURE_FP) | (1 << XFEATURE_SSE))
 
@@ -83,8 +84,7 @@ static void write_ymm0(uint64_t *v)
 	asm volatile ("vmovdqu %0, %%ymm0" : : "m"  (*(char (*)[32])v));
 }
 
-
-static void handle_signal(int sig, siginfo_t *si, void *ucp)
+static void handle_portability(int sig, siginfo_t *si, void *ucp)
 {
 	ucontext_t *uc = ucp;
 	void *fp = uc->uc_mcontext.fpregs;
@@ -119,16 +119,12 @@ static void handle_signal(int sig, siginfo_t *si, void *ucp)
 		memset(fp + sw->xstate_size + 4, 0, sw->extended_size - sw->xstate_size - 4);
 }
 
-int main(void)
+static void test_portability(void)
 {
 	uint64_t v[4] = {0, 0, 0, 0};
 
-	ksft_print_header();
-	ksft_set_plan(1);
-
-	check_avx_support();
-
-	sethandler(SIGUSR1, handle_signal, 0);
+	sig_err_buf[0] = 0;
+	sethandler(SIGUSR1, handle_portability, 0);
 
 	v[0] = 0x1111111111111111ULL;
 	v[1] = 0x2222222222222222ULL;
@@ -143,13 +139,66 @@ int main(void)
 	if (sig_err_buf[0])
 		ksft_test_result_fail("%s\n", sig_err_buf);
 	else if (v[2] == TEST_YMMH_VAL && v[3] == (TEST_YMMH_VAL + 1))
-		ksft_test_result_pass("YMM state restored correctly\n");
+		ksft_test_result_pass("YMM state restored correctly from shrunk frame\n");
 	else
 		ksft_test_result_fail(
 				"Got upper bits: 0x%lx 0x%lx (expected %lx %lx)\n",
 			       v[2], v[3], TEST_YMMH_VAL, TEST_YMMH_VAL + 1);
 
 	clearhandler(SIGUSR1);
+}
+
+static void handle_consistency(int sig, siginfo_t *si, void *ucp)
+{
+	ucontext_t *uc = ucp;
+	void *fp = uc->uc_mcontext.fpregs;
+	struct _fpx_sw_bytes *sw = get_fpx_sw_bytes(fp);
+
+	/* The origin frame contains an AVX state. */
+	sw->xstate_size = XSTATE_SSE_ONLY_SIZE;
+
+	*(uint32_t *)(fp + sw->xstate_size) = FP_XSTATE_MAGIC2;
+}
+
+static void test_consistency(void)
+{
+	uint64_t v[4] = {0, 0, 0, 0};
+
+	sig_err_buf[0] = 0;
+	sethandler(SIGUSR2, handle_consistency, 0);
+
+	v[0] = 0x1111111111111111ULL;
+	v[1] = 0x2222222222222222ULL;
+	v[2] = 0x3333333333333333ULL;
+	v[3] = 0x4444444444444444ULL;
+	write_ymm0(v);
+
+	raise(SIGUSR2);
+	v[0] = v[1] = v[2] = v[3] = 0;
+	read_ymm0(v);
+
+	/*
+	 * When inconsistent, the kernel should have fallen back to
+	 * FX-only mode, so YMM upper bits should be zero (init state).
+	 */
+	if (v[2] == 0 && v[3] == 0)
+		ksft_test_result_pass("Inconsistent size correctly rejected\n");
+	else
+		ksft_test_result_fail("Inconsistent size was NOT rejected: 0x%lx 0x%lx\n",
+				      v[2], v[3]);
+
+	clearhandler(SIGUSR2);
+}
+
+int main(void)
+{
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	check_avx_support();
+
+	test_portability();
+	test_consistency();
 
 	ksft_finished();
 	return 0;
-- 
2.54.0.1032.g2f8565e1d1-goog

