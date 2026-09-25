Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A80B4DD3AE
	for <criu@lists.linux.dev>; Fri, 25 Sep 2026 16:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.198
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790353503; cv=none; b=l7xGpuDP1h1+F/mZlk8dbS80jiOhUkJ/J0UXRypIUpcrWvluoMwZikyXelPT3A3iMJ4uYFQZSf4dx/35CgXtN5PGIn8+39sdtc2lZMz5YJHJZ6jT0kBs57HwHy/OhJDoIvTvtc+PtD+fKxslikX4WqgcMd0q7a0PB1YVA+FzS8g=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790353503; c=relaxed/simple;
	bh=4RpkI8KfXMOOmHjyMtN5zyDz4IiUQsJHKpCFwvHuwUI=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=ETiYTieYuh5fini7+4YArh6JG1jWobzaJDb7rBapSz+2ri+SdF560jOq5E6F7SM2Q2/F2BcoOvUK/2x/Ym0a2XFJa0l224T2VUet6NdH7Zm9IaC5QNq7Wtzlz+0DcfZTsOMrAwN9a5Nc0WMRHUHXwKUtnCR61zO5dGo5XVROw7Y=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=R1XALvW9; arc=none smtp.client-ip=209.85.167.198
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="R1XALvW9"
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so1082843b6e.1
        for <criu@lists.linux.dev>; Fri, 25 Sep 2026 09:25:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1790353500; x=1790958300; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=naZNUXTORfsHf0bPiWPQFHA5ELE5DP9iIGnMiQwp+lA=;
        b=R1XALvW9IxylTrZl5ttbFqyxX9m6FgVvo/letf7U41PBFN83gimA6qiDTWdUW87cYw
         WqCp6LWZGhkCs18PyoWTUTfmP9fFGm7efEGFhdSwgfeinVGMZl12MriNN3RLT+oE6nXa
         DKB/fpiuIcKdXD+GQjM3ABjQtU51TwaCqaRFcf2PC9l8N5xZO98i/B1apzc1cV08NyOL
         aM8tCybEKthHq6Xh4R6FnFwUT8BqUth6ZpZAc6DAPPeR3QMIZ4ppXjCDWcfG59jv8uxj
         KtxGRC8H281DGLkES4XSe8t1c5cldX+Qgy23t4PXMBTXeB1KBMXqyIitaaeSHMrfnfJl
         CExA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790353500; x=1790958300;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=naZNUXTORfsHf0bPiWPQFHA5ELE5DP9iIGnMiQwp+lA=;
        b=tRGTfaY1EbRdC16crqPfmXrmCt/TP9EWZfPAWuUG99dHmlYTT1L8K5c+9DmIkcTKHx
         K2tgvPr0OiXzx1cLX99mWP0MDlgeilPKg6w/03TS9qRsyL8W+iq28TgCa4lGoXC3bwft
         JCAjbfkTqqNL8Cw0nJH45XVxS9R7yckoAyvjMLs8QFllHF8rSCqyr8crW/1dxVS4FK/e
         QJveAc+ix42vC87wF63HiEe5CcYZAhAqO+X7pA5bRrb6G//uTe+2Pt3JPL/UhqFwSw22
         qnqLisR2DqmLbxD3h2UOHgpWcaefncLeiDGqA264eehpe/Xvzb6V9Dz+ja1qJN8SUyUQ
         TCyA==
X-Forwarded-Encrypted: i=1; AKwUvBwl2B3fuRlqev7SxeEtm2w0iZHuQ+2RGJ0wd/OGIyRXthV7tSqJTxE73/KtaWN4j16up1kl@lists.linux.dev
X-Gm-Message-State: AFuF++kkXQM5KT8VtZS895IeaYsGUBM3xbdoiRJ3niKaBkewn5Vcnmei
	JxVnN0yh0kAD2l1TFh4YAyze8WADS6x9ILU6VuRBPRITZqnytB5zhuZVUARj9+3CXHfYhHtTUiJ
	w+30yfg==
X-Received: from iobhz13.prod.google.com ([2002:a05:6602:694d:b0:9c4:b532:6de3])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2213:b0:489:5d05:552c
 with SMTP id 5614622812f47-4dc5a2b9effmr2884513b6e.18.1790353500183; Fri, 25
 Sep 2026 09:25:00 -0700 (PDT)
Date: Fri, 25 Sep 2026 16:24:49 +0000
In-Reply-To: <20260925162454.1403405-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260925162454.1403405-1-avagin@google.com>
X-Mailer: git-send-email 2.56.0.rc1.315.gc6ed9934b7-goog
Message-ID: <20260925162454.1403405-4-avagin@google.com>
Subject: [PATCH 3/7] x86/fpu: Extract restore_from_ia32_fxstate() and clean up fpu__restore_sig()
From: Andrei Vagin <avagin@google.com>
To: Borislav Petkov <bp@alien8.de>, "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

When restoring an FPU signal frame for a 32-bit or IA32-compat task on
FXSR-enabled systems, a legacy 32-bit FP frame is present alongside the
FX/XSAVE frame. Because the legacy FP frame duplicates the FP state
portion of the FX/XSAVE frame, for backward compatibility it is treated
as the source of truth, and its state is folded into the FX/XSAVE state
before restoring the registers.

Currently, most of __fpu_restore_sig() is dedicated to handling this
32-bit legacy/compat fpstate, while the native direct restore path lives
in restore_fpregs_from_user(). Having the compat handling intermixed
with the main signal restoration flow makes it tricky to quickly see
what code is doing what.

Extract the 32-bit legacy/compat FPU restore handling into a separate
helper function, restore_from_ia32_fxstate(), and inline the remainder
of __fpu_restore_sig() directly into fpu__restore_sig().

Reviewed-by: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Reviewed-by: Chang S. Bae <chang.seok.bae@intel.com>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 arch/x86/kernel/fpu/signal.c | 56 +++++++++++++++++++++---------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
index cd7db6dc819b..b9dcd0cd0e41 100644
--- a/arch/x86/kernel/fpu/signal.c
+++ b/arch/x86/kernel/fpu/signal.c
@@ -325,32 +325,26 @@ static bool restore_fpregs_from_user(void __user *buf, u64 xrestore_mask, bool f
 	return true;
 }
 
-static bool __fpu_restore_sig(void __user *buf_f, void __user *buf_fx,
-			      bool ia32_fxstate)
+/*
+ * Restore FPU state from a signal frame when a legacy 32-bit FP frame
+ * (buf_f) is present.
+ *
+ * The legacy FP frame duplicates the FP state portion of the FX/XSAVE
+ * frame (buf_fx). For backward compatibility, the legacy FP frame is
+ * treated as the source of truth, and its state is folded into the
+ * FX/XSAVE state before restoring the registers.
+ */
+static bool restore_from_ia32_fxstate(void __user *buf_f, void __user *buf_fx,
+				      u64 xrestore_mask, bool fx_only)
 {
 	struct task_struct *tsk = current;
 	struct fpu *fpu = x86_task_fpu(tsk);
 	struct user_i387_ia32_struct env;
-	bool success, fx_only = false;
 	union fpregs_state *fpregs;
-	u64 xrestore_mask = 0;
-
-	if (use_xsave()) {
-		struct _fpx_sw_bytes fx_sw_user;
-
-		if (!check_xstate_in_sigframe(buf_fx, &fx_sw_user))
-			return false;
-
-		fx_only = !fx_sw_user.magic1;
-		xrestore_mask = fx_sw_user.xfeatures;
-	} else {
-		xrestore_mask = XFEATURE_MASK_FPSSE;
-	}
+	bool success;
 
-	if (likely(!ia32_fxstate)) {
-		/* Restore the FPU registers directly from user memory. */
-		return restore_fpregs_from_user(buf_fx, xrestore_mask, fx_only);
-	}
+	if (!IS_ENABLED(CONFIG_X86_32) && !IS_ENABLED(CONFIG_IA32_EMULATION))
+		return false;
 
 	/*
 	 * Copy the legacy state because the FP portion of the FX frame has
@@ -450,10 +444,11 @@ static inline unsigned int xstate_sigframe_size(struct fpstate *fpstate)
 bool fpu__restore_sig(void __user *buf, int ia32_frame)
 {
 	struct fpu *fpu = x86_task_fpu(current);
-	void __user *buf_fx = buf;
+	bool success = false, fx_only = false;
 	bool ia32_fxstate = false;
-	bool success = false;
+	void __user *buf_fx = buf;
 	unsigned int size;
+	u64 xrestore_mask;
 
 	if (unlikely(!buf)) {
 		fpu__clear_user_states(fpu);
@@ -482,10 +477,25 @@ bool fpu__restore_sig(void __user *buf, int ia32_frame)
 		success = !fpregs_soft_set(current, NULL, 0,
 					   sizeof(struct user_i387_ia32_struct),
 					   NULL, buf);
+		goto out;
+	}
+
+	if (use_xsave()) {
+		struct _fpx_sw_bytes fx_sw_user;
+
+		if (!check_xstate_in_sigframe(buf_fx, &fx_sw_user))
+			goto out;
+
+		fx_only = !fx_sw_user.magic1;
+		xrestore_mask = fx_sw_user.xfeatures;
 	} else {
-		success = __fpu_restore_sig(buf, buf_fx, ia32_fxstate);
+		xrestore_mask = XFEATURE_MASK_FPSSE;
 	}
 
+	if (ia32_fxstate)
+		success = restore_from_ia32_fxstate(buf, buf_fx, xrestore_mask, fx_only);
+	else
+		success = restore_fpregs_from_user(buf_fx, xrestore_mask, fx_only);
 out:
 	if (unlikely(!success))
 		fpu__clear_user_states(fpu);
-- 
2.56.0.rc1.315.gc6ed9934b7-goog

