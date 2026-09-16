Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9254D3CC7D6
	for <criu@lists.linux.dev>; Wed, 16 Sep 2026 23:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.70
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1789601004; cv=none; b=CTUBYpXlokOdAFQ12wOPyqSc4sOPzxX6mJRnzyWKojvygThXRGlaA7CnzJrgr8KwqXA08fipt8SDX29GLZYf177fNlzCXCGVM2QJoB4gIAKwFM44jJzgV9tZP/it2H1ycQAJdTwAOTh/PPJgnlnWcsB9uUxT9lJTnDZ/Itev4gY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1789601004; c=relaxed/simple;
	bh=lmzy9PmENJFchGq9+VMyZLm7rZhb6PbTGTXhsAicIyE=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=rapP0tRPdBNuUXZRPMXkB6rbdIWv1Ud6x4jI7+qFt52qe3XQhXUBQ2YCY2Lcf2/PaX/J6GC2Dv1ITgqQ64O6EYFNTrn3D2j4zHrmiSJKHTBluD3VlQZtKpucF9tHtYwrnJfP2nQIThhaXC7xu0fZ6HiR9hKF71/+JyOj6QKgwas=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=WU+RwGrO; arc=none smtp.client-ip=209.85.210.70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="WU+RwGrO"
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8050554892dso589752a34.2
        for <criu@lists.linux.dev>; Wed, 16 Sep 2026 16:23:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1789601001; x=1790205801; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpDStlFMnwPFtqTx5sgyKul3FKBcXTV71LkraBHXvfg=;
        b=WU+RwGrOl4y81oSzqBPp56EJ7cNFtaGGxpNQJu0GfxuG4HYfB7HVJb81KQuVv0Z4if
         zRh40DO5h+2R2gDXukV0PR73PkHTPP1SvoonEo1A6Jzho0o9glZOVjVXOUu1CAn9nN7S
         GQH/n+CL0Fqv77+BAn/V9z919TPRu4nr4ng3PmsLAlNIoQTXqn793K2w+pfN03xwiMEW
         +GFLL8bdG12YqoRv1lv+eUBjO4nOtd1JS4XZ2nEF93K3on3XoEp9XCZ2jSoL7r5tDtlp
         hd66JzqlDeNuZb8TA5oOBT9C29yVqEnkISl0D8wgV8ypcB+DrUIeuptKOiYat4nXwIrA
         AtDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1789601001; x=1790205801;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpDStlFMnwPFtqTx5sgyKul3FKBcXTV71LkraBHXvfg=;
        b=e8jI3Xi5umQR1BBDd4xH+IgdlVrhnvwumQOgSw70ZyQp6R40V6oTdm95obPxzWyVy3
         uo3/Zp5yNJreU9vdJfY3osGsXhP0LUjxjX1kXbYEqBnFDzv10LwSPLaDYRIFh/9AKDdc
         PWwYqJrTTt/EJZHVAzUfLNkJnYhMq240zZ9aliXPanwVdOrP+Ord/JblsfjaD+1pFFXp
         r8S6XgjPw/lfEOsmQPpRdagdzLIT3Y4vhU1q85g2Psl1xyxVKDGX7hEW9LQUGPfqV+Q8
         H0AR15OeJdgQAX7kFT48EQv5wprhcHTHiAwO6jquK2K1c3W4f6YzB6rig+f/DHb/hanU
         kV+A==
X-Forwarded-Encrypted: i=1; AKwUvBw9J8EMg5/T5E4kroIo//cR3DHpdyECcbRnX9fOWrutkcpDTzsGtqO6ozRSjLdKBjCY7YiQ@lists.linux.dev
X-Gm-Message-State: AFuF++kFy6aT+jQ9Ce4uRlxQ63w8h/k4fg1U9vYAFyapELJKH+2w1OXy
	tnIuPc+trumkYnBo5lP21GzznyKehbgcTfnZEnMHUtiipfE7yJFPc4AgwxteEV8FP53my/SyIHg
	KrIYjvA==
X-Received: from oaccg22-n1.prod.google.com ([2002:a05:687c:2296:10b0:46a:ebe4:ef8])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1529:b0:6c0:f6be:e524
 with SMTP id 006d021491bc7-6c7d53f1ecbmr3839022eaf.69.1789601001293; Wed, 16
 Sep 2026 16:23:21 -0700 (PDT)
Date: Wed, 16 Sep 2026 23:23:04 +0000
In-Reply-To: <20260916232310.490786-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260916232310.490786-1-avagin@google.com>
X-Mailer: git-send-email 2.55.0.1082.g2b9226bbc0-goog
Message-ID: <20260916232310.490786-2-avagin@google.com>
Subject: [PATCH 1/7] x86/fpu: Document signal frame layout and portability
From: Andrei Vagin <avagin@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"

The x86 signal frame is designed to be self-describing, with the
'xstate_size' field in the software-reserved bytes indicating the actual
size of the context. This design is required for portability, allowing a
signal frame created on a system with a specific set of xstate features
to be restored on a machine with a different (larger) set of features.

Reviewed-by: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 Documentation/arch/x86/xstate.rst      | 54 ++++++++++++++++++++++++++
 arch/x86/include/uapi/asm/sigcontext.h | 15 +++++++
 2 files changed, 69 insertions(+)

diff --git a/Documentation/arch/x86/xstate.rst b/Documentation/arch/x86/xstate.rst
index cec05ac464c1..e2944f744255 100644
--- a/Documentation/arch/x86/xstate.rst
+++ b/Documentation/arch/x86/xstate.rst
@@ -172,3 +172,57 @@ are extended to control the guest permission:
 
 Note that some VMMs may have already established a set of supported state
 components. These options are not presumed to support any particular VMM.
+
+Signal Frame Layout and Portability
+-----------------------------------
+
+The signal frame is designed to be self-describing and portable. This is
+especially important for checkpoint/restore tools like CRIU, which may restore
+a process on a different host than where it was checkpointed. A signal frame
+created on a machine with fewer CPU features can be successfully restored on a
+machine with more CPU features, but not vice-versa.
+
+Signal Frame Software Reserved Bytes
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+On CPUs supporting XSAVE, bytes 464..511 in the 512-byte FXSAVE/FXRSTOR frame
+are reserved for software use and contain ``struct _fpx_sw_bytes`` (defined in
+``<uapi/asm/sigcontext.h>``)::
+
+    struct _fpx_sw_bytes {
+        __u32 magic1;
+        __u32 extended_size;
+        __u64 xfeatures;
+        __u32 xstate_size;
+        __u32 padding[7];
+    };
+
+- ``magic1``: Set to ``FP_XSTATE_MAGIC1`` (``0x46505853U``) if an extended
+  xstate context is present; 0 for a legacy frame.
+- ``extended_size``: The total size allocated on the stack for the frame,
+  measured from the ``fpstate`` pointer. In 32-bit signal frames, this also
+  includes the 112-byte legacy FPU state prefix of ``struct _fpstate_32``.
+- ``xfeatures``: The mask of xstate features saved in the frame.
+- ``xstate_size``: The actual size of the xstate context for the enabled
+  features (including the 512-byte FXSAVE area and the 64-byte XSAVE header).
+
+The kernel uses ``xstate_size`` in conjunction with the pointer to the xstate
+context to locate the ``FP_XSTATE_MAGIC2`` (``0x46505845U``) marker right after
+the xstate context (at ``xstate_context + xstate_size``). In 64-bit signal frames,
+the ``fpstate`` pointer points directly to the xstate context. In 32-bit signal
+frames (including 32-bit compat tasks on 64-bit kernels), the ``fpstate``
+pointer points to ``struct _fpstate_32``, which contains the 112-byte legacy
+FPU state followed by the 512-byte FXSR state (and any extended xstate). Since
+there is no standalone UAPI structure defined for just the 112-byte legacy
+state, the xstate context starts at ``fpstate + 112`` (and ``extended_size``
+spans the entire allocation from ``fpstate``).
+
+Portability Constraints
+^^^^^^^^^^^^^^^^^^^^^^^
+
+Signal frame portability is constrained by the architectural XSAVE layout.
+Restoration is supported only if the destination host supports all features
+present in the frame and uses matching component offsets and sizes for them.
+While layout compatibility is generally maintained across CPUs from the same
+vendor, differences can occur across vendors or if the XSAVE space of a
+deprecated feature (e.g. MPX) is repurposed for a newer feature (e.g. APX).
diff --git a/arch/x86/include/uapi/asm/sigcontext.h b/arch/x86/include/uapi/asm/sigcontext.h
index d0d9b331d3a1..cff01406c0f4 100644
--- a/arch/x86/include/uapi/asm/sigcontext.h
+++ b/arch/x86/include/uapi/asm/sigcontext.h
@@ -34,6 +34,21 @@
  * fpstate+extended_size-FP_XSTATE_MAGIC2_SIZE address) is set to
  * FP_XSTATE_MAGIC2 so that you can sanity check your size calculations.)
  *
+ * The xstate_size field indicates the actual size of the xstate context
+ * (including the 512-byte FXSAVE area and the 64-byte XSAVE header struct
+ * _header). This size is used in conjunction with the pointer to the xstate
+ * context to locate FP_XSTATE_MAGIC2.
+ *
+ * In 64-bit signal frames, the fpstate pointer points directly to the xstate
+ * context. In 32-bit signal frames (including 32-bit compat tasks on 64-bit
+ * kernels), the fpstate pointer points to struct _fpstate_32, which contains
+ * the 112-byte legacy FPU state followed by the 512-byte FXSR state (and any
+ * extended xstate), so the xstate context starts at fpstate + 112.
+ *
+ * This makes the signal frame self-describing and portable across machines
+ * with different xstate features. See Documentation/arch/x86/xstate.rst
+ * for details on signal frame portability and its architectural constraints.
+ *
  * This extended area typically grows with newer CPUs that have larger and
  * larger XSAVE areas.
  */
-- 
2.55.0.1082.g2b9226bbc0-goog

