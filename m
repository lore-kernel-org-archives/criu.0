Received: from mail-oo1-f74.google.com (mail-oo1-f74.google.com [209.85.161.74])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC862BD02
	for <criu@lists.linux.dev>; Tue, 26 May 2026 20:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.161.74
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1779828656; cv=none; b=WkTGmwmEeAhL05yT9nf/B8XUXC08x3LHuGtIfS2+SnKdoPFqp4haJdniwNAgmWBIXZ626SyGQ6tTC3apu+aNDYZjnf41G835wV5aeEeG6lNhjArlez7j114nkYUpItasQjHyv8TpDZuzTL9F80Ap33IUHGSDPQo2164rgtiVr20=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1779828656; c=relaxed/simple;
	bh=yoyYwMYp1qoHxLbhTN0BQ1ug08qyGUsO4fUrk6FwVNI=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=dqFiPP2gyMUVEBqYqWON5kcWU9lvrEQm9HDMra2EIVj0VQCgNW/wXuylkM5q/p6JIcehZvzN73sq9TRCT97aQQbxKgdB7JdQCEVJ7HwgdQxi1BD7osYOGsX+ZjlmiuE0KD4aLd6uWW9Y0c3wnVxba/j4QDW15HmNixvLbDfVEko=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=lhCzB7dy; arc=none smtp.client-ip=209.85.161.74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="lhCzB7dy"
Received: by mail-oo1-f74.google.com with SMTP id 006d021491bc7-69d0a1cb4a1so25010142eaf.0
        for <criu@lists.linux.dev>; Tue, 26 May 2026 13:50:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1779828653; x=1780433453; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:mime-version:date:from:to:cc:subject
         :date:message-id:reply-to;
        bh=bgowfC4kqQx/I4gFOq2eJ2b2aCeSQ97PVASb5xhES2s=;
        b=lhCzB7dyHQqHUjxov8hUOifn9sJF/ZCHFferdipu0zcHbXdFAgzfl2/vjhImhCc9Gc
         QSLi1xgbiBwrMfzMVBvjpnZ0JTw+mHJchlsidpgeZUFGjTTXvwlYpQlY8/nRh8IWr/h6
         c4VT+6sVSN/OKoK0tX6IU100vYQ86EfEUNpaBjAk+Ahmaj50NtrLyuT6LwVfBxnxXXCT
         IOlLNrECdbdAvTKTOUpXERc5PoKCY/SERxeayXMI+eOv2zPWqGWUAuPOx47LQsAhAn59
         vyGvLO8x4HDcJ+jyn12Zt7QvwEe3M5YiHS++gL3udT7IjYGAumdyTI9C6Orfx3ZX714U
         H/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1779828653; x=1780433453;
        h=cc:to:from:subject:message-id:mime-version:date:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=bgowfC4kqQx/I4gFOq2eJ2b2aCeSQ97PVASb5xhES2s=;
        b=KwlACUsZnB1N5OvWAxtlC9499ERosjtMbxoguo2iutZldNJcENr9hUeuEHXriYVN/j
         Ca8p6fhL6Vc8kbOoCYjQbdHxEAnBQ7bfUdxX1WdabJRNqkQKFhjcrqNYvZGDwbTmfMyS
         v9dNIuN6/uoK6nf3c07Nj8+4o1Gm13rXt/VrOZXHdgpyMkPR3ZxVkbHRwL2GTZAsZzOP
         WsoTbfnI16pyPGIkf+13LyULbL9xkBqeQjCBetLpS/w9r++vHEg62SHWrGvSxbVE5w/v
         2KKjmUM4Be/dMyh3co1X/+cqIqcclfa5hBCY8JJxu+8/mEbZmb36VZkc4CUUm9RFthBy
         /dXg==
X-Forwarded-Encrypted: i=1; AFNElJ/TCU9+8+5QZiX0v3c+OGobIRrQAm5apjrPIAr+CBUOjZuR2heysGzeUQAm1NqbouazIgTO@lists.linux.dev
X-Gm-Message-State: AOJu0Yz5CV5JVqzu7jzwJKyn3h3fTrCr3RWuXVdfnIACUs+PcSJUF0Li
	JVK2tjlfde2iSo2ZFEizlRswpgrWJ/wnWnEd1OZu1T70iwZCegGOoNHvTsIVWZ8uPNu5CxSkjjw
	fQASn8w==
X-Received: from jabhq13.prod.google.com ([2002:a05:6638:6f8d:b0:5de:a525:83e6])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:983:b0:696:1cbd:27b2
 with SMTP id 006d021491bc7-69d7ec42e11mr9062301eaf.29.1779828653239; Tue, 26
 May 2026 13:50:53 -0700 (PDT)
Date: Tue, 26 May 2026 20:50:42 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Mailer: git-send-email 2.54.0.746.g67dd491aae-goog
Message-ID: <20260526205047.3339490-1-avagin@google.com>
Subject: [PATCH 0/5] x86/fpu: Restore and reinforce signal frame portability
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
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

This series addresses a regression introduced in commit dc8aa31a7ac2
("x86/fpu: Refine and simplify the magic number check during signal
return").

Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>
Cc: "Chang S. Bae" <chang.seok.bae@intel.com>

Andrei Vagin (5):
  Revert "x86/fpu: Refine and simplify the magic number check during
    signal return"
  x86/fpu: Document signal frame portability
  selftests/x86: Add a test for signal frame portability
  x86/fpu: Add consistency check between xstate_size and xfeatures
  selftests/x86: Add a consistency test for signal frames

 Documentation/arch/x86/xstate.rst             |  14 +-
 arch/x86/include/uapi/asm/sigcontext.h        |  13 +-
 arch/x86/kernel/fpu/signal.c                  |  36 +++-
 arch/x86/kernel/fpu/xstate.c                  |   2 +-
 arch/x86/kernel/fpu/xstate.h                  |   2 +
 tools/testing/selftests/x86/Makefile          |   5 +-
 .../selftests/x86/sigframe_portability.c      | 189 ++++++++++++++++++
 tools/testing/selftests/x86/xstate.c          |   5 -
 tools/testing/selftests/x86/xstate.h          |  12 ++
 9 files changed, 260 insertions(+), 18 deletions(-)
 create mode 100644 tools/testing/selftests/x86/sigframe_portability.c

-- 
2.54.0.746.g67dd491aae-goog

