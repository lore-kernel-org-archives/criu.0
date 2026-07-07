Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F36B42087F
	for <criu@lists.linux.dev>; Tue,  7 Jul 2026 20:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.208.52
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1783456058; cv=pass; b=RPG/xvwuVv8wziAzSOtKbjshF+RxEF2AdGJMPXFufFIN3vrOOOZRRL8acxMA+haJja/z2tOYsHggYPKXS9+u7odDFDIOykInhNhUJon6mn6w6REY103C7VkWzKfwX1cMZCfWcQGGZQrKiWatVhJZ68Dy2YQ3ImtZhoLIJcHvbGI=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1783456058; c=relaxed/simple;
	bh=dIDYgseWL5KHLkdW7G/X2To+Eg+gPks9/EnmiTn7pyc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Dglz2m5UXiwDkkUR5C+WGNBODlWJa3+DodSce44Ft5uxm5n1YiYFd0W5b+FnkBXVpT3eOEv4CQboBHERWQTMtkUTzbpVRX5/yUM8bsxRKD1ldgYQKU0JjRlo/q4AJ7V8MWayUYsrmsE+vCJKmO09kUKYvBeNDJbB9bAi93Is2k4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=slUTQb8V; arc=pass smtp.client-ip=209.85.208.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="slUTQb8V"
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-69a45011a92so3058a12.0
        for <criu@lists.linux.dev>; Tue, 07 Jul 2026 13:27:37 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1783456056; cv=none;
        d=google.com; s=arc-20260327;
        b=h7d9SZ6d2GiCjwMV2XAVBnMTOIP9WJ0HOgDhX5BxttJ6iqN3z5bD9oM/RxcGsRMw/i
         iTCZyC4ogJ+md2uZIZv0Yk3dFoYJehiNoFXHxt6gheX0jGhBg7CTRnKnK2sJD6l8OrJT
         K/PZVXebmWXMWQZswvZl062VX7TCxk5mXIFvN2PWSdLH+NPtvlH+KQ8xjY620tLzzuku
         ivIbkc+2biVsmCCWnEJZLe82VZ59f99ST0SY5C9p5e9oar4EwnRshoouyd5u8/zpVWHO
         tTgmvuGOH/jloMjuAMal4qr4gsWH/qa/zO+aJbxDD9Up1G8by9buts6rGDkZW2VbAMLa
         DtcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CLBLWNPgxJJMkQyBqGbpTGjqCecLAI/+tUrtf50QYXw=;
        fh=RbJTaaEwF1OTTvC4UNnPtVwqQfSJsKHjbMTigfg2xlI=;
        b=ZcIS7uDE5srLgkNMe1ojtVaGip8GuiKtCLqT/N7ubehYTC4W/rXXCZ+u0bMl1u4Sc1
         2xad/j+iHMCAN4RUPuV8eEu/rzvm8lFQvLRZshK21zJOc8x4rcKad4DPCRc919OrJWMS
         9Y/VKpA0yhpRIUZiHoO2B2q0fg62uRm0iVkhBqSehSjodxkBVLNYOG0zkH+nHrAzz3L2
         /dN0t+GaUI6hMCJfO7ZGLWjrAEJcNLleC6yK0dMe6wwSlTZf26qlraDRjya4EVmb5ikX
         Ah9CG7bXndWu3S8VNV3YLJlAWRrO89ae1XWE8xMVUJgg4djoTQPbv9ew3eOS8EZbP1sc
         QgDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1783456056; x=1784060856; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CLBLWNPgxJJMkQyBqGbpTGjqCecLAI/+tUrtf50QYXw=;
        b=slUTQb8VO15UzbLuwEk86uLVLHZJTQ05mel2K76ZcPnWI2yAaCwBpqCurCCYpNLbZ+
         XUplBNbyBSVAqxssRhEhQJDCbmhLVzXV14hxeojsh/4tT57FKHgGZB2C3nIiAiMWtAYr
         srhYkHIoCkKGlp768xGl1KnIfqOB99vORHRXWiExgHyJHFcaKaWVw/NyFhKxGAWB7kjq
         4e1j9UFpaVAyD89Px1g3KjqqbR2638p/2QqgwA3/gLGJdk7tUZ4XYWwBFbITyrx5WTSZ
         3S2xim3Y1qz16Pp2TKRccKefqez3CwE5Y6UYX8AFNwmYFKUEwGwdCFU4JiJCGItW4n4H
         kQSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1783456056; x=1784060856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLBLWNPgxJJMkQyBqGbpTGjqCecLAI/+tUrtf50QYXw=;
        b=Xu2gu8i0gtz+ucIUMgofCDWT8mht6Dzk+t3A9BiOpx+8o5pip4LWw1Ope7qNIFZSQu
         hApkg/VtZpbTXZkJxDt6OOJfHt/alpdlC3T5JIxJveO8UbuJEPd1GJUkCvFWMiuDJ8XW
         429AP1aFZhrK7UMHTPrulBIWMNXD4dMgcwjaqYWX4PROVYDXUj7kyXLTlTlybBtF9CRg
         D5Ved0A730N8aavNxeickbHbxugR6pZIzQ1JtQ9tHK4BlkZyYHDm41XPH+8RgtumLK8k
         hjvxNCpI42r5McX1Hk7R2BNpS3zk3gwqXjAesAbqWIAI8vEi8NfwmrsRkjS7AkEBzgsC
         yh9w==
X-Forwarded-Encrypted: i=1; AHgh+RrdM+jlFlPHr9nYUu7+OJPV1Un2MTubyWfrSt0zcDISk2xO8nW7KSHAq/2nHDB6rMTlVRJ5@lists.linux.dev
X-Gm-Message-State: AOJu0YwH6tCU4X0zISpsNkCrGPyNoOaEnJa2catquVzKYEVModu7dLEb
	0AdKmGytHyce6RZQmZeb+j9JurXhrouB90tyFWWaQuIpZTk+6njBEo8sjH1YiLc7UXbrPr068aJ
	Kl7CuOHl6PQHpybUXsNgvhIfA1V00jVPCXc2/Uwf+
X-Gm-Gg: AfdE7cknZGwkuk+lxGN5YUbceBFKWYHaOM4t23K/dm+PBXuSBhoDjexrZu2u8CJ9fAK
	7/GEjDcYtee8vZA4Y1uPxrSCNSuQucWdGkuWk4fU98Tp5H2RMz1m5UtmLN4TC1Bs/7JAMY6YVsb
	H1an/7NxXZYb+iq/1Y40xDYVvZOqiee4xpDRT+/5AVvC2DGRdGExAbWPJIhS4pXaMyUbZ7SbmCW
	vSQEVZhj64pCq0Yld71L7keAjgXffz6QxGjOVMdCVWrTWVrQrMna1Wnn7ueTjMruUFhqLA=
X-Received: by 2002:a05:6402:21ce:b0:697:6207:bad9 with SMTP id
 4fb4d7f45d1cf-69a9129fabemr101027a12.2.1783456055186; Tue, 07 Jul 2026
 13:27:35 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com> <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com>
In-Reply-To: <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 7 Jul 2026 13:27:22 -0700
X-Gm-Features: AVVi8CcLnkyxqZqAxQ6HbkhFECBzbJJJ-LHssPpW500O5Wvn4pSLkjlPLVghya8
Message-ID: <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Jul 6, 2026 at 10:09=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 6/30/2026 5:48 PM, Andrei Vagin wrote:
> >
> > In our previous discussion, I explained why the state translation
> > approach doesn't solve the problem: in-flight signal frames on user
> > stacks cannot be translated. When a process is checkpointed while
> > handling a signal, there is an in-flight signal frame residing directly
> > on the thread's user stack. There is no way for userspace tools to
> > reliably discover arbitrary in-flight signal frames embedded in stack
> > memory.
> >
> > We want to support cases where processes using only cluster-wide
> > available features can be migrated from newer to older CPUs. If we
> > migrate from a newer CPU (larger default `user_size`) to an older CPU
> > (smaller `user_size`), enforcing `xstate_size <=3D fpstate->user_size` =
in
> > the kernel unconditionally rejects valid signal frames.
> >
> > An fpu translation mechanism already exists in CRIU to restore current
> > per-thread FPU states, making it possible to migrate workloads between
> > different CPUs even today. But there is always a risk that a process is
> > migrated at the wrong moment (while running inside a signal handler).
> > Without this change, failing the size check on that in-flight stack
> > frame can trigger a state corruption.  This patch eliminates that risk.
>
>
> So if I understand correctly, the intended usage model is a cluster of
> machines exposing a compatible set of xfeatures. Migration may occur in
> either direction (old -> new or new -> old), and the process image,
> including any inflight signal frames, is copied verbatim because
> interpreting or translating arbitrary signal frame is either impossible
> or at least not reliable.

You understand it right.

>
> >> With APX, userspace can no longer assume that a higher XSTATE componen=
t
> >> number implies a higher offset within the XSAVE image. Going forward,
> >> migration software will likely need a more robust approach that
> >> interprets the layout and transforms the image when moving between
> >> machines with different layouts. With such translation, maybe further
> >> relaxing the kernel-side checker isn't that needed.
> >
> > I think APX was designed to preserve backward compatibility cleanly. An=
d
> > I don't think that we rely on the assumption that a higher XSTATE compo=
nent
> > number implies a higher offset within the XSAVE image.
> > `xstate_calculate_size()` already finds the topmost feature by offset. =
The
> > only reason the kernel needs to know the required xstate size is to
> > correctly pre-fault the user memory buffer.
> >
> > While APX reuses the MPX space in the xsave state, it introduces a new
> > feature bit to indicate the presence of its state, which is really what
> > matters. The actual register state that gets restored depends on
> > `task_xfeatures` and the header's `xstate_bv`. Any attempt by XRSTOR to
> > restore a header containing unsupported feature bits in xstate_bv
> > generates a GP fault. This cleanly traps in restore_fpregs_from_user()
> > and fails out, triggering a SIGSEGV.
>
>

I don't think it strictly is required. Even if we mixed MPX and APX
machines in a pool, it would just mean that migrated processes should
not use either feature.

In reality, MPX was deprecated a long time ago, meaning processes
never have the BNDREGS and BNDCSR bits set in their XSTATE
headers. Furthermore, processes using APX states should never be
migrated to non-APX machines.

With this changes, the kernel will correctly reject signals frames with
MPX states on APX machines and vise versa. If a signal frame contains an
MPX state, it will be rejected on an APX machine because XCR0 will lack
the MPX bits, causing XRSTOR to trigger a #GP. The exact same thing
happens if a signal frame containing an APX state is brought to an older
machine. XRSTOR explicitly triggers a #GP exception if a bit in XCR0 is
0 but the corresponding bit in the xstate_bv field of the XSAVE header
is 1. This hardware enforcement occurs regardless of whether the target
bit is present in the requested-feature bitmap.

>
> >
> > I completely understand that some features may be deprecated in the
> > future, but I still believe that for non-deprecated features, component
> > offsets should be fixed across all CPUs within a vendor's family. If
> > this assumption is ever broken, even standard KVM live migration of
> > guest vCPUs would break.
> >
> > Sorry if I missed something. Maybe you can give an example of when
> > this change would work against us?
>
>
> With dynamic XSTATE, suppose a take has opted into a dynamic state and
> therefore carries a larger xstate_size, but it is migrated to another
> machine where the corresponding dynamic permission has not been
> requested. Since, according to the usage model, reliable interpretation
> of arbitrary signal frames is not possible, I assume the migration
> framework does not inspect each individual state to determine whether
> this is still in its init state or not.
>
> If that's the case, is there a possibility that meaningful dynamic state
> could be lost during migration?

Dynamic XSTATE components (like Intel AMX) require a process to
explicitly request permission via arch_prctl(ARCH_REQ_XCOMP_PERM, ...).
During the checkpoint, CRIU detects which dynamic features have been
enabled for each thread and saves this configuration as part of the
process image. During the restore, CRIU invokes arch_prctl() on threads
to request the identical dynamic XSTATE permissions. If the target
machine doesn't support a specific dynamic state, the restore will fail.

>
> More generally, if ever reconsidering the kernel's sanity checking, one
> concern I still have with this change is validation in the presence of
> unknown future feature bits. This series does not run into that problem
> in practice though.

I agree that signal frames containing any unknown xstates should be
rejected.

Thanks,
Andrei
