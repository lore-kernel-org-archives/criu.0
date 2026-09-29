Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8533A0E99
	for <criu@lists.linux.dev>; Tue, 29 Sep 2026 23:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.197
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790724388; cv=none; b=JLbATZ1qONXMrXlB6DPkWxd5cT0uo2PtGK/50v00Z9yG4KfA7T0hIzUGUJdoosiSK9z1BtqwPoGYxlJEnXHkm7abxep9y7H4Zr2sDGYNDjExNlmvtA2Khrc7dAOaijJ4k64aROpLl6rhgivdu88rqcXaNw9rAB/q4gVfQbz9kC8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790724388; c=relaxed/simple;
	bh=tSh75QPcfog1DneI/ac3y54u2JUwSin9wbd+ya/11xQ=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=AJhqmpFbp2DA6FfgJHLRaRkwGWd9vGgsjInhexcdniixiwnJ/BIIownwXKQsS1z5SM5azdnsV7nxGj6yX2Wk9EX5REeMe6GBaWhI4IZUabnxWXruEisSpEl9/wQmUcT5ftwbhoz2DMtEYYMcAPH2DG3TTQAoJZYTkOQjKIiydQ0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=odNfLET5; arc=none smtp.client-ip=209.85.167.197
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="odNfLET5"
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c9ade8cfe1so1979450b6e.0
        for <criu@lists.linux.dev>; Tue, 29 Sep 2026 16:26:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1790724385; x=1791329185; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=st0YkXN12FtAQZuzndZdHnlJpw+XRRoOUg1nK/46Ke8=;
        b=odNfLET5ctyaCd8T6tZfzxzJTlBMy5thb7APZEyZKUdvGRExhR/eP0JURZLkoex8As
         BY92x6yKg6fDOP+R1ifqk/UNjYveYCGPfiE/wFLuHQ1IR4B+EynW/n99rSzmjErnDkTj
         wrNVWk5nohy975XG/yH3bgvxmGHCStJG5t6EuycKdv0E1j5aGY/KdXTj6lABa3IxIjSW
         K9kyqk87ogwOpUiYEz5mvRs+F9YQuCQqBsAwzSlvR273Z9xWkYtqBZsiXvKw9mm6XLpN
         fyXm3wFJpGXCbwYfxEBlsU1Ive/pQxOVFQXKbwAFTPhwB4tbxss4IVRtJzey+2ZANyYi
         3RLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790724385; x=1791329185;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=st0YkXN12FtAQZuzndZdHnlJpw+XRRoOUg1nK/46Ke8=;
        b=00KJVKTSSfIGIXf7TCrElcZeJOk97Ve6ioh5rQfJQn3D+DQApWk2DxvWZverfgndS8
         Ji2cbIvvHma92EjBrx6Qm51w0ImETExW/mSx2OTT7fAA/8+JtunaJKc2SiCZpvK2O3sm
         wpKCwikalx7DLU63PnWXF6Yos5bAFYaORS+kBdC4bwzJrx8YwGpvGvMPJPxF97tnqtrD
         +yploqGy6qKzN96ejVMNEukdkZqV4tI9wX5acRjp+VDaSaZf0OO8Wo15+C1q0yT8O7si
         zw2IcAO4aiB64zgORxVpfMcKJi7nJEW9P0ab/iqZ8Jek3L3QAuHkIBr89n5qUM9xP1hc
         r4bA==
X-Forwarded-Encrypted: i=1; AKwUvBzghMixqgJg8jsZK+VJ0pnp1nYhH8oD9FsW5hD1Lxc/jF+EwhN6CVNFdD4bAUIq+iHZA773@lists.linux.dev
X-Gm-Message-State: AFuF++mTSnRZl5EiqwdfiJ76bx3aEsCSnVMvG5fr7UGAfxblAhDc0lFs
	cUeVl4QY6Wq+0Z5mngcRXReKiMFFXOOhcY1wDcp+QilrEjG+KI6fWwhc9/LLx63m/eMnzwpDBNT
	k+7nqog==
X-Received: from iobr11.prod.google.com ([2002:a05:6602:a18b:b0:9c7:32fe:9e50])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6903:b0:4b3:7baa:f944
 with SMTP id 5614622812f47-4edd2756f15mr2883096b6e.2.1790724384916; Tue, 29
 Sep 2026 16:26:24 -0700 (PDT)
Date: Tue, 29 Sep 2026 23:26:19 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.0.rc1.315.gc6ed9934b7-goog
Message-ID: <20260929232621.3745312-1-avagin@google.com>
Subject: [PATCH 0/2] x86/fpu: Allow restoring signal frames with larger xstate_size
From: Andrei Vagin <avagin@google.com>
To: Borislav Petkov <bp@alien8.de>, "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

When a process is checkpointed on one machine and restored on another
(e.g., via CRIU during container/process migration), any signal frame on
its stack carries the xstate layout of the source CPU.

Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
buffer") enabled restoring signal frames created on CPUs with a smaller
xstate_size than the destination host's default. However,
check_xstate_in_sigframe() still enforces that a signal frame's
xstate_size must not exceed the current task's fpstate->user_size.

This restriction prevents migrating a process from a CPU with more
enabled xstate features to a CPU with fewer features, even when the
process has not actively used any of the unsupported features. Because
the actual set of active features is recorded in the XSAVE header
(XSTATE_BV) and validated during restoration, a larger xstate_size is
safe to restore as long as all active features are present in the
intersection of frame and task features and the buffer is large enough
for them.

Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>

Andrei Vagin (2):
  x86/fpu: Allow restoring signal frames with larger xstate_size
  selftests/x86: Check restoring FPU state with larger xstate_size

 Documentation/arch/x86/xstate.rst                  |  10 +-
 arch/x86/kernel/fpu/signal.c                       |  31 +++++-
 .../selftests/x86/sigframe_fpu_portability.c       | 118 +++++++++++++++++++--
 3 files changed, 143 insertions(+), 16 deletions(-)

-- 
2.55.0.1082.g2b9226bbc0-goog

