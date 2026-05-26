Received: from mail-oa1-f74.google.com (mail-oa1-f74.google.com [209.85.160.74])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5B93B0AC6
	for <criu@lists.linux.dev>; Tue, 26 May 2026 20:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.74
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1779828659; cv=none; b=HPRCrGUMi6TXALGMg3B8991C1OeOQN48S21ubY3W2BNy5JwB+JJVAuwpsss8xbsgl6e0SRSckjAkTmXM+btWI+ociAb6aCha1cV99cLXz8SXoI03k8DXHt7Hyw7ORN1SI9DrAXIBWG8U265uEw4lcbqyx4V7yaQavo2U62j4gKs=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1779828659; c=relaxed/simple;
	bh=pBNwFWMk3JKOoPAzQUfXllcaB7roV9vTleb425BIUSw=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=iZ6FzdQS9zNPA6MwVwPQvAknRjpwq/ISkYuMPbq/CbtV8kqvdiXLK2vSAsv7uZWuRegwMw7+0CUQrb8wvV/wPtk7E11OSzo6QI6BAJS/giL2xVjBGuFtoCPSdoP/PrHVOZ6uLuTi6G9R6y/nX18jwOeCvuvojokCDXQusQTzCuc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=GCJp5vIk; arc=none smtp.client-ip=209.85.160.74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="GCJp5vIk"
Received: by mail-oa1-f74.google.com with SMTP id 586e51a60fabf-43b73cd2c76so2276543fac.2
        for <criu@lists.linux.dev>; Tue, 26 May 2026 13:50:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1779828657; x=1780433457; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:from:to:cc:subject:date:message-id:reply-to;
        bh=/8d/Ae3dVt2ZkMNJPyVQtqSjOHSM1LjsAGd6udRhLxI=;
        b=GCJp5vIktQaIoT3zyBiK/1lu/3QSzb1HOHALNlL9fnw0sWyFeFHg0EbVq/2Jb3NUYh
         hCnzPRcsB9AA4xrWNKjzFD47t7rN5qmQLzLWFp1XewrCGU5K+MrmJuaCNOpzWNpvQjvv
         85rxYO2it+DUcWRNRlLRm7eElrrXJGuy5xO8R8UqkCpU7jIGGsorDBMV0itnmsAw6WlB
         TP61moOVht4/uT7Ds9BkO2eGv8oTKFQCCPKa0wkHnrlbcl60X0dk8d6HLs72NO37r1Oi
         00Ru1JKMS6YjCRRhjsGY0g26azzl8u9auqBe3gvOkg00lJn/fOhFXqbVoeBLvk81OW6W
         X4+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1779828657; x=1780433457;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=/8d/Ae3dVt2ZkMNJPyVQtqSjOHSM1LjsAGd6udRhLxI=;
        b=AVYchoHLkhfYoRGaNQHTKw2phow5Tq7wWsIJyZzYayngJcD2lDtivKvotL6risD/8K
         RuIRT1yLQFhcoy9Md40h2m7c7vg+gTo+jbZ2GS/6qmGdoGZWX+pczIoVROnD3cpqBRcp
         K4B+UB91Dc43q+yVitZoIHOoT/SJnG5Rxtc1crdTP6HS6EQ8/xMIe7VMT/BoAC7/k2c5
         T6CZ1DTc1jYGdv8+Xz2RhJZPpiZfqxmeR3ETGQHv3u70ctoQW5GPz/kAZpbFQd0J79uC
         w7ej15R/ks63QqVYPurtj5JO0jSsY7gzo0yUSY0n6MZ0UiBUkUkJ4rA3+L/u3M3DjOrp
         3Y6g==
X-Forwarded-Encrypted: i=1; AFNElJ9eNNUY9z6rjLnx3Zr0e+UXMOu2kCTghJLKKOjxVj09m/wysqTMMe+PGqbZZsI2jSCLHRq+@lists.linux.dev
X-Gm-Message-State: AOJu0Yy+vsG7gsIiMBUM2eEwR3h+kJYelj/dqi8yJRSafFnv+x1u/pF4
	obmfZ8bmz7a+ZlRXviA1Y0iW27lB3OAG6HGNlf2vwIqY1PQlB5XQ0yAyj96NploCoZ8HcLXzR5Y
	+G7PoYQ==
X-Received: from jaqj14.prod.google.com ([2002:a02:cc6e:0:b0:5de:da5e:cc04])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1526:b0:694:91ab:ec94
 with SMTP id 006d021491bc7-69d7ec40bfemr10863107eaf.38.1779828656527; Tue, 26
 May 2026 13:50:56 -0700 (PDT)
Date: Tue, 26 May 2026 20:50:45 +0000
In-Reply-To: <20260526205047.3339490-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260526205047.3339490-1-avagin@google.com>
X-Mailer: git-send-email 2.54.0.746.g67dd491aae-goog
Message-ID: <20260526205047.3339490-4-avagin@google.com>
Subject: [PATCH 3/5] selftests/x86: Add a test for signal frame portability
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
Content-Type: text/plain; charset="UTF-8"

Add a new selftest tools/testing/selftests/x86/sigframe_portability.c
that verifies that the kernel correctly restores the xstate context
even if the frame size has been manually reduced, as long as the
FP_XSTATE_MAGIC2 marker is correctly placed at the end of the
specified xstate_size.

This test simulates a scenario where a signal frame is created on a
system with fewer xstate features and restored on a system with more
features.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/x86/Makefile          |   5 +-
 .../selftests/x86/sigframe_portability.c      | 143 ++++++++++++++++++
 tools/testing/selftests/x86/xstate.c          |   5 -
 tools/testing/selftests/x86/xstate.h          |   7 +
 4 files changed, 154 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/x86/sigframe_portability.c

diff --git a/tools/testing/selftests/x86/Makefile b/tools/testing/selftests/x86/Makefile
index 434065215d12..bd59ee3df61d 100644
--- a/tools/testing/selftests/x86/Makefile
+++ b/tools/testing/selftests/x86/Makefile
@@ -19,7 +19,8 @@ TARGETS_C_32BIT_ONLY := entry_from_vm86 test_syscall_vdso unwind_vdso \
 			test_FCMOV test_FCOMI test_FISTTP \
 			vdso_restorer
 TARGETS_C_64BIT_ONLY := fsgsbase sysret_rip syscall_numbering \
-			corrupt_xstate_header amx lam test_shadow_stack avx apx
+			corrupt_xstate_header amx lam test_shadow_stack avx apx \
+			sigframe_portability
 # Some selftests require 32bit support enabled also on 64bit systems
 TARGETS_C_32BIT_NEEDED := ldt_gdt ptrace_syscall
 
@@ -138,3 +139,5 @@ $(OUTPUT)/avx_64: CFLAGS += -mno-avx -mno-avx512f
 $(OUTPUT)/amx_64: EXTRA_FILES += xstate.c
 $(OUTPUT)/avx_64: EXTRA_FILES += xstate.c
 $(OUTPUT)/apx_64: EXTRA_FILES += xstate.c
+
+$(OUTPUT)/sigframe_portability_64: CFLAGS += -mno-avx -mno-avx512f
diff --git a/tools/testing/selftests/x86/sigframe_portability.c b/tools/testing/selftests/x86/sigframe_portability.c
new file mode 100644
index 000000000000..8888079a153a
--- /dev/null
+++ b/tools/testing/selftests/x86/sigframe_portability.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define _GNU_SOURCE
+#include <stdio.h>
+#include <signal.h>
+#include <string.h>
+#include <sys/ucontext.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <stdbool.h>
+#include <cpuid.h>
+#include <unistd.h>
+#include <sys/syscall.h>
+#include <asm/prctl.h>
+#include <stddef.h>
+
+#include "helpers.h"
+#include "xstate.h"
+
+/*
+ * This test verifies the portability of the signal frame.
+ * It simulates a scenario where a signal frame is created on a system with
+ * fewer xstate features and restored on a system with more features.
+ */
+
+#define SIGFRAME_XSTATE_HDR_OFFSET	512
+
+#define XSTATE_SSE_ONLY_SIZE	(SIGFRAME_XSTATE_HDR_OFFSET + XSAVE_HDR_SIZE)
+#define XFEATURE_MASK_FPSSE	((1 << XFEATURE_FP) | (1 << XFEATURE_SSE))
+
+static uint32_t ymm_offset;
+static uint32_t xstate_size_ymm;
+
+/*
+ * Avoid using printf() in signal handlers as it is not
+ * async-signal-safe.
+ */
+#define SIGNAL_BUF_LEN 1024
+static char sig_err_buf[SIGNAL_BUF_LEN];
+
+static void check_avx_support(void)
+{
+	struct xstate_info xstate;
+
+	/* Check maximum supported CPUID leaf; we need 0xd for XSAVE */
+	if (get_xbuf_size() == 0)
+		ksft_exit_skip("XSAVE not supported\n");
+
+	xstate = get_xstate_info(XFEATURE_YMM);
+	if (!xstate.mask)
+		ksft_exit_skip("AVX not supported by hardware\n");
+
+	ymm_offset = xstate.xbuf_offset;
+	xstate_size_ymm = xstate.xbuf_offset + xstate.size;
+}
+
+#define TEST_YMMH_VAL (0x5656565656565656UL)
+
+static void handle_signal(int sig, siginfo_t *si, void *ucp)
+{
+	ucontext_t *uc = ucp;
+	void *fp = uc->uc_mcontext.fpregs;
+	struct _fpx_sw_bytes *sw = get_fpx_sw_bytes(fp);
+	struct xsave_buffer *xbuf;
+	uint64_t xfeatures, *ymmh_p;
+
+	if (sw->magic1 != FP_XSTATE_MAGIC1) {
+		snprintf(sig_err_buf, SIGNAL_BUF_LEN,
+			 "magic1 is not valid: %x expected %x",
+			 sw->magic1, FP_XSTATE_MAGIC1);
+		return;
+	}
+
+	xbuf = (struct xsave_buffer *)fp;
+
+	if (sw->xstate_size < xstate_size_ymm) {
+		snprintf(sig_err_buf, SIGNAL_BUF_LEN,
+			 "xstate size is too small: %d (expected %d or greater)",
+			 sw->xstate_size, xstate_size_ymm);
+		return;
+	}
+
+	sw->xstate_size = xstate_size_ymm;
+
+	xfeatures = get_xstatebv(xbuf);
+	xfeatures &= XFEATURE_MASK_FPSSE | (1 << XFEATURE_YMM);
+	set_xstatebv(xbuf, xfeatures);
+
+	*(uint32_t *)(fp + sw->xstate_size) = FP_XSTATE_MAGIC2;
+
+	ymmh_p = (uint64_t *)(fp + ymm_offset);
+	ymmh_p[0] = TEST_YMMH_VAL;
+	ymmh_p[1] = TEST_YMMH_VAL+1;
+
+	/* clear everything after MAGIC2. */
+	if (sw->xstate_size + 4 < sw->extended_size)
+		memset(fp + sw->xstate_size + 4, 0, sw->extended_size - sw->xstate_size - 4);
+}
+
+static void read_ymm0(uint64_t *v)
+{
+	asm volatile ("vmovdqu %%ymm0, %0" : "=m"  (*(char (*)[32])v));
+}
+
+static void write_ymm0(uint64_t *v)
+{
+	asm volatile ("vmovdqu %0, %%ymm0" : : "m"  (*(char (*)[32])v));
+}
+
+int main(void)
+{
+	uint64_t v[4] = {0, 0, 0, 0};
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	check_avx_support();
+
+	sethandler(SIGUSR1, handle_signal, 0);
+
+	v[0] = 0x1111111111111111ULL;
+	v[1] = 0x2222222222222222ULL;
+	v[2] = 0x3333333333333333ULL;
+	v[3] = 0x4444444444444444ULL;
+	write_ymm0(v);
+
+	raise(SIGUSR1);
+	v[0] = v[1] = v[2] = v[3] = 0;
+	read_ymm0(v);
+
+	if (sig_err_buf[0])
+		ksft_test_result_fail("%s\n", sig_err_buf);
+	else if (v[2] == TEST_YMMH_VAL && v[3] == (TEST_YMMH_VAL + 1))
+		ksft_test_result_pass("YMM state restored correctly\n");
+	else
+		ksft_test_result_fail(
+				"Got upper bits: 0x%lx 0x%lx (expected %lx %lx)\n",
+			       v[2], v[3], TEST_YMMH_VAL, TEST_YMMH_VAL + 1);
+
+	clearhandler(SIGUSR1);
+
+	ksft_finished();
+	return 0;
+}
diff --git a/tools/testing/selftests/x86/xstate.c b/tools/testing/selftests/x86/xstate.c
index 97fe4bd8bc77..40062b28c001 100644
--- a/tools/testing/selftests/x86/xstate.c
+++ b/tools/testing/selftests/x86/xstate.c
@@ -42,11 +42,6 @@ static inline uint64_t xgetbv(uint32_t index)
 	return eax + ((uint64_t)edx << 32);
 }
 
-static inline uint64_t get_xstatebv(struct xsave_buffer *xbuf)
-{
-	return *(uint64_t *)(&xbuf->header);
-}
-
 static struct xstate_info xstate;
 
 struct futex_info {
diff --git a/tools/testing/selftests/x86/xstate.h b/tools/testing/selftests/x86/xstate.h
index 6ee816e7625a..b24501b621f3 100644
--- a/tools/testing/selftests/x86/xstate.h
+++ b/tools/testing/selftests/x86/xstate.h
@@ -3,6 +3,8 @@
 #define __SELFTESTS_X86_XSTATE_H
 
 #include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
 
 #include "kselftest.h"
 
@@ -160,6 +162,11 @@ static inline void set_xstatebv(struct xsave_buffer *xbuf, uint64_t bv)
 	*(uint64_t *)(&xbuf->header) = bv;
 }
 
+static inline uint64_t get_xstatebv(struct xsave_buffer *xbuf)
+{
+	return *(uint64_t *)(&xbuf->header);
+}
+
 /* See 'struct _fpx_sw_bytes' at sigcontext.h */
 #define SW_BYTES_OFFSET		464
 /* N.B. The struct's field name varies so read from the offset. */
-- 
2.54.0.746.g67dd491aae-goog

