Received: from mail-oo1-f73.google.com (mail-oo1-f73.google.com [209.85.161.73])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F0E37DEAD
	for <criu@lists.linux.dev>; Tue, 26 May 2026 20:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.161.73
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1779828657; cv=none; b=sOLL7RaOpShwY4Rj0hfI4M/pY/kUuFcKYXDb+LMhmoA338eYhg51qoA7fsDM8IxBqO5qjGQgKjWxl+cTcttXRMjHxN+kv28tmfrSU1xwrZIGH/bg+XSfsy1fYuqnO5sde+S3veN2BZMb+no76e6hkNj3PyQx9Do6R/x3tLMWJY4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1779828657; c=relaxed/simple;
	bh=0TYW5BqkkS32o7ET9R9aBrP4LiKehhAcU+bX+Vk+Avs=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=hry/9ucVn91mUxXe2x2OxFQqy0XdexArwULXE5CKSNFF/xML0At4+QLpGwLvHEj5EaGtNgvSgey7snXVjO4Tvq1oYPnCjYsPjKsSe87G9KJ4Nr6BoK+Vmhc0M2u0jGOffJarhcIQrKGaPUPuXcGBPu3Pw+JVu3MXIRGNck2UcYU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=pKGJN1bL; arc=none smtp.client-ip=209.85.161.73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="pKGJN1bL"
Received: by mail-oo1-f73.google.com with SMTP id 006d021491bc7-69da2cfe12eso3648108eaf.0
        for <criu@lists.linux.dev>; Tue, 26 May 2026 13:50:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1779828655; x=1780433455; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:from:to:cc:subject:date:message-id:reply-to;
        bh=g4JLWLHFZ4VAwkmrRbZrIwjkAWpOIB54DvklYIirz08=;
        b=pKGJN1bLQEfrNMgj2WIDV6Fi26m4Od2MVSBdqI9Az/Fejruat5okblVdWmADTf8LtU
         2U+miWbjKbIDOWa1ckf4usWSANLGNQzhFtTye6b9WWi46eD5uSr1nXgwnazWTv8xBczB
         OS6nXyLtfXcN7QnRjtL84q+qLlM134lXzXlIBQlmWx7riQW2o7BBbt5aDeC0ovU3IOsH
         IFZKvRLKiHSJdL2+8HnWGNMz3qnMLgwvKRCtstQgfKiCUoybRlx0KOEKLx22zHPxaS2m
         kxZkCZy/C1RiPseiCbijRvW9osdas0NT8OArtOBU9sZs4KusUkewrPKBy8gLM/chmFtx
         HQJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1779828655; x=1780433455;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=g4JLWLHFZ4VAwkmrRbZrIwjkAWpOIB54DvklYIirz08=;
        b=Ybu7HWVhdxV/px5IKCRbB5iRAnrhZQlZ8RFcL3aC2S6uY1M3Z7b1TrMvDSmFsCgjhj
         MD2ezA34AuFUqjqcXC3DUqewjmtys5krC8JLkzgDYBHN1QeAq57p8QXFNZsnprSQHX9G
         8Te+iNO51QnWl6EC0BVEFYg4qpeYXrlsNWzi7teOjpu5hIVlMJqiSJ021hNeytCN/2XI
         PP5xzqdrA9KbSwh3ihwQV00MhdPAD4dqfKDPd+HBO/VIo3cf+7JybTdzg4xJkXzphMfV
         dqM/0eCKfQ4cpYfmkMcKIGvuzueUbQRAkuIzcs/QQEu5hVWisEu/+srgDmLYtsAmnICQ
         kYyQ==
X-Forwarded-Encrypted: i=1; AFNElJ+hHZLsqkNjX+QgxVwgs/OPIeVS/7mN/OusfoqQhCmMlSc6HjlmnZomPz5NBhFh/qQT6HXJ@lists.linux.dev
X-Gm-Message-State: AOJu0Yz8wV6op0i08xemw9aeyd2rbB5ciBLv+bqA/dNd5yXRZWT4cjcm
	D5ehz8zCSyqD1JEiE2189g6scgFTvP0LbZNDMzefh8k44lSfILscSFE4ZzRSbeQf+yubbRBOQF6
	8S7eBow==
X-Received: from ilfl18.prod.google.com ([2002:a92:2812:0:b0:500:25fd:8e65])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:16ac:b0:69d:8cf6:2e5a
 with SMTP id 006d021491bc7-69d8cf635acmr8341465eaf.23.1779828654411; Tue, 26
 May 2026 13:50:54 -0700 (PDT)
Date: Tue, 26 May 2026 20:50:43 +0000
In-Reply-To: <20260526205047.3339490-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260526205047.3339490-1-avagin@google.com>
X-Mailer: git-send-email 2.54.0.746.g67dd491aae-goog
Message-ID: <20260526205047.3339490-2-avagin@google.com>
Subject: [PATCH 1/5] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This reverts commit dc8aa31a7ac2 ("x86/fpu: Refine and simplify the
magic number check during signal return").

The reverted commit broke applications that construct signal frames in
userspace (such as CRIU and gVisor) if the frame's xstate size is
smaller than the kernel's fpstate->user_size.

Furthermore, this introduces a critical issue for checkpoint/restore
tools like CRIU. If a process is checkpointed while inside a signal
handler, its stack contains a signal frame formatted according to the
source host's xstate capabilities.  If that process is later restored on
a destination host with larger xstate capabilities (e.g., a newer CPU
with more features enabled, resulting in a larger fpstate->user_size),
the kernel will look for FP_XSTATE_MAGIC2 at the destination host's
larger user_size offset instead of the offset encoded in the frame's
fx_sw->xstate_size.  This causes the magic2 check to fail, forcing
sigreturn to silently fall back to "FX-only" mode. Upon return from the
signal handler, the process's extended state is reset to initial values
instead of being restored, leading to silent data corruption.

The original commit cited commit d877550eaf2d ("x86/fpu: Stop
relying on userspace for info to fault in xsave buffer") as
justification to stop relying on userspace for the magic number check.
However, these two changes are fundamentally different. The last one
only changed how much memory the kernel ensures is paged-in before
running XRSTOR to prevent an infinite loop. It did not change the signal
frame format or how the layout is validated.

Reverting this change restores the use of fx_sw->xstate_size for
locating magic2 and restores the necessary sanity checks, ensuring that
the signal frame remains self-describing and portable.

Cc: stable@vger.kernel.org
Acked-by: Chang S. Bae <chang.seok.bae@intel.com>
Fixes: dc8aa31a7ac2 ("x86/fpu: Refine and simplify the magic number check during signal return")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 arch/x86/kernel/fpu/signal.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
index c3ec2512f2bb..20b638c507ca 100644
--- a/arch/x86/kernel/fpu/signal.c
+++ b/arch/x86/kernel/fpu/signal.c
@@ -27,14 +27,19 @@
 static inline bool check_xstate_in_sigframe(struct fxregs_state __user *fxbuf,
 					    struct _fpx_sw_bytes *fx_sw)
 {
+	int min_xstate_size = sizeof(struct fxregs_state) +
+			      sizeof(struct xstate_header);
 	void __user *fpstate = fxbuf;
 	unsigned int magic2;
 
 	if (__copy_from_user(fx_sw, &fxbuf->sw_reserved[0], sizeof(*fx_sw)))
 		return false;
 
-	/* Check for the first magic field */
-	if (fx_sw->magic1 != FP_XSTATE_MAGIC1)
+	/* Check for the first magic field and other error scenarios. */
+	if (fx_sw->magic1 != FP_XSTATE_MAGIC1 ||
+	    fx_sw->xstate_size < min_xstate_size ||
+	    fx_sw->xstate_size > x86_task_fpu(current)->fpstate->user_size ||
+	    fx_sw->xstate_size > fx_sw->extended_size)
 		goto setfx;
 
 	/*
@@ -43,7 +48,7 @@ static inline bool check_xstate_in_sigframe(struct fxregs_state __user *fxbuf,
 	 * fpstate layout with out copying the extended state information
 	 * in the memory layout.
 	 */
-	if (__get_user(magic2, (__u32 __user *)(fpstate + x86_task_fpu(current)->fpstate->user_size)))
+	if (__get_user(magic2, (__u32 __user *)(fpstate + fx_sw->xstate_size)))
 		return false;
 
 	if (likely(magic2 == FP_XSTATE_MAGIC2))
-- 
2.54.0.746.g67dd491aae-goog

