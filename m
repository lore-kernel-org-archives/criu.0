Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B2935DA78
	for <criu@lists.linux.dev>; Tue,  8 Sep 2026 04:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.71
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1788842074; cv=none; b=Bu2XfF1N9YdshUMeHCDADP5E86/dLCXJPybZbT3IfUaiHSeCzQuvmay0aR2LoAmQwXQTwevlk6Gyy59PxPxQUJZ0/aDxZOQ5VUCgeZc4AkfwW39NXcNiL+vxaxCO2FoUw2M9XSitCAykiBGZsFK6eKmcfBWXo7ZP2aqO5W4/LPg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1788842074; c=relaxed/simple;
	bh=164QcSZmAnJEEBekgQ/lXM+cAUZTJpkw3Ju3gu9ebjs=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=Ske8LHNrnmkaJ2iiS8uGOghx8YqtBpGNCPayxfv2xUwuxaS+bLdvvBPP85Av1y/YiuGUf3efUToCIjjXP8f955Fzf0f8TMgRURe2O1Ra4U6fKuNifaCP2Q7OT05mCWj1AYH4eaPhBUAj0gl1ktfuxQ6KYnR932HxPFO9U+KQ9gU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=jQMG1p8l; arc=none smtp.client-ip=209.85.210.71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="jQMG1p8l"
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-7f1ddcd241aso7318857a34.0
        for <criu@lists.linux.dev>; Mon, 07 Sep 2026 21:34:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1788842070; x=1789446870; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+CAXnDlq8Fddwa0koCOvX7W+lYybD5g3FsmKlhtE5zY=;
        b=jQMG1p8lwGzBl5oW6eCw0J2MroJfT58EFekW6FHfhno8DgXca2XPd3QkIODjJzW1OS
         pJPZNKXguOcouWwyvdtB7i7w/tMzwevwVCEcjZ6+mfUTipCygmpLxILtBR1HTmxaYoNV
         +TPALkAOSO/az6yf+nRT466JTr/s16W3GY7KdoMSry6KNlKeqb++SkPvFkryxV0GQPCQ
         hTL0wGUD8xHbLrESlc21zyYONTl1sDjQozXDOUwwVjywGv0//8mWyO8yJruHUmd3nNh2
         bVLmt/ErfEqdOvAetEc7qvd/mdrX1zgtvqmaLIb2x73xramBIOyszxEsp0DdIIyHpJFO
         oORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1788842070; x=1789446870;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+CAXnDlq8Fddwa0koCOvX7W+lYybD5g3FsmKlhtE5zY=;
        b=dbfRuGIQBp2dNYxeFjVN4q5U9nO5T7NG3ycn68QN6aRgTQJIisy7Uk1ITIWhO8JI5s
         /Jc+9vaw/PQ2S+7uFaRFAaLNj1SRx6bldDCCoI1kTeWA9fQgaHEMIHZcbW0+L56yOU8U
         WRLIyyKvv6n0hSIuqDfeq1eZApp4IE0Kf2XuNN1xw85S8jtG+Y/hFnOloFhqfn9gCgEk
         +W2awrqHKsj4pZ2otYknmGjg3t4iSnxhQCMXyxIPM4K/lH9RiZA9fn1Ru+nur7WSPLrS
         2I8wwu1WyL322bPvBFAl3j50fiHMVYkOKmxgPBbu1tmHyMmgXz4x/u6UVbzBgQ0AMBW/
         Ajew==
X-Forwarded-Encrypted: i=1; AKwUvBxESTiwPheKcaw8u7DV9Ag5XFQ8Xb3yOyjrWVhIVZJYdaBs8VHeRAu3Hk1pOfwXiSyL1D5A@lists.linux.dev
X-Gm-Message-State: AFuF++nD2vZiiegy2/rLX2rt8zLB2EH/OF7cOUFs0QWOwJ5rGFfn2g8o
	KWa21ysAlkfwBqw6KLlrDinx5BYOfKIJGkRTBVM2JOE1Cxqpexsm0Ng0mglqfsky86JEfzqBUHJ
	u70OjCg==
X-Received: from jabc19.prod.google.com ([2002:a05:6638:c213:b0:5ec:a601:5070])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1623:b0:6b6:2601:63df
 with SMTP id 006d021491bc7-6b6fa3dd918mr15931539eaf.11.1788842070116; Mon, 07
 Sep 2026 21:34:30 -0700 (PDT)
Date: Tue,  8 Sep 2026 04:34:20 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Mailer: git-send-email 2.55.0.979.g7e5102b832-goog
Message-ID: <20260908043427.1842515-1-avagin@google.com>
Subject: [PATCH v5 0/7] x86/fpu: Restore and reinforce signal frame portability
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

The x86 signal frame is designed to be self-describing. The xstate_size
field in the software-reserved bytes indicates the actual size of the
xstate context and is used by the kernel to locate the FP_XSTATE_MAGIC2
marker during signal return.

This design is required to provide portability of signal frames across
different machines. For example, a process checkpointed on a system with
fewer xstate features and restored on a system with more features will
have a signal frame on its stack that is smaller than the destination
host's default. By relying on the frame's internal xstate_size, the
kernel can correctly validate and restore such frames.

This series restores and improves signal frame portability. The goal is
to allow process migration across CPUs with heterogeneous FPU
capabilities, as long as the process only uses features supported by
both systems. This version addresses the original issues by pre-faulting
only the required size of the xstate buffer (rather than the default
task size), and includes cleanups requested by Ingo Molnar.

v5: Address Chang's comments:
  - Documentation:
    - Expanded Documentation/arch/x86/xstate.rst with a dedicated
      section describing struct _fpx_sw_bytes, 32-bit vs 64-bit frame
      layout differences, and architectural portability constraints.
    - Trimmed the comment in <uapi/asm/sigcontext.h> and added a
      reference to xstate.rst.
  - x86/fpu core:
    - Renamed the 32-bit helper to restore_from_ia32_fxstate() and
      inlined the remaining native path directly into
      fpu__restore_sig().
  - Selftests:
    - Consolidated the shrunk-frame and insufficient-size test cases.
v4:
    - Update documentation to describe architectural XSAVE layout
      constraints and feature repurposing (e.g. MPX vs APX).
    - The patch "x86/fpu: Allow restoring signal frames with larger
      xstate_size" will be sent in a separate series.
    - Address sashiko comments.

v3:
    - Include cleanups and refactoring of signal frame handling code
      as requested by Ingo Molnar.
    - Fix potential underflow in xstate_calculate_size()

v2:
    - Address sashiko comments.
    - 44eeff9bc467 ("Revert "x86/fpu: Refine and simplify the magic
      number check during signal return"") has been merged.

Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>

Andrei Vagin (7):
  x86/fpu: Document signal frame layout and portability
  x86/fpu: Clean up and rename variables in signal frame handling
  x86/fpu: Extract restore_from_ia32_fxstate() and clean up
    fpu__restore_sig()
  x86/fpu: Document reasoning of FX-only fallback
  x86/fpu: Fix potential underflow in xstate_calculate_size()
  x86/fpu: Pre-fault only required size of xstate buffer
  selftests/x86: Add tests for signal frame FPU portability

 Documentation/arch/x86/xstate.rst             |  55 ++++
 arch/x86/include/uapi/asm/sigcontext.h        |  14 +
 arch/x86/kernel/fpu/signal.c                  | 137 ++++++----
 arch/x86/kernel/fpu/xstate.c                  |   9 +-
 arch/x86/kernel/fpu/xstate.h                  |   2 +
 tools/testing/selftests/x86/Makefile          |   5 +-
 .../selftests/x86/sigframe_fpu_portability.c  | 246 ++++++++++++++++++
 tools/testing/selftests/x86/xstate.c          |  12 -
 tools/testing/selftests/x86/xstate.h          |  20 ++
 9 files changed, 438 insertions(+), 62 deletions(-)
 create mode 100644 tools/testing/selftests/x86/sigframe_fpu_portability.c

-- 
2.55.0.979.g7e5102b832-goog

