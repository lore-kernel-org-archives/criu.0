Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D844E4C58
	for <criu@lists.linux.dev>; Tue, 29 Sep 2026 23:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.197
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790724390; cv=none; b=t0KYYX8E4ugckLPnUZsqxd2Yp1Wm02Ue6TucPHtUCZvWaCSAZQtJNUEVcoMJcnwP8B++eI4KuBYVvGKm7JJXhcJTAkVmhHOCPvSCByqr+LWpWttHydMUghK0n5o48wKPD+zu0hGNzuO7mABxM6b/LJPj/uP4WZj5/AvbAebDg6g=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790724390; c=relaxed/simple;
	bh=4njdCDD4NwPaPf9CuYxHBI9aqBH4pQUtvUFvDMuVsyY=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=NzAK5tIVN1G55uWR1fHeD3UN6YYwx3PtWrBWCfyzhUwjlN0DOamOKdGEEjeGEZGVn3QpCxC8TVrZadn5q7yjbys7img1R+gVtj/8A1a4SL2qUanPl+ufPRety5rz5msWvxgqkfuZXePZDN1jZQU6DUmAi57yPkjdytz1tEEFb9A=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=FIZOLl0+; arc=none smtp.client-ip=209.85.167.197
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="FIZOLl0+"
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so3758030b6e.1
        for <criu@lists.linux.dev>; Tue, 29 Sep 2026 16:26:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1790724387; x=1791329187; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6V29T/AfKRUoxa9mHLMrnlHXEon8APFNzL6kd+MWds=;
        b=FIZOLl0+SOZS8XG4D022yi5JqChTbjZv8lxiWQVR1KY4/y/kNxbol589QIZA7VSGy/
         GaHVEGQTc7ZczpHKm1swS4NXSKHF42yvftbOTTz2gF01t05n0mYEgTaoSGlm1Dq+vxBM
         rj3M/wnVg5sCoKI1k9PeftWU1QLNWbHMkulL62I3QXIMEOUTJaC959nCwVNgKScvGVQ5
         eFibONEcvXdOr9qkSntCnfMhPPfww8uzgoNMduP5+Hh5xPg7GtNgInMTt1O3cc7cPFd6
         1HFPi051CuV0WZZV34/8slDWcTKKi/rghszEmDqcuw4IwMvlGDGuCg4WnGFlfVp5AC5v
         E7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790724387; x=1791329187;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6V29T/AfKRUoxa9mHLMrnlHXEon8APFNzL6kd+MWds=;
        b=T6Wnr62kDuuoYx7a3SW0dpiE9PphQnI5DJSlVShJ3BXXC4bD0ay3ruNCmltVqSKisp
         5Yuh/zfVoCH9VX79yRV8YUlri4tt5L2r2jinCn9+Dhtk1U7vaMr00rf7zXSS+O1LSSFG
         iqvSmvmjkRCuq2pZqDW4/ZOq8Jb+MiWTBoSay72ywsWZYdWCvzsZ+sevAGNvDPL22fE3
         UW7rBg5lv67VVhYiOPf+o5foXiZBZp9or3bbKf9XI8lNVfUZJ+AgwO/3l9YcSq0TUH83
         7pZrj9iVJFDpAajO2cL4ebgoIwR4B0CTbFMALW6+cSeFgzyiv/XSU7s9zy7bJ0m9hh5m
         F83w==
X-Forwarded-Encrypted: i=1; AKwUvBwxCWeuRMlcYBC9gvFHpdd7f4uVnVJvU7Kxn9oF93BkP6fSCQPqN8bMY5BmNVk+WSQei6n6@lists.linux.dev
X-Gm-Message-State: AFuF++nOAvXKqEOe18a9nsYWTYxfVkn9m4f85+xuBAXaqvP2vG4yj4Hc
	JEeGmADkWGkiZjKBEMeMs7FXFqTuB7Y+d4/T5q6M3kTgbpezKz36n69j0Tdoxa2aCVChOuyQdW1
	gWnQOzw==
X-Received: from jacz22.prod.google.com ([2002:a05:6638:ad96:b0:5f9:53f0:85d6])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2f0b:b0:4b9:e6ab:d07c
 with SMTP id 5614622812f47-4f074fcf2e9mr931206b6e.28.1790724387045; Tue, 29
 Sep 2026 16:26:27 -0700 (PDT)
Date: Tue, 29 Sep 2026 23:26:21 +0000
In-Reply-To: <20260929232621.3745312-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com>
X-Mailer: git-send-email 2.56.0.rc1.315.gc6ed9934b7-goog
Message-ID: <20260929232621.3745312-3-avagin@google.com>
Subject: [PATCH 2/2] selftests/x86: Check restoring FPU state with larger xstate_size
From: Andrei Vagin <avagin@google.com>
To: Borislav Petkov <bp@alien8.de>, "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

Extend sigframe_fpu_portability.c with two test cases for signal frames
whose xstate_size exceeds the current task's fpstate->user_size:

- test_valid_larger_xstate_size(): Verifies that the kernel restores FPU
  state from a signal frame with a larger xstate_size and an unsupported
  feature bit in _fpx_sw_bytes.xfeatures when the XSAVE header
  (XSTATE_BV) only contains supported features. This emulates migrating
  a process from a newer CPU to an older CPU when the process has not
  used any unsupported features.

- test_invalid_larger_xstate_size(): Verifies that the kernel rejects
  (via SIGSEGV) a signal frame with a larger xstate_size when the XSAVE
  header (XSTATE_BV) marks an unsupported feature as active.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 .../selftests/x86/sigframe_fpu_portability.c  | 118 ++++++++++++++++--
 1 file changed, 110 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/x86/sigframe_fpu_portability.c b/tools/testing/selftests/x86/sigframe_fpu_portability.c
index 8377de052032..afa9e6eab9b9 100644
--- a/tools/testing/selftests/x86/sigframe_fpu_portability.c
+++ b/tools/testing/selftests/x86/sigframe_fpu_portability.c
@@ -30,6 +30,14 @@
  * - test_invalid_shrunk_xstate_size:
  *   Verifies that the kernel rejects a frame if xstate_size is too small for
  *   the features enabled in xfeatures.
+ *
+ * - test_valid_larger_xstate_size:
+ *   Verifies that the kernel restores state from a frame with xstate_size
+ *   larger than the current task's size, if no unsupported features are active.
+ *
+ * - test_invalid_larger_xstate_size:
+ *   Verifies that the kernel rejects a frame with a larger xstate_size if it
+ *   contains unsupported features in the xsave header.
  */
 
 #define SIGFRAME_XSTATE_HDR_OFFSET	512
@@ -160,12 +168,13 @@ static void handle_invalid_shrunk_xstate_size(int sig, siginfo_t *si, void *ucp)
 	__handle_shrunk_xstate_size(sig, si, ucp, false);
 }
 
-static void test_valid_shrunk_xstate_size(void)
+static void run_valid_sigframe_test(void (*handler)(int, siginfo_t *, void *),
+				    const char *desc)
 {
 	uint64_t v[4];
 
 	sig_err_buf[0] = 0;
-	sethandler(SIGUSR1, handle_valid_shrunk_xstate_size, 0);
+	sethandler(SIGUSR1, handler, 0);
 
 	v[0] = 0x1111111111111111ULL;
 	v[1] = 0x2222222222222222ULL;
@@ -176,7 +185,7 @@ static void test_valid_shrunk_xstate_size(void)
 	if (sig_err_buf[0])
 		ksft_test_result_fail("%s\n", sig_err_buf);
 	else if (v[2] == TEST_YMMH_VAL && v[3] == (TEST_YMMH_VAL + 1))
-		ksft_test_result_pass("YMM state restored correctly from shrunk frame\n");
+		ksft_test_result_pass("%s\n", desc);
 	else
 		ksft_test_result_fail(
 				"Got upper bits: 0x%lx 0x%lx (expected %lx %lx)\n",
@@ -192,12 +201,13 @@ static void handle_segv(int sig, siginfo_t *si, void *ucp)
 	siglongjmp(segv_jmpbuf, 1);
 }
 
-static void test_invalid_shrunk_xstate_size(void)
+static void run_invalid_sigframe_test(void (*handler)(int, siginfo_t *, void *),
+				      const char *desc)
 {
 	uint64_t v[4];
 
 	sig_err_buf[0] = 0;
-	sethandler(SIGUSR1, handle_invalid_shrunk_xstate_size, 0);
+	sethandler(SIGUSR1, handler, 0);
 	sethandler(SIGSEGV, handle_segv, 0);
 
 	if (sigsetjmp(segv_jmpbuf, 1) == 0) {
@@ -206,7 +216,7 @@ static void test_invalid_shrunk_xstate_size(void)
 		v[2] = 0x3333333333333333ULL;
 		v[3] = 0x4444444444444444ULL;
 		raise_with_ymm0(SIGUSR1, v);
-		sig_print("Inconsistent size was NOT rejected\n");
+		sig_print("Invalid frame was NOT rejected\n");
 	}
 
 	clearhandler(SIGUSR1);
@@ -215,13 +225,103 @@ static void test_invalid_shrunk_xstate_size(void)
 	if (sig_err_buf[0])
 		ksft_test_result_fail("%s\n", sig_err_buf);
 	else
-		ksft_test_result_pass("Inconsistent size correctly rejected\n");
+		ksft_test_result_pass("%s\n", desc);
+}
+
+static void test_valid_shrunk_xstate_size(void)
+{
+	run_valid_sigframe_test(handle_valid_shrunk_xstate_size,
+				"YMM state restored correctly from shrunk frame");
+}
+
+static void test_invalid_shrunk_xstate_size(void)
+{
+	run_invalid_sigframe_test(handle_invalid_shrunk_xstate_size,
+				  "Inconsistent shrunk xstate_size correctly rejected");
+}
+
+static char fpu_buffer[8192] __attribute__((aligned(64)));
+#define UNSUPPORTED_XFEATURE (1ULL << 62)
+
+static void __handle_larger_xstate_size(int sig, siginfo_t *si, void *ucp, bool valid_xfeatures)
+{
+	uint64_t *ymmh_p, xfeatures;
+	struct xsave_buffer *xbuf;
+	struct _fpx_sw_bytes *sw;
+	ucontext_t *uc = ucp;
+	size_t copy_size;
+	void *fp;
+
+	fp = uc->uc_mcontext.fpregs;
+	if (!fp) {
+		sig_print("fpregs is NULL\n");
+		return;
+	}
+
+	sw = get_fpx_sw_bytes(fp);
+	if (sw->magic1 != FP_XSTATE_MAGIC1) {
+		sig_print("magic1 is not valid\n");
+		return;
+	}
+
+	copy_size = sw->xstate_size;
+	if (copy_size + 64 + FP_XSTATE_MAGIC2_SIZE > sizeof(fpu_buffer)) {
+		sig_print("fpu_buffer is too small\n");
+		return;
+	}
+
+	memset(fpu_buffer, 0, sizeof(fpu_buffer));
+	memcpy(fpu_buffer, fp, copy_size);
+
+	xbuf = (struct xsave_buffer *)fpu_buffer;
+	sw = get_fpx_sw_bytes(fpu_buffer);
+
+	sw->xstate_size += 64;
+	sw->extended_size += 64;
+	xfeatures = get_fpx_sw_bytes_features(fpu_buffer);
+	set_fpx_sw_bytes_features(fpu_buffer, xfeatures | UNSUPPORTED_XFEATURE);
+
+	*(uint32_t *)(fpu_buffer + sw->xstate_size) = FP_XSTATE_MAGIC2;
+
+	if (!valid_xfeatures) {
+		xfeatures = get_xstatebv(xbuf);
+		set_xstatebv(xbuf, xfeatures | UNSUPPORTED_XFEATURE);
+	}
+
+	ymmh_p = (uint64_t *)(fpu_buffer + ymm_offset);
+	ymmh_p[0] = TEST_YMMH_VAL;
+	ymmh_p[1] = TEST_YMMH_VAL + 1;
+
+	/* Update fpregs to point to the new buffer */
+	uc->uc_mcontext.fpregs = (fpregset_t)fpu_buffer;
+}
+
+static void handle_valid_larger_xstate_size(int sig, siginfo_t *si, void *ucp)
+{
+	__handle_larger_xstate_size(sig, si, ucp, true);
+}
+
+static void handle_invalid_larger_xstate_size(int sig, siginfo_t *si, void *ucp)
+{
+	__handle_larger_xstate_size(sig, si, ucp, false);
+}
+
+static void test_valid_larger_xstate_size(void)
+{
+	run_valid_sigframe_test(handle_valid_larger_xstate_size,
+				"YMM state restored correctly from larger frame");
+}
+
+static void test_invalid_larger_xstate_size(void)
+{
+	run_invalid_sigframe_test(handle_invalid_larger_xstate_size,
+				  "Unsupported feature in larger frame correctly rejected");
 }
 
 int main(void)
 {
 	ksft_print_header();
-	ksft_set_plan(2);
+	ksft_set_plan(4);
 
 	self_pid = getpid();
 
@@ -229,6 +329,8 @@ int main(void)
 
 	test_valid_shrunk_xstate_size();
 	test_invalid_shrunk_xstate_size();
+	test_valid_larger_xstate_size();
+	test_invalid_larger_xstate_size();
 
 	ksft_finished();
 	return 0;
-- 
2.56.0.rc1.315.gc6ed9934b7-goog

