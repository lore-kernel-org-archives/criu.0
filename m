Received: from mail-il1-f170.google.com (mail-il1-f170.google.com [209.85.166.170])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F91C1D5AD4
	for <criu@lists.linux.dev>; Sat, 26 Jul 2025 21:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.166.170
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753563694; cv=none; b=bfNGwwesGPFF+CiTxDXBkkYRWCJEr7rq1dQGkKCMBuRfNrnWSxWLRNQFNAZCXXZUSlMJtI4r8jb0uwdY4BQNzB449Y7lLGjM91OQKtwp4Gw7t9d3gM42Mp5GJKXM/eJV4DSPkFrO5Cmqsg0etsMCAdBTsaGfc/rDufCVpw9t1/Q=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753563694; c=relaxed/simple;
	bh=GOOK+NKSqEawB65E8IgBt4psR5xQS3I+Ix0GnU5cvbk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=IXNaWlzvM9FHC3Hq57cqDY1PLzrgY4xxhlNs1CFbar65TSQ9rtMxnPm+Ok+irjQAQLIPGnYtUdtOcUCFUEqiUlL4t7XEhZU7Au48iBPPlUIoXq4BltW8xjlPpdowB/KjifqtsY7/RWe7n6DH+8q5Fczdm8iju4MLbBoed/6v82I=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=obTqCas2; arc=none smtp.client-ip=209.85.166.170
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="obTqCas2"
Received: by mail-il1-f170.google.com with SMTP id e9e14a558f8ab-3df371e1d29so116405ab.0
        for <criu@lists.linux.dev>; Sat, 26 Jul 2025 14:01:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1753563692; x=1754168492; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=9x4fJxfKzaOWGYLSu6UptUSjwhrzaz0p9fgAriJd8/o=;
        b=obTqCas2FluS5xGarmgvYcMQUGNjtWkqnWQCohzTy+d4isFArPoIHe6kfEBO44U+74
         MR4g5xV/b1j2jnFyhMShfUWtQpaT8HJi/TuXemmsV5msbtUOaOaZCP9D15PLl4PMOwka
         zPvnu6olqR9U+4nUrxAUrRp1ZcyyUXkvbQAqGJMSe7nSLBPdOe03P9lBjfE2QkARap4z
         PvIXnKebhlwzJ/F1UNp3YfJB8aXdLcMhTOeHBsK50NjCxTDWhyf8AzR0QMzht73Hxpet
         6wkApkEs4vkecFIVbgVDZg+J8MdRpq9bxDbej44Q0eOep4l6QvaiAcwfXsyU4mxzkjaU
         dDwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753563692; x=1754168492;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=9x4fJxfKzaOWGYLSu6UptUSjwhrzaz0p9fgAriJd8/o=;
        b=Jd5qB1BtTosMNLEGCy46sIeouErcZOKDRGd+gqmunpNh9yu1fKa23v/V+bf2sWeFhr
         +PEKBPUBAJ7OnEcAzJURRnjX5NQ/VWhry+0VM0c3xbnM2qWCeu14xphTpErjbkxTTF7N
         +2FW7aQu7oXvZjoX++ISQYc15dhRn1ihDcvbxwq3effwnZt7VMqFd8M0dDZi+t6fGXHn
         Tu4lVblBgOQa5zdGyfUIimA0mH3f0tRUx+/devMabSi6JllLlTYY70oxbZ41epQ/C05G
         zcvXCyw1YkE19CBNT2ctO4NQNbs1kxuMXMKDf6eFemleNDWE4bQFMJQS16HZYtydRyJO
         s37w==
X-Forwarded-Encrypted: i=1; AJvYcCVMtN9ueES58sBs6mprFdN6lv4rp8fatDEGu7REI+MYrvKh/wgOOvp5M22cRoijAlF9mMCk@lists.linux.dev
X-Gm-Message-State: AOJu0Yy92T+i/Vwghe2+QxiKN0brC6o9alVRj6+iapr+uRqVKkVG7hv8
	JgdQan95bVsYUwi5F4qQKt0vCv+qLv+mL7l6djG/NSz2WzLTaxdzLEd/SX2rJZbCCQtX1zYMkRR
	7ZAdo/N9Z9NuVEujxSsYDMn1O2JmW+EpR9ZbsOH5a
X-Gm-Gg: ASbGncsyjfqoMhdvlmBAVoBpGOC6cxMDp32Eu99E0go9L5DAbrNfrwDvE/jIEOwfVcU
	YVlW6hXPgMeE3fWzeeTLsMdNC6bjk7UgHIbOHDT4cDHw/N+6d0Lo8mEv1vfsBVfstq/9x/KJLXZ
	Wl6xV4Hukr52hDvGJcXU8ny/0VKY5xrGsoUFiTCstC/tf0S62c6/FCYwF2DHRjviaaWEOOaZ3yN
	YJyWmzT
X-Google-Smtp-Source: AGHT+IEmA1DUIGHQb1RhToZt+PXTE893jXnkv9Gcbost3232KkW59jU5rvsNSTpPTWHOWmtITWmZ8sfC05S61MmnGZo=
X-Received: by 2002:a05:6e02:3786:b0:3e3:b0ed:2170 with SMTP id
 e9e14a558f8ab-3e3cbf79f02mr2916975ab.6.1753563691516; Sat, 26 Jul 2025
 14:01:31 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV> <CANaxB-xbsOMkKqfaOJ0Za7-yP2N8axO=E1XS1KufnP78H1YzsA@mail.gmail.com>
 <20250726175310.GB222315@ZenIV>
In-Reply-To: <20250726175310.GB222315@ZenIV>
From: Andrei Vagin <avagin@google.com>
Date: Sat, 26 Jul 2025 14:01:20 -0700
X-Gm-Features: Ac12FXyA3quU2h7NGWT-ipBC-zbAngmnxqJ3Jg4xKgmnSzqf6a1vVrUdwUoL6Fs
Message-ID: <CAEWA0a6jgj8vQhrijSJXUHBnCTtz0HEV66tmaVKPe83ng=3feQ@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: Andrei Vagin <avagin@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	criu@lists.linux.dev, Linux API <linux-api@vger.kernel.org>, 
	stable <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jul 26, 2025 at 10:53=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> =
wrote:
>
> On Sat, Jul 26, 2025 at 10:12:34AM -0700, Andrei Vagin wrote:
> > On Thu, Jul 24, 2025 at 4:00=E2=80=AFPM Al Viro <viro@zeniv.linux.org.u=
k> wrote:
> > >
> > > On Thu, Jul 24, 2025 at 01:02:48PM -0700, Andrei Vagin wrote:
> > > > Hi Al and Christian,
> > > >
> > > > The commit 12f147ddd6de ("do_change_type(): refuse to operate on
> > > > unmounted/not ours mounts") introduced an ABI backward compatibilit=
y
> > > > break. CRIU depends on the previous behavior, and users are now
> > > > reporting criu restore failures following the kernel update. This c=
hange
> > > > has been propagated to stable kernels. Is this check strictly requi=
red?
> > >
> > > Yes.
> > >
> > > > Would it be possible to check only if the current process has
> > > > CAP_SYS_ADMIN within the mount user namespace?
> > >
> > > Not enough, both in terms of permissions *and* in terms of "thou
> > > shalt not bugger the kernel data structures - nobody's priveleged
> > > enough for that".
> >
> > Al,
> >
> > I am still thinking in terms of "Thou shalt not break userspace"...
> >
> > Seriously though, this original behavior has been in the kernel for 20
> > years, and it hasn't triggered any corruptions in all that time.
>
> For a very mild example of fun to be had there:
>         mount("none", "/mnt", "tmpfs", 0, "");
>         chdir("/mnt");
>         umount2(".", MNT_DETACH);
>         mount(NULL, ".", NULL, MS_SHARED, NULL);
> Repeat in a loop, watch mount group id leak.  That's a trivial example
> of violating the assertion ("a mount that had been through umount_tree()
> is out of propagation graph and related data structures for good").

I wasn't referring to detached mounts. CRIU modifies mounts from
non-current namespaces.

>
> As for the "CAP_SYS_ADMIN within the mount user namespace" - which
> userns do you have in mind?
>

The user namespace of the target mount:
ns_capable(mnt->mnt_ns->user_ns, CAP_SYS_ADMIN)
