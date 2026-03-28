Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3442110E3
	for <criu@lists.linux.dev>; Sat, 28 Mar 2026 00:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.177
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774657300; cv=pass; b=Aas+hoPW2SlyWdLPfLqNCAENDBXK1eIea91B+ksCUYCQANzDinX3LJtSyey4SEpjWB7j2NcOIEe+w5pnQIIKz82rhjwcd0kxwqE6kLsxUTT40ZxYgrxLgFIJIyP001hL8laX2E9x/SHUsJ5U+Un1W9FcmmKX6LeLOAcrgy+siCI=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774657300; c=relaxed/simple;
	bh=vV5WV0HLSYcQy+A0cA2Js7gosI1iQQ3g9tIu/GBiDJ8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=GViNcXns0vJEighjuiTNArkHnXck3MnNqtk6AAFAMwIv/c7FPneGyyUuZ/vCmBgq0+Ayn29mHpXg9zfFpskyhHHqKCIirwMfeIJ1iiBZ8RX+wpFj3QuWOYa2dplL3d758ek5pxBKKMRoqPZKiZ8OIl3y36Tyy+W5o+LuFWLVqkg=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=e1IorBfJ; arc=pass smtp.client-ip=209.85.160.177
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="e1IorBfJ"
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-50b6c45781aso239241cf.0
        for <criu@lists.linux.dev>; Fri, 27 Mar 2026 17:21:39 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774657298; cv=none;
        d=google.com; s=arc-20240605;
        b=je0rknare8vpUhHIfmd8drzMy4nH1s4cfI3RCkNBn9k6IelDxgkQMxhXZp9Um5kBZo
         /MM7xsZOgROnPykH+GMwS5wBepwr2Jc2IH1Ly8EB05o2ozIJ6nOMwK9sGHtaqtQbKhhQ
         9+9fUZy0VWn2tSX12y5gCYIKQ44ZxUFklafsbXYBd1vROEqqU2ABZlFl9B7kT4nV2u4A
         386ERy9F/Et9RrS26TyTRyBFS5NQYsJJPfCR37tm30f9jPDKORA4/JM7p/Bfa8WkKDeA
         sTCKWnoJXjxLXgBSYHB8jDRJiCyhCtpwcxGqwQPTTE1jV25/DwUyBR2kDZCU4So0o1hq
         qtFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K9bPtEBHXKpRO9CjXfaCqUQKt7R+Gz6rl79/OVT+YNo=;
        fh=aV+C3NKSZNZVUNxY4KvlB0Z8hnVz+vINz8mxspSCCYM=;
        b=KLBWEbliy0xnDQY0hsks78yzcN7rQr4Uoaps8ZI+mId34/sgb02NXeUcf45w8NBT0R
         mLYE2Yl5ZapWjURtR+x2JudF1gc2GQLT3e22XeMBZMTEuUXKxMbhmXs7zL3rzDu3eiAX
         llYZvP48bZPdo28X3IsyTbXZqTbBYqHffeoqwcRKsOWpbw2b/RYKV4PMns0LoWHNkYps
         YvERNU1GJ+JLWG618oKE8ezgwViiP76Hz6YwgNpZ81zVnNwxmydfmVyfzAx5oWzPwKTZ
         IaORMmv8JoIgqEhvc4zxC8mQtOgqhXqo30UjKSXu6ZGbZMkB2FvdcuENWJV9cnTEUzi1
         o/JA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1774657298; x=1775262098; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=K9bPtEBHXKpRO9CjXfaCqUQKt7R+Gz6rl79/OVT+YNo=;
        b=e1IorBfJhD/MuRVOvrpdONkq7TrRFiFzvgqdS1/mCdcrllnRClA3JuwNflknk+0F5r
         eWyp5UtsHYUPjbmGWyLx4GlregwEtFoKSQzLHrxDXxvPgWe+m8zWDXaZcNu7+rOsW1SG
         bQkmnkdXOJWbbY4TVWm8c/k8402e+h7xwtQSWXR9r46sR7aYp9hnaJT7OQcD4CIjuXfb
         UiXJRbl8whUU8/gFHLqx5ILiVZg9mowsT9PLLmx3GAEH71ojWYE38hevvbyfZLCqf4dd
         UHRWvl5sUJ25lUli59ANcIk00qw6Wm2nAxf1u7FlAVdGhurGxFP40++rg2l5CYxqvI88
         pXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1774657298; x=1775262098;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=K9bPtEBHXKpRO9CjXfaCqUQKt7R+Gz6rl79/OVT+YNo=;
        b=Xa4o6wy6uBRyykFo9jmjle/TAXqo6nK8zprcedj8A9kJrBj22OAA+yD4vG9hQANa0N
         4q20J+ZuynICLdHyBaem2uNIIvNO1bQ/EBJLZ/tezhYvpzDRqMDnaFbKEdwFZ3k6pp1p
         COyGL0LJzL69Gt/nsWuTLRkolFSA9Ke8RHgytD05zCa2aisuHgjSFh2qBTcdkvGxG/L/
         n5EAyu2xlw9uS+NRSG+S16H9FcBZEEF4YY6DL60vw+bA0Yx0ZJRpzQqXIDKU396L2L0y
         6NqaTdC8nM3/F+1fwVBiOK8hfVXehnBrExKk/JpxgbvGLlqY/LtoujKpX1pHOiCiI3SM
         hEqQ==
X-Forwarded-Encrypted: i=1; AJvYcCWl3tB8mqwCFCOHxfB3JdxOxT+AdSwSZCBC5Y4MRFf1T+fbsOljcV05vIe9SPzdQPG/mhSE@lists.linux.dev
X-Gm-Message-State: AOJu0Yy1DSfqRBzFOnkaBuAo1T2VBjslBsRWcr8m+vkwemAyKRhbORAu
	cIFiOcPIQj3S8bakw4FdBHG3yHI338/C1BUdEbyXR8utmP7xrdqoB/X2Pe17XcQpXPfe5Uqqy+F
	3q3MH3BCrPgH9z9Zqqgx1ofwrFEDmhQu0BDTNgN3U
X-Gm-Gg: ATEYQzxgQZyM7pbkUQd6mFE5P1VGj+tvR74514hcWzOkNZ2qVHawJcjK2yg+H1Gcw0v
	+QicBcHlPPxv5tqKtGj7MuZyAPrFf2xszSMMJ+Fmdj3jBe/QrPaQKyO9w+RInyKpQ4M5oTtyBrn
	rKQTIitrwBtcvEqQhDKy0Nf0GHKUwwOCX088dCVl0GNI6i2N+3AHMgcDVQYwRGA5FCpSAKV2wy6
	BKIDmPCkn7dhkCrGR89d2Iu2halDe6qNYkEopjbdTwzgIXlmhd78Sq52bc4H02Dn39phKnIlLJ2
	0QYKezWOhtXQS7qJLA==
X-Received: by 2002:a05:622a:4c8e:b0:509:14f0:bff2 with SMTP id
 d75a77b69052e-50bb27f62edmr6416861cf.12.1774657297623; Fri, 27 Mar 2026
 17:21:37 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260323175340.3361311-1-avagin@google.com> <20260323175340.3361311-2-avagin@google.com>
 <acGEonF9I6sPA42B@J2N7QTR9R3.cambridge.arm.com> <acJnOB-rlyt-3jU4@willie-the-truck>
 <CAEWA0a7iR8YHooqXJfhersV6YhAXGMZDUhib3QQH5XGn=KNowA@mail.gmail.com> <acarA3sGKY4Acozw@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <acarA3sGKY4Acozw@J2N7QTR9R3.cambridge.arm.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 27 Mar 2026 17:21:26 -0700
X-Gm-Features: AQROBzAZx6vusK91xtphbHO0OyQ8WklBK8fprRQAhCkwYE-GzsBGKaet5s4vnp4
Message-ID: <CAEWA0a7AZiuy1F+0LDxtEtJpdu=zA-RKhPb1wcDMpy2tSMFO5g@mail.gmail.com>
Subject: Re: [PATCH 1/4] exec: inherit HWCAPs from the parent process
To: Mark Rutland <mark.rutland@arm.com>
Cc: Will Deacon <will@kernel.org>, Kees Cook <kees@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>, 
	Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>, 
	Linux API <linux-api@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Mar 27, 2026 at 9:06=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Tue, Mar 24, 2026 at 03:19:49PM -0700, Andrei Vagin wrote:
> > Hi Mark and Will,
> >
> > Thanks for the feedback. Please read the inline comments.
> >
> > On Tue, Mar 24, 2026 at 3:28=E2=80=AFAM Will Deacon <will@kernel.org> w=
rote:
> > >
> > > On Mon, Mar 23, 2026 at 06:21:22PM +0000, Mark Rutland wrote:
> > > > On Mon, Mar 23, 2026 at 05:53:37PM +0000, Andrei Vagin wrote:
> > > > > Introduces a mechanism to inherit hardware capabilities (AT_HWCAP=
,
> > > > > AT_HWCAP2, etc.) from a parent process when they have been modifi=
ed via
> > > > > prctl.
> > > > >
> > > > > To support C/R operations (snapshots, live migration) in heteroge=
neous
> > > > > clusters, we must ensure that processes utilize CPU features avai=
lable
> > > > > on all potential target nodes. To solve this, we need to advertis=
e a
> > > > > common feature set across the cluster.
> > > > >
> > > > > This patch adds a new mm flag MMF_USER_HWCAP, which is set when t=
he
> > > > > auxiliary vector is modified via prctl(PR_SET_MM, PR_SET_MM_AUXV)=
.  When
> > > > > execve() is called, if the current process has MMF_USER_HWCAP set=
, the
> > > > > HWCAP values are extracted from the current auxiliary vector and =
stored
> > > > > in the linux_binprm structure. These values are then used to popu=
late
> > > > > the auxiliary vector of the new process, effectively inheriting t=
he
> > > > > hardware capabilities.
> > > > >
> > > > > The inherited HWCAPs are masked with the hardware capabilities su=
pported
> > > > > by the current kernel to ensure that we don't report more feature=
s than
> > > > > actually supported. This is important to avoid unexpected behavio=
r,
> > > > > especially for processes with additional privileges.
> > > >
> > > > At a high level, I don't think that's going to be sufficient:
> > > >
> > > > * On an architecture with other userspace accessible feature
> > > >   identification mechanism registers (e.g. ID registers), userspace
> > > >   might read those. So you might need to hide stuff there too, and
> > > >   that's going to require architecture-specific interfaces to manag=
e.
> > > >
> > > >   It's possible that some code checks HWCAPs and others check ID
> > > >   registers, and mismatch between the two could be problematic.
> > > >
> > > > * If the HWCAPs can be inherited by a more privileged task, then a
> > > >   malicious user could use this to hide security features (e.g. sha=
dow
> > > >   stack or pointer authentication on arm64), and make it easier to
> > > >   attack that task. While not a direct attack, it would undermine t=
hose
> > > >   features.
> >
> > I agree with Mark that only a privileged process have to be able to mas=
k
> > certain hardware features. Currently, PR_SET_MM_AUXV is guarded by
> > CAP_SYS_RESOURCE, but PR_SET_MM_MAP allows changing the auxiliary vecto=
r
> > without specific capabilities. This is definitely the issue. To address
> > this, I think we can consider to introduce a new prctl command to enabl=
e
> > HWCAP inheritance explicitly.
> >
> > > Yeah, this looks like a non-starter to me on arm64. Even if it was
> > > extended to apply the same treatment to the idregs, many of the hwcap
> > > features can't actually be disabled by the kernel and so you still ru=
n
> > > the risk of a task that probes for the presence of a feature using
> > > something like a SIGILL handler or, perhaps more likely, assumes that
> > > the presence of one hwcap implies the presence of another. And then
> > > there are the applications that just base everything off the MIDR...
> >
> > The goal of this mechanism is not to provide strict architectural
> > enforcement or to trap the use of hardware features; rather, it is to
> > provide a consistent discovery interface for applications. I chose the
> > HWCAP vector because it mirrors the existing behavior of running an
> > older kernel on newer hardware: while ID registers might report a
> > feature as physically present, the HWCAPs will omit it if the kernel
> > lacks support.
>
> On arm64, the view of the ID registers that userspace gets *only*
> exposes features that the kernel knows about, as userspace reads of
> those registers are trapped+emulated by the kernel. On arm64 it's
> not true to say that something appears in those but not the HWCAPs.
>
> I understand that might be different on other architectures, and so
> maybe this approach is sufficient on other architectures, but it is not
> sufficient on arm64.
>
> > Applications are generally expected to treat HWCAPs as
> > the source of truth for which features are safe to use, even if the
> > underlying hardware is technically capable of more.
>
> I'm fairly certain that there are arm64 applications (and libraries)
> which check only the ID register values, and not the HWCAPs.
>
> Architecturally, there are features which are detected via other
> mechanisms (e.g. CHKFEAT), for which HWCAPs are also irrelevant. Even if
> that happens to be ok today, there are almost certainly future uses that
> will not be compatible with the scheme you propose.
>
> I don't think we can say "applications must check the HWCAPs", when we
> know that applications and libraries legitimately don't always do that.
>
> > Another significant advantage of using HWCAPs is that many
> > applications already rely on them for feature detection. This interface
> > allows these applications to work correctly "out-of-the-box" in a
> > migrated environment without requiring any userspace modifications.  I
> > understand that some apps may use other detection methods; however, the=
re
> > it no gurantee that these applications will work correctly after
> > migration to another machine.
>
> I think the existince of applications that detect features by other
> (legitimate!) means implies that there's no guarantee that this feature
> is useful and will remain useful going forwards.
>
> For example, what do you plan to do if an application or library starts
> doing something legitimate that causes it to become incompatible with
> this scheme?
>
> I don't want to be in a position where userspace is asked to steer clear
> of legitimate mechanisms, or where architecture code suddently has to
> pick up a lot of complexity to make this work.
>
> > > There's also kvm, which provides a roundabout way to query some featu=
res
> > > of the underlying hardware.
> > >
> > > You're probably better off using/extending the idreg overrides we hav=
e
> > > in arch/arm64/kernel/pi/idreg-override.c so that you can make your
> > > cluster of heterogeneous machines look alike.
> >
> > IIRC, idreg-override/cpuid-masking usually works for an entire machine.
> > We actually need to have a mechanism that will work on a per-container
> > basis. Workloads inside one cluster can have different
> > migration/snapshot requirements. Some are pinned to a specific node,
> > others are never migrated, while others need to be migratable across a
> > cluster or even between clusters. We need a mechanism that can be
> > tunable on a per-container/per-process basis.
>
> I think that's theoretically possible, BUT it will require substantially
> more complexity, to address the issues that Will and I have mentioned. I
> don't think people are very happy to pick up that complexity.
>
> There are many other aspects that are going to be problematic for
> heterogeneous migration. Even if you hide the HWCAP for a stateful
> feature (e.g. SME), it might appear in one machine's signal frames (and
> be mandatory there), but might not appear in anothers, and so migration
> might not work either way. Likewise, that state can appear via ptrace.

Hi Mark,

I understand all these points and they are valid. However, as I
mentioned, we are not trying to introduce a mechanism that will strictly
enforce feature sets for every container. While we would like to have
that functionality, as you and will mentioned, it would require
substantially more complexity to address, and maintainers would unlikely
to pick up that complexity. Even masking ID registers on a per-container
basis would introduce extra complexity that could make architecture
maintainers unhappy. There were a few attempts to introduce container
CPUID masking on x86_64 in the past.

In CRIU, we are not aiming to handle every possible workload. Our goal
is to target workloads where developers are ready to cooperate and
willing to make adjustments to be C/R compatible. The goal here is to
provide developers with clear instructions on what they can do to ensure
their applications are C/R compatible. When I say "workloads", I mean
this in a broad sense. A container might pack a set of tools with
different runtimes (Go, Java, libc-based). All these runtimes should
detect only allowed features.

Returning to the subject of this patchset: this series extends the role
of hwcaps. With this change, we would establish that hwcaps is the
"source of truth" for which features an application can safely use. Any
other features available on the current CPU would not be guaranteed to
remain available after migration to another machine.

After this discussion, I found that the current version missed one major
thing: there should be a signal indicating that hwcaps must be used for
feature detection. Since we will need to integrate this interface into
libc, Go, and other runtimes, they definitely should not rely just on
hwcaps by default, especially in the early stages. This can be solved
via the prctl command.  Libraries like libc would call
prctl(PR_USER_HWCAP_ENABLED). If this returns true, the runtime knows
that only the features explicitly listed in hwcaps should be used.

You are right, the controlled feature set will be limited to features
the kernel knows about. And yes, we would need to report CPU features in
hwcaps even if the kernel isn't directly involved in handling them.
Honestly, I am not certain if this is the "right" interface for that,
and I would be happy to consider other ideas. I understand that these
hwcaps will not work right out of the box, but we need a way to solve
this problem. Having a centralized API for CPU/kernel feature detection
seems like the right direction.

As for signal frame size and extended states like SVE/SME, we aware
about this problem.  However, it is partly mitigated by the fact that if
an application does not use some features, those states are not placed
in the signal frame. In the future, when we construct/reload a signal
frame, we could look at a process feature set for a process and generate
a frame according to those features...

Thanks,
Andrei
