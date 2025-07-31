Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242FE221FBE
	for <criu@lists.linux.dev>; Thu, 31 Jul 2025 08:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.54
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753949530; cv=none; b=lzdg0QDFl+U9OmbwcN9ldNlBk7Pbx9Z70FhRdUyEiLwvgAeVMIK+E0AQYJDmUhlTDGyGNKeB/sNGHmCcQ2ABYw9ijT47D7bu/2dkkkdIe2uduIQO5SqaxScDfibFfyKn4e3gns8bQRlArVQKjAm0DP9JmQSc3U0eZu467UslGzE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753949530; c=relaxed/simple;
	bh=t9y75WKgQEmwobPN1bDvg+pjhu7e04Y4adVtQiAwsPg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=AtigsSzhZngLp54dfGNI1HMeHUgWNtJ4KhKc50ByA2gmVoTx7nf2orsF0bs9f2WIuo9bHCf0Yf8mWvu8yCSlDcX9L61owOZLBwwTNSN3Qt2CgkgMfekN5sriyHqZad/+R2CphtZukvVxCCSr03Hlnl+YB0hno7wBGIZYVW72jQk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=FGu6mlud; arc=none smtp.client-ip=209.85.216.54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="FGu6mlud"
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-31ecdf5faaeso158079a91.0
        for <criu@lists.linux.dev>; Thu, 31 Jul 2025 01:12:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1753949528; x=1754554328; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=pcCzSfZmMVWescppdqYD+o32Lrs8WKU2rFViCQiIMOY=;
        b=FGu6mludLfr6ndYR6BPoyjgjwwr4g7GPXLQlD548mpTabOVQowXoCx+7bEOgGLGnM+
         PMPssPqA2PuSLad3o6oRbtbWbycQBQdvzNKLeCTniMj9QX8kGdJDb9w/paS6tupvVqy2
         yGGjP9XmfI1OYN1r9swDjPLrmgZ1LqKwsg4TMuFe/2y2NHjo08JmL+IaoUpjWFKOfJUW
         wFgfqfW3KcrjE9VIXMBMazE9EOTTkxEFb5bOA8XHwtiENQzigmdYH4Nvu2qmg5ApeGIn
         F/hBsYXGvpjJV2WfizCsGzBIn2SZvvDa521Y5F1WaK5T4E6wyzjDA7wfWAnw3PFFTgYi
         E7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753949528; x=1754554328;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=pcCzSfZmMVWescppdqYD+o32Lrs8WKU2rFViCQiIMOY=;
        b=iH+JUuk1rmCXpl9KYVCiYOvo/W+Q/83VsgHSTREJX0kqEb4Ll7HY5N0yV+eq3eK1U+
         ffkyaSDT1+38U3XB5cSbcOzxRtV4wI4DcOn3f3R5oju6l7NpwV1jPcePahLYWC9jQoWX
         sSJLEuM3A1rpOkYRCmP+huMqGlh5Rp0ajRNewMSFhWrurVAzMLxbyEUOxzbPy85of8Ce
         svVY/st/3Dtd8EZQWQ5ORADzY+Gcxu72/ZAB8A5sBVXQLqb6sHqMGwwPpIVMLaryHrD3
         7Sfsl6JolWb4DjI/e8Ue7cNXzr9PcBvtCdPbxO02UWLQ+oFmYh117tEjmwZnHMmQwcGu
         bcyQ==
X-Forwarded-Encrypted: i=1; AJvYcCU4hSDGp5cmkp33Sl0wEyvQJZFvtzDgtMvc0akVZ/wVRi5ifOt6e6LwClroOtsqRADILeKa@lists.linux.dev
X-Gm-Message-State: AOJu0Yyx0QHMhseTkPrxiTQBL+HT1D6H6MkcX5T3osHD4TDtDiV9whBK
	CsczDEalkXYxVaacNPGiTLMgeS5QrDRWbuh3GpR9CBEbjXGRlmkq4YqQNKnrf4rJREF2feftXCJ
	6JJ9UTLln+HkRUk3Svjuhc7/8wUbp4Kc=
X-Gm-Gg: ASbGncv9f/4HOW9Dt143VktoBnAieY4M9m6dSnHoJx4xrWwFS+fgAnu2MQ4GBcwF4h3
	dvGjNFBlD72M42WKtky6Eby7oAxVexmrHgVrz3U3l9BXfhXmG6KZf1njDYVz847ywtjFkRpiTgP
	8GG9tGpOvqx8QGeKvnffx/pDONoh3qaUWb5/e0SndeiDm4NauXl0jQFcGRFOLJTudoO/rGVuhjz
	z2ElJiDCLk5gAJXaNBdwmM8Z8y0T3czwwFyMDI=
X-Google-Smtp-Source: AGHT+IEuu3Xtmd03e2LZqfSo6W08NEgHMK1D7VzWrLHB2VcoYOfess1nvNWDrQ9tfRV/Cwa7B9uEgxC6mDi2lgOiY9I=
X-Received: by 2002:a17:90b:184b:b0:31f:20a:b52c with SMTP id
 98e67ed59e1d1-31f5dcb65b7mr10284091a91.0.1753949528216; Thu, 31 Jul 2025
 01:12:08 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV> <CANaxB-xbsOMkKqfaOJ0Za7-yP2N8axO=E1XS1KufnP78H1YzsA@mail.gmail.com>
 <20250726175310.GB222315@ZenIV> <CAEWA0a6jgj8vQhrijSJXUHBnCTtz0HEV66tmaVKPe83ng=3feQ@mail.gmail.com>
 <CAE1zp74Myaab_U5ZswjCE=ND66bT907Y=vmsk14hV89R_ugbtg@mail.gmail.com> <20250731-masten-resolut-89aca1e3454f@brauner>
In-Reply-To: <20250731-masten-resolut-89aca1e3454f@brauner>
From: Pavel Tikhomirov <snorcht@gmail.com>
Date: Thu, 31 Jul 2025 16:11:56 +0800
X-Gm-Features: Ac12FXyl37r6ZBS-p3C5O5RMUMTHwr4FqgrQ33e-T_933d6pMVVs5IMF_9wnoA0
Message-ID: <CAE1zp76BLiPzBozViPDCFyWbd_JBOYbXN_91O1xbDumOqJr9Rg@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Christian Brauner <brauner@kernel.org>
Cc: Andrei Vagin <avagin@google.com>, Al Viro <viro@zeniv.linux.org.uk>, 
	Andrei Vagin <avagin@gmail.com>, linux-fsdevel <linux-fsdevel@vger.kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, criu@lists.linux.dev, 
	Linux API <linux-api@vger.kernel.org>, stable <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jul 31, 2025 at 3:53=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Thu, Jul 31, 2025 at 10:40:40AM +0800, Pavel Tikhomirov wrote:
> > If detached mounts are our only concern, it looks like the check instea=
d of:
> >
> > if (!check_mnt(mnt)) {
> >         err =3D -EINVAL;
> >         goto out_unlock;
> > }
> >
> > could've been a more relaxed one:
> >
> > if (mnt_detached(mnt)) {
> >         err =3D -EINVAL;
> >         goto out_unlock;
> > }
> >
> > bool mnt_detached(struct mount *mnt)
> > {
> >         return !mnt->mnt_ns;
> > }
> >
> > not to allow propagation change only on detached mounts. (As
> > umount_tree sets mnt_ns to NULL.)
>
> Changing propagation settings on detached mounts is fine and shoud work?
> Changing propagation settings on unmounted mounts not so much...

Sorry, it's my confused terminology, here by "detached" mounts I mean
mounts which were unmounted with umount2(MNT_DETACH), maybe I should
call them "unmounted" (e.g. s/mnt_detached/mnt_unmounted/).

And yes, I understand why we need to allow changing propagation on
mounts in anonymous namespace without being inside it, because one
can't just enter anonymous namespace.

I don't think that we need to change anything, just sharing my
thoughts that it could be more relaxed and will still protect us from
propagation setting on unmounted mounts.

>
> >
> > Also in do_mount_setattr we have a more relaxed check too:
> >
> > if ((mnt_has_parent(mnt) || !is_anon_ns(mnt->mnt_ns)) && !check_mnt(mnt=
))
> >         goto out;
> >
> > Best Regards, Tikhomirov Pavel.
> >
> > On Sun, Jul 27, 2025 at 5:01=E2=80=AFAM Andrei Vagin <avagin@google.com=
> wrote:
> > >
> > > On Sat, Jul 26, 2025 at 10:53=E2=80=AFAM Al Viro <viro@zeniv.linux.or=
g.uk> wrote:
> > > >
> > > > On Sat, Jul 26, 2025 at 10:12:34AM -0700, Andrei Vagin wrote:
> > > > > On Thu, Jul 24, 2025 at 4:00=E2=80=AFPM Al Viro <viro@zeniv.linux=
.org.uk> wrote:
> > > > > >
> > > > > > On Thu, Jul 24, 2025 at 01:02:48PM -0700, Andrei Vagin wrote:
> > > > > > > Hi Al and Christian,
> > > > > > >
> > > > > > > The commit 12f147ddd6de ("do_change_type(): refuse to operate=
 on
> > > > > > > unmounted/not ours mounts") introduced an ABI backward compat=
ibility
> > > > > > > break. CRIU depends on the previous behavior, and users are n=
ow
> > > > > > > reporting criu restore failures following the kernel update. =
This change
> > > > > > > has been propagated to stable kernels. Is this check strictly=
 required?
> > > > > >
> > > > > > Yes.
> > > > > >
> > > > > > > Would it be possible to check only if the current process has
> > > > > > > CAP_SYS_ADMIN within the mount user namespace?
> > > > > >
> > > > > > Not enough, both in terms of permissions *and* in terms of "tho=
u
> > > > > > shalt not bugger the kernel data structures - nobody's priveleg=
ed
> > > > > > enough for that".
> > > > >
> > > > > Al,
> > > > >
> > > > > I am still thinking in terms of "Thou shalt not break userspace".=
..
> > > > >
> > > > > Seriously though, this original behavior has been in the kernel f=
or 20
> > > > > years, and it hasn't triggered any corruptions in all that time.
> > > >
> > > > For a very mild example of fun to be had there:
> > > >         mount("none", "/mnt", "tmpfs", 0, "");
> > > >         chdir("/mnt");
> > > >         umount2(".", MNT_DETACH);
> > > >         mount(NULL, ".", NULL, MS_SHARED, NULL);
> > > > Repeat in a loop, watch mount group id leak.  That's a trivial exam=
ple
> > > > of violating the assertion ("a mount that had been through umount_t=
ree()
> > > > is out of propagation graph and related data structures for good").
> > >
> > > I wasn't referring to detached mounts. CRIU modifies mounts from
> > > non-current namespaces.
> > >
> > > >
> > > > As for the "CAP_SYS_ADMIN within the mount user namespace" - which
> > > > userns do you have in mind?
> > > >
> > >
> > > The user namespace of the target mount:
> > > ns_capable(mnt->mnt_ns->user_ns, CAP_SYS_ADMIN)
> > >
