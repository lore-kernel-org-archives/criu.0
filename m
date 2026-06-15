Received: from mail-oi1-f202.google.com (mail-oi1-f202.google.com [209.85.167.202])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8193AE1B4
	for <criu@lists.linux.dev>; Mon, 15 Jun 2026 19:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.202
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781552246; cv=none; b=jlEjGazaMciKv6eObtkD1QITyRq8qeafqfrduZX0ksqlPE57qMWRgNYGBtr/Gfoi2dsZDdU5nE0RcLSmLOal+1mDsTEMiJ1Wa3/SUEQKPgEL9/03/ivD6OyEorI4NfOkElFbncwzbayss2bgCc21KzeE593aDMd3++bZ0/0Bt94=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781552246; c=relaxed/simple;
	bh=GATAbFM5bc+/2pU3aaR44YPFgNPsTAtp56hf372cirE=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=YgagsNPZ+sU4wxRn6VzuMA8yht5EmWnu2I9h9ftGAaMiEvaYHfhFQ10XewHoncgrUtP2PchXgkH5ta26it3gGR0MG4QLMpYCg+NebzM5+SMKiUjcTvk2R5EIqfZs2Iiwa4UW4qdv8aqO8O9GNJC7gqEuEHXz70YxT5uTIALAeRQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=oEeeOXt3; arc=none smtp.client-ip=209.85.167.202
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="oEeeOXt3"
Received: by mail-oi1-f202.google.com with SMTP id 5614622812f47-486a24852ddso7016223b6e.1
        for <criu@lists.linux.dev>; Mon, 15 Jun 2026 12:37:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1781552244; x=1782157044; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:from:to:cc:subject:date:message-id:reply-to;
        bh=MzrWl3jZB9JQWvUiqGPCXH0DTxZYSfaBSOYpTUfasuU=;
        b=oEeeOXt3YlBlreE+t7xH9PWnZvTUS1+lr/R4IsN1RLbo5sQY3vuo1Czwkcnbw73dnJ
         dIf/Y+atzaHRHKtSdDXtaaTn1it4qHqIlDPyjYsMdpXJXi3ixVIAa0R1phrA1NqynUfn
         w7pIrsKsPenkPxEyJHLorqzuurwbhpi6bsPGC7ZwWW8gTTSiP4WRZf5+SnxIlvhMNRYC
         0zj6MjBMU6T8McxT9lJIQn3jcNEueVaeqMIauUS5P1mgnmis3TsVt5y52CZkhJ25nyb2
         Lk5cDi/MLjf31Z6ZFD7W0nLP3o1/km8gBi1X69qW+RbS5pVDzYbfOXDMW/tTIcPCj19E
         zqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781552244; x=1782157044;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=MzrWl3jZB9JQWvUiqGPCXH0DTxZYSfaBSOYpTUfasuU=;
        b=TgTfFKBEj2gVFP2nqwpNE1HhrcEM3D2gE+owWXbck2XG0ByJGYfDjx5Lm7NKXbK6IH
         EQwLCWTyaCOctN0Kk/sOwRH1M9/ZdAu/vAgW1eiLmZg71CWehByh3kZWte9z10EnuKNo
         huuQnq+wIlhSUaRr80pTYEDUPAsPQUrtbkHIbmZM6cDIbCWU/goXTveFtL+B4DdUZmm3
         /UMlw+886f7TofWq2xxSLRxk4Tsy2Lah+DLyO9rjZsxoMzu8Bc7LeJVfceFJWhvc7O1H
         yrWgrDKZvbBHbljUcnsWdCrDsgSmxIrIOC5+AxoaGxCr8C5++0PrA561JQ9KFMtm57Xn
         4svA==
X-Forwarded-Encrypted: i=1; AFNElJ+7kyEz7Svq+p9bpt0dlHZn/hzysKr+dOVwmXeKcjanMbVvd4aqsZj/zy5GE5OhrXtMtX2b@lists.linux.dev
X-Gm-Message-State: AOJu0Yymh0WESLDH5kHryvOjSrABQKBu/Fix/ClMcOiT112tUFaXhJJx
	0i41FfG74lAIwCuuaDN/sX5N8k80FN9N5ZPTuUzYq/XB7+d8kmGyz8aramwcsWyIMCfCYAgDtn6
	yDN/8+Q==
X-Received: from iosk20.prod.google.com ([2002:a5d:97d4:0:b0:96a:6cf8:4cc2])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1999:b0:467:58e:5d73
 with SMTP id 5614622812f47-4884c059035mr406906b6e.19.1781552243544; Mon, 15
 Jun 2026 12:37:23 -0700 (PDT)
Date: Mon, 15 Jun 2026 19:37:07 +0000
In-Reply-To: <20260615193716.1843340-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com>
X-Mailer: git-send-email 2.54.0.1189.g8c84645362-goog
Message-ID: <20260615193716.1843340-2-avagin@google.com>
Subject: [PATCH 01/10] x86/fpu: Document signal frame portability
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

The x86 signal frame is designed to be self-describing, with the
'xstate_size' field in the software-reserved bytes indicating the actual
size of the context. This design is required for portability, allowing a
signal frame created on a system with a specific set of xstate features
to be restored on a machine with a different (larger) set of features.

Document this contract in the uabi headers and Documentation/. This
requirement is critical for checkpoint/restore tools like CRIU, which
should be able to migrate processes across machines with heterogeneous
FPU capabilities. Note that portability is generally limited to CPUs
from the same vendor (e.g., Intel vs. AMD) due to potential differences
in xstate layouts.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 Documentation/arch/x86/xstate.rst      | 13 +++++++++++++
 arch/x86/include/uapi/asm/sigcontext.h | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/Documentation/arch/x86/xstate.rst b/Documentation/arch/x86/xstate.rst
index cec05ac464c1..facd97b26bf1 100644
--- a/Documentation/arch/x86/xstate.rst
+++ b/Documentation/arch/x86/xstate.rst
@@ -172,3 +172,16 @@ are extended to control the guest permission:
 
 Note that some VMMs may have already established a set of supported state
 components. These options are not presumed to support any particular VMM.
+
+Signal Frame Portability
+------------------------
+
+The signal frame is designed to be self-describing and portable. This is
+especially important for checkpoint/restore tools like CRIU, which may restore
+a process on a different host than where it was checkpointed. A signal frame
+created on a machine with fewer CPU features can be successfully restored on a
+machine with more CPU features.
+
+Note that signal frame portability is generally guaranteed only between CPUs
+from the same vendor. Different vendors may use different offsets for the same
+xstate features in the xsave area, making frames incompatible between them.
diff --git a/arch/x86/include/uapi/asm/sigcontext.h b/arch/x86/include/uapi/asm/sigcontext.h
index d0d9b331d3a1..d52313345f21 100644
--- a/arch/x86/include/uapi/asm/sigcontext.h
+++ b/arch/x86/include/uapi/asm/sigcontext.h
@@ -34,6 +34,19 @@
  * fpstate+extended_size-FP_XSTATE_MAGIC2_SIZE address) is set to
  * FP_XSTATE_MAGIC2 so that you can sanity check your size calculations.)
  *
+ * The xstate_size field indicates the actual size of the xstate context
+ * (including the fxregs_state and xstate_header). This size is used in
+ * conjunction with the pointer to the xstate context to locate
+ * FP_XSTATE_MAGIC2. Note that on 32-bit systems, the fpstate pointer points
+ * to a legacy struct fregs_state (112 bytes) that precedes the xstate
+ * context, so the xstate context starts at fpstate + 112. This makes
+ * the signal frame self-describing and portable: a signal frame created on a
+ * machine with a certain set of xstate features can be restored on a machine
+ * with a different (larger) set of features, as long as the latter supports
+ * all features present in the frame. Note that this portability is generally
+ * limited to CPUs of the same vendor, as different vendors may use different
+ * xstate layouts.
+ *
  * This extended area typically grows with newer CPUs that have larger and
  * larger XSAVE areas.
  */
-- 
2.54.0.1189.g8c84645362-goog

