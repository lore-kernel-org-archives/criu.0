Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7605474E
	for <criu@lists.linux.dev>; Mon, 17 Aug 2026 04:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.71
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786940459; cv=none; b=D/BrA7PskubSnj6Ml4a7LnRldLa+s4os7bYYZRGewaRbY2Yh40s/xsTcKPNTnR4mbGFo7Dsrzgj0jCpFljwNBk9xl6x23x9LRUpO/Urj9u6AnvvLst3Ao9yQnJfxR21t7UB75eVi348kwoYvRus6ZRzAyjNO2of5tpVIZ3FdnHU=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786940459; c=relaxed/simple;
	bh=a8gFujA8Bs5nsQfKBIWsepKRRJUrGzW7hYMzDrFsXcg=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=I47PqJ4vXHhLvJC/lupHtC1qh63b23lHKs0i+Cb3hzDgHkPm6mbNH4m0zjgHpQBuY45Z4kon9XaK7qgUQMYyj8adrYqqDFNQ+xHOYMH0hTFeehn/98hMnEi6ZedUcSpe8QW2iK3sooq1JxQFlwXCNjKK8qWN2CENnJsfi70Z/Ug=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=Jsgd+1tT; arc=none smtp.client-ip=209.85.160.71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="Jsgd+1tT"
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-448d51840c4so1997754fac.1
        for <criu@lists.linux.dev>; Sun, 16 Aug 2026 21:20:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1786940456; x=1787545256; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZUnYZgWelpqyOWb6p64DuzNqG2Pdc5MDPeSyZ3QwG4=;
        b=Jsgd+1tTgV9EGIqfNMdNRmTG4xaavsJP7GpZMe51Bx4NwOwWrkOd3l3Wg3qxFkktcx
         qA3OYMFJilewwmELrkLqaPPyuGG8RhfOB1N4eGt8T/TSDhNFRW6oy5sRoObS3AnWcNPb
         g59yHBwHitMpgsPQYdzSU8N1QxxE21KJyPmk5xgxzkKUjGZhh7h+06/VM+SH45PiY9Sm
         lIbUZ58ZOK/KqlWMX84HcHGHBwOuaL4LHJ/5dGBBIoQRX88IdB8PBcvg/VvWOEZv3FSb
         JuT+p7/K4LzL3UEHkYM99E2kAQcuczHNdFBbV4Rkw6i/4Cowgfx/n+jAyEbe9cLN5/g9
         +sQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1786940456; x=1787545256;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZUnYZgWelpqyOWb6p64DuzNqG2Pdc5MDPeSyZ3QwG4=;
        b=tZnST6c7IC81euRmkKltjuSxRJYbbmkMUIHmrkVVKcFKqsO0XSBOTkI4HOk0UN0pwm
         2wP/SpGYYeTJ8J1o0hXMTT9Ua2WwRd5A9e6adh9NOBWWZ99KEarz1/+k0NgubmN1wa/v
         6t/sBlZYJP0LBhBQPkTS03Y3BW7TiTNnPiJHc1xICxYG+oZzRc0XbqarrCinEfzGUbF2
         e15PpJZw5MrnnnYV6C5gics/TT8UCUPh9qiZM1lFBTY70H543RwRSpdvY1+yjRl1F65t
         LnvsNFh/ZYfi1gH1AEU1b+tohi/75cQ55ITOPBO7BfZeFsTf31c8GHMoyQQSyCiLY/Z8
         jNLg==
X-Forwarded-Encrypted: i=1; AHgh+RoB09D8EvCfKM8Kly392dNILnLxB/lxSbCLDttihzivqVf72qStDCL2UPnRLraGSP+kPRPV@lists.linux.dev
X-Gm-Message-State: AOJu0Yx/37PiYpOZUKfx4VC3+LyU2ghfIWnsfdx6cttXLy2YF7Gh5Gwb
	IT8e6YzbWdygcWi/7DlAZK/LTDNwg6+/ZLXa/b8e9MKXmg+xf7ufTbgdNoA3V5Lw/D8CzDg+rOH
	Y62LZ8g==
X-Received: from iowk17.prod.google.com ([2002:a05:6602:2d91:b0:9a7:ea14:7cf5])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1ca8:b0:6b0:fcdd:2da7
 with SMTP id 006d021491bc7-6b0fcdd349amr9134321eaf.7.1786940455898; Sun, 16
 Aug 2026 21:20:55 -0700 (PDT)
Date: Mon, 17 Aug 2026 04:20:40 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Mailer: git-send-email 2.55.0.691.gc56d675ccc-goog
Message-ID: <20260817042048.1579415-1-avagin@google.com>
Subject: [PATCH v4 0/8] x86/fpu: Restore and reinforce signal frame portability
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

Andrei Vagin (8):
  x86/fpu: Document signal frame portability
  x86/fpu: Clean up and rename variables in signal frame handling
  x86/fpu: Split __fpu_restore_sig to extract compat path
  x86/fpu: Document reasoning of FX-only fallback
  selftests/x86: Add a test for signal frame FPU portability
  x86/fpu: Fix potential underflow in xstate_calculate_size()
  x86/fpu: Pre-fault only required size of xstate buffer
  selftests/x86: Add a sigframe insufficient xstate_size test

 Documentation/arch/x86/xstate.rst             |  16 ++
 arch/x86/include/uapi/asm/sigcontext.h        |  17 ++
 arch/x86/kernel/fpu/signal.c                  | 130 ++++++++---
 arch/x86/kernel/fpu/xstate.c                  |   9 +-
 arch/x86/kernel/fpu/xstate.h                  |   2 +
 tools/testing/selftests/x86/Makefile          |   5 +-
 .../selftests/x86/sigframe_fpu_portability.c  | 229 ++++++++++++++++++
 tools/testing/selftests/x86/xstate.c          |   5 -
 tools/testing/selftests/x86/xstate.h          |  12 +
 9 files changed, 378 insertions(+), 47 deletions(-)
 create mode 100644 tools/testing/selftests/x86/sigframe_fpu_portability.c

-- 
2.54.0.1189.g8c84645362-goog

