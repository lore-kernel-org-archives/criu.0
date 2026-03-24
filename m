Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FB52F6562
	for <criu@lists.linux.dev>; Tue, 24 Mar 2026 22:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.181
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774390803; cv=pass; b=qcbIdZojCMLHVyoz22iXG6W5pbYrt0n4XbYosmeEBlWt45hn9CF/B2GEcW1PP3F2ZuV5+c5udOiOK/iVfu2cNqnMzXvmkh16wA+lBbeYSPQS0vR9OLMIllH2vucxwBjM1kkJZSFg8TzDIyrkfHEOpGHYSO8w7RoCV6dZxZXfCJA=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774390803; c=relaxed/simple;
	bh=4JK7FkcdBWpQuygpIDHYRhmKkIpeBpxTxQL3XC3cxXw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=DY+MABpprefbwkU8lTFfd587HRqeImYye4JNZueA7V9Ue9VEuCJY42Q4KSZgh4ffvTPX1//DVYuIL7YZ7B/wsPHNXlTdAv7gfM6CKb/ylXG5Bkgvy2tEiQYXpg1FA08cPRCWYpR3cnHwvZAwdMrJZFahRVtMCmng90wxrtD8kdU=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=WxQqdBig; arc=pass smtp.client-ip=209.85.160.181
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="WxQqdBig"
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-509062d829dso105031cf.1
        for <criu@lists.linux.dev>; Tue, 24 Mar 2026 15:20:02 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774390801; cv=none;
        d=google.com; s=arc-20240605;
        b=bM1hZpYOdsv3cZGz3MOmHKVcRs+D6+IngQh8QFzeXD5ec8QIvSLN0Z7B+XKWZy6CLq
         GJqZg1FBttwUad5JSgnNXFYuDl6nZWASwayHlWIkrDqcFwhRvnYHjWJi/nx55emJd6GA
         lORc1cCyZ86ZADRBa3tTo8MxJ8gCuuGS/70B8U+jJZRES93Z/Cbhv1Mi/hW+AsHlHC7z
         uwmxXpb8S9YuDYzcQZ/fFzK+H+rsMWN5zNjSV81qO/qEcxLdH0dGGtRiLGogfLPsfTAE
         ZYtXj1XZMBU1P/aAanFMpfNfgNb1oetN+vK6wgx0AheGp8yTp1aqYCJ88HdmJoTEhh6m
         GCzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iA0qEOtZ8sY0A4PQMCyKkXrxyPKJc9xjSndOAsg0m2c=;
        fh=OoLh515EQXUlITg38M91NVDN6qk+7BucPeAkH7AAOgo=;
        b=QtZY5nBk57Rl8Gj9aBoP/HvrCimy+6joTUGYMDfLsxt0dfORMIma/5GBJNy8go58Gm
         UkWepD8ix7d3TezHtwRPeUJbM9X5YlFoHK/z6jkTIbEwB934bU4ZTDXf+Z0wNnhVo33w
         HHShzTQUKQyBckrwurae41Q/+++tCi9mKF7D/s1ohy4m7+bLQXfQGgtJWvDJaLo+BVDf
         vZJJnK4Q6cNYW1Iz/Wnym3j7wsE8V73cvOvsptNK8uF58FBbe9JdxBLKTBaDjj5kGmfN
         zhuxy6YvLyfyWhMMKt5zT51RTM6KZ9A9z8TAhjVYPSal7Chp+bjMLYv3NQVl36QyAKOJ
         d9gA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1774390801; x=1774995601; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=iA0qEOtZ8sY0A4PQMCyKkXrxyPKJc9xjSndOAsg0m2c=;
        b=WxQqdBigtpMW4wjts2lB8GO0PMv5iQz38gGrlNsxXFTMZc2T9wBO1/i4sVjGaqQyEw
         vchNqK9Bu9yRy07geckOONzixTW0/IogmXOBfDaBUdaI4N9EiXG6NuiC7JuGvA/vKhKI
         WBBmnIG+VyG5ZhMah7dLEg6sbu6bkVm+cGQwXEAGcEF1L6J1HV9EfRuvMi31sNTbfmF7
         VK+Db2LvLgxEztDlJBQxs2eGafpeqixdbrvsA0EfJWU3OWoqVXmzm6TIfINjvzwruL8N
         MmKjmwmqCj+BRZldt4FGSJH3NkXtuNLrbkRxArzQATv/RM62i+LF+q7m5WjKr3N9tHIK
         E1fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1774390801; x=1774995601;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=iA0qEOtZ8sY0A4PQMCyKkXrxyPKJc9xjSndOAsg0m2c=;
        b=PRGzhMlB5Vt7CjB3OOpXk2UUNmmxeiHB2Z2IJsAk6dmP/zFQJJAFJye5uuTP/UdPz0
         y0WqeFDYLu8Ap1fGeGAnvkvHtYxP0s20KK5OBTpkZsOdTp3X1MlPzsNpbHE0hQ5JxHzv
         ZtS66SiUL6dtzVgS6agAnVqjHDC0BiUkYt8U32Q+yWYNsl3gmcFC5yB83/5beV5CFFJc
         WSmFWguLVh//9rOFhS9e/y7M+vZMav2qeeQwrR8anfdZ8TWkak0crZwPL4eaXr98KOrK
         hqgY/UVCJg1XJer4eaUL0ti/B4nfxQWASuFW2NP9W7TvnWxSKjX2RWqwfaEapEBB5p+u
         z0CA==
X-Forwarded-Encrypted: i=1; AJvYcCU+1g1LVlhzGJYJiapDkIyJK2cghBZEo+Tl+rIILSwqsM44lVY4PAa/9/EnQllXc+igHqgi@lists.linux.dev
X-Gm-Message-State: AOJu0Yyo4u6rSWw7rvhifZFaBLps46zBVgA9xpR+ZLHpwuFMWFdd+7G1
	ygXIl5bSTy/++pocDEbGgWCBrPjZWJ1hWtTbcwlb2Ron7bVyAZ3wGErPHAB5LYRsrwd+IYMMihx
	K3aKJ6MzU7hRol9FN4M5TyMBufXAzxykc6m0CFZwQ
X-Gm-Gg: ATEYQzwRQ7ZCzfXY0kszOOX0+7Q7F1ZrSCB0fiNEd1qp38SlEyiV02+velTP2kgTRUy
	M1Qef/j4p3yjPfDsoh0DIuwXLUhjmVSP3LLiBwg/OeD0g3Crwr5nAg8JDtDiTFGW2kaPjJrizIw
	QDrc0m/gpZSjpquekP2Xr3wBWMcUNKW7lrZ7Zn6OIIwY6TzyUmGWbNyap+EQZkE8HTbsqQAIH+W
	tNU1COkdpmEUg98I7XxUscmiLkhxGuHBsNh2/JQR5JsjsEyh3GLoGQqW/OXlxUZTTcJG/2IrTLi
	Bd2SN3Q=
X-Received: by 2002:a05:622a:a0b:b0:50b:4e90:44ae with SMTP id
 d75a77b69052e-50b83d9432fmr2305211cf.17.1774390800883; Tue, 24 Mar 2026
 15:20:00 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260323175340.3361311-1-avagin@google.com> <20260323175340.3361311-2-avagin@google.com>
 <acGEonF9I6sPA42B@J2N7QTR9R3.cambridge.arm.com> <acJnOB-rlyt-3jU4@willie-the-truck>
In-Reply-To: <acJnOB-rlyt-3jU4@willie-the-truck>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 24 Mar 2026 15:19:49 -0700
X-Gm-Features: AaiRm52g4xzDr5_5nSdTi4eazdyhs8piBH0WKAbvFvJLqkZfV7WhTKZGEWCKiO0
Message-ID: <CAEWA0a7iR8YHooqXJfhersV6YhAXGMZDUhib3QQH5XGn=KNowA@mail.gmail.com>
Subject: Re: [PATCH 1/4] exec: inherit HWCAPs from the parent process
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Cyrill Gorcunov <gorcunov@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>, 
	Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mark and Will,

Thanks for the feedback. Please read the inline comments.

On Tue, Mar 24, 2026 at 3:28=E2=80=AFAM Will Deacon <will@kernel.org> wrote=
:
>
> On Mon, Mar 23, 2026 at 06:21:22PM +0000, Mark Rutland wrote:
> > On Mon, Mar 23, 2026 at 05:53:37PM +0000, Andrei Vagin wrote:
> > > Introduces a mechanism to inherit hardware capabilities (AT_HWCAP,
> > > AT_HWCAP2, etc.) from a parent process when they have been modified v=
ia
> > > prctl.
> > >
> > > To support C/R operations (snapshots, live migration) in heterogeneou=
s
> > > clusters, we must ensure that processes utilize CPU features availabl=
e
> > > on all potential target nodes. To solve this, we need to advertise a
> > > common feature set across the cluster.
> > >
> > > This patch adds a new mm flag MMF_USER_HWCAP, which is set when the
> > > auxiliary vector is modified via prctl(PR_SET_MM, PR_SET_MM_AUXV).  W=
hen
> > > execve() is called, if the current process has MMF_USER_HWCAP set, th=
e
> > > HWCAP values are extracted from the current auxiliary vector and stor=
ed
> > > in the linux_binprm structure. These values are then used to populate
> > > the auxiliary vector of the new process, effectively inheriting the
> > > hardware capabilities.
> > >
> > > The inherited HWCAPs are masked with the hardware capabilities suppor=
ted
> > > by the current kernel to ensure that we don't report more features th=
an
> > > actually supported. This is important to avoid unexpected behavior,
> > > especially for processes with additional privileges.
> >
> > At a high level, I don't think that's going to be sufficient:
> >
> > * On an architecture with other userspace accessible feature
> >   identification mechanism registers (e.g. ID registers), userspace
> >   might read those. So you might need to hide stuff there too, and
> >   that's going to require architecture-specific interfaces to manage.
> >
> >   It's possible that some code checks HWCAPs and others check ID
> >   registers, and mismatch between the two could be problematic.
> >
> > * If the HWCAPs can be inherited by a more privileged task, then a
> >   malicious user could use this to hide security features (e.g. shadow
> >   stack or pointer authentication on arm64), and make it easier to
> >   attack that task. While not a direct attack, it would undermine those
> >   features.

I agree with Mark that only a privileged process have to be able to mask
certain hardware features. Currently, PR_SET_MM_AUXV is guarded by
CAP_SYS_RESOURCE, but PR_SET_MM_MAP allows changing the auxiliary vector
without specific capabilities. This is definitely the issue. To address
this, I think we can consider to introduce a new prctl command to enable
HWCAP inheritance explicitly.

>
> Yeah, this looks like a non-starter to me on arm64. Even if it was
> extended to apply the same treatment to the idregs, many of the hwcap
> features can't actually be disabled by the kernel and so you still run
> the risk of a task that probes for the presence of a feature using
> something like a SIGILL handler or, perhaps more likely, assumes that
> the presence of one hwcap implies the presence of another. And then
> there are the applications that just base everything off the MIDR...

The goal of this mechanism is not to provide strict architectural
enforcement or to trap the use of hardware features; rather, it is to
provide a consistent discovery interface for applications. I chose the
HWCAP vector because it mirrors the existing behavior of running an
older kernel on newer hardware: while ID registers might report a
feature as physically present, the HWCAPs will omit it if the kernel
lacks support. Applications are generally expected to treat HWCAPs as
the source of truth for which features are safe to use, even if the
underlying hardware is technically capable of more.

Another significant advantage of using HWCAPs is that many
applications already rely on them for feature detection. This interface
allows these applications to work correctly "out-of-the-box" in a
migrated environment without requiring any userspace modifications.  I
understand that some apps may use other detection methods; however, there
it no gurantee that these applications will work correctly after
migration to another machine.

>
> There's also kvm, which provides a roundabout way to query some features
> of the underlying hardware.
>
> You're probably better off using/extending the idreg overrides we have
> in arch/arm64/kernel/pi/idreg-override.c so that you can make your
> cluster of heterogeneous machines look alike.

IIRC, idreg-override/cpuid-masking usually works for an entire machine.
We actually need to have a mechanism that will work on a per-container
basis. Workloads inside one cluster can have different
migration/snapshot requirements. Some are pinned to a specific node,
others are never migrated, while others need to be migratable across a
cluster or even between clusters. We need a mechanism that can be
tunable on a per-container/per-process basis.

>
> On the other hand, if munging the hwcaps happens to be sufficient for
> this particular use-case, can't it be handled entirely in userspace (e.g.
> by hacking libc?)

CRIU often handles workloads with a mix of runtimes: some linked against
glibc, some against musl, and others like Go that bypass libc entirely.
CRIU is mostly used to handle containers that can run multiple processes
possible based on different runtimes. It means available cpu features
should not be only specified for one runtime, they have to be passed
across different runtimes. I think the pure userspace solution is near
infeasible in this case.

Thanks,
Andrei
