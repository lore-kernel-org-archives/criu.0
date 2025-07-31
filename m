Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD41E27450
	for <criu@lists.linux.dev>; Thu, 31 Jul 2025 02:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.42
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753929653; cv=none; b=FfE+To38uDCNClsPZoJq8KFr+GWGJQseJsAhp9wd5TSy0r5culzAH07LBHSRd2efDvM3YxjPhXtZu8ASG7KgqY4r3RVcXpikaDImBd9i/SlUHGnBnbCnO5tGUtWNuN1dOv98gyvI0Q4xqCfMMmYYt7p2I0TGlPjH6CXvsOmo5As=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753929653; c=relaxed/simple;
	bh=3a12tHqij9N3PVZUPClnk9cypm9n4czLihZ6VU4IrEw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=hlxriqR7F1Hh0R1svxpD+n2H4mupSzuYK4fRtOoZZAJDTeV3QbUArsop/aBz7YuRvWIAoAzMgSUY+WoaynxAHE2Nvwuem5PmnR3q4R8E2A33djybVkLpVcQ37rh3DAcULezYeV28Oi5gsGabvdTYS8Wmrhml2Yy6ft+ysVpCZtE=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=YHxozvxw; arc=none smtp.client-ip=209.85.216.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="YHxozvxw"
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-31f314fe0aaso585774a91.0
        for <criu@lists.linux.dev>; Wed, 30 Jul 2025 19:40:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1753929651; x=1754534451; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=0CQqvk7Q1Awqd0peVfmJpjnN11IYasMyTNsOJwXbWQU=;
        b=YHxozvxwS5BYmKrXv5QNXaEQdqJuAVzFDmPIhXicTGM5+349Sx/ePXOIi9xS3DN5Qe
         220RR/Cj11WaLvw9wfe9qgXZSJYnirI6JBhpPb7CffCIG51lAfUDPHNw7k9GCyUj7x5S
         vIPtIcW6cNuYjYxNfOM07mcQHSNq05CKsjSpJLLZRWV0y01YYL1T/t/lXx7Y0QSwEk/7
         YAzJD1SzHoRv4R9Ds6U/kCDm/JmTjujHlS45rGE91H3t4wfdA+T74N95GsFIu1prsLbM
         odrG1MJG3M29NxD8I2Q45BB4Ff2pLs0Ko69LG2fi144hfVfrlL3eRFWqY2aUB5zoku6t
         qYIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753929651; x=1754534451;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=0CQqvk7Q1Awqd0peVfmJpjnN11IYasMyTNsOJwXbWQU=;
        b=hGWbEqvBaehLpzwVbxAvTFeylSdBS9yn66PgZxAPB6s+1WQx+7f3hsoSaZulmOD1UX
         46hQULZsUo41BzNEpnB7Pn5Ld/dFgFt7Namq+HTcxaOk8DkYurnfpS+Ni1XXMHuB7Ph/
         rh5zB7FiWVKpUy5ztZbMxNMYOv66KnkQWhF6l9IaCToX6rYtyol2RiXMGh78ph8R3tV+
         fue8JXwjQXvPg/jTdtS1vTD88saLOOpfE2nINhdDSkF2wzqnOvTtdnEpYIxb8BhP/KcQ
         LRtvxLmpEf+K2jjWtAH5lmx0jvhc3RvJ08AuFfgKBkolgySO4BVCBvHLm9mCs8ZiTO5B
         ZHcQ==
X-Forwarded-Encrypted: i=1; AJvYcCVtJxulJ9+27K34YGeVQvqd67iOHvJLNJkE1RinqvC3TzZGgGKIEtYbdqlFh01UJSvNR3vD@lists.linux.dev
X-Gm-Message-State: AOJu0Yw9fpKHqVOwulLRZTWPXrGAI31mXThgmr0pC4AFKSUwzkxrlUOv
	jpEG1LOFSQZfvsQjWXxAKx2U+qyWmJ9OFlGKwOpk/9f02dybLeuqHkJLUT8CLnggPmwvRi4TPXL
	vz9HMQC+WpHuDPdlFN4vmbD4swZDyTss=
X-Gm-Gg: ASbGncs0eMFr46WdcCVb973MTYoQi9hrpdvPaUx7KwrjZqdPhbM7rqmsSZehCffahrs
	ygd+9GOgWGhw6ZwA0luh2K7V8MgStpvTbPcbsp1Rs1EJYb8XTRjlrBEu3YnPNTnI4Otwfx27uFn
	WgAj8c11Gr9VhAOFGe2ht/A+DZFkK8WiiiudfIcf0MutsRsRcdfxlzgHSiCf0Q37ZKjHczBXWi1
	m80nQi4IkVZ1M95v9NfvcC5pSseu20mzZRmLA8U5FHEKA5BLg==
X-Google-Smtp-Source: AGHT+IEer314JEfgtgZ9Pz5/zv9i5Zh9oeAvswURdKpH+l/Yga0+wQP5lxV1mHKZaEO7wk2zN/VJyrOfcdvA0n3d2MA=
X-Received: by 2002:a17:90b:39c5:b0:311:ea13:2e70 with SMTP id
 98e67ed59e1d1-31f5de3ceb7mr7878737a91.14.1753929651140; Wed, 30 Jul 2025
 19:40:51 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV> <CANaxB-xbsOMkKqfaOJ0Za7-yP2N8axO=E1XS1KufnP78H1YzsA@mail.gmail.com>
 <20250726175310.GB222315@ZenIV> <CAEWA0a6jgj8vQhrijSJXUHBnCTtz0HEV66tmaVKPe83ng=3feQ@mail.gmail.com>
In-Reply-To: <CAEWA0a6jgj8vQhrijSJXUHBnCTtz0HEV66tmaVKPe83ng=3feQ@mail.gmail.com>
From: Pavel Tikhomirov <snorcht@gmail.com>
Date: Thu, 31 Jul 2025 10:40:40 +0800
X-Gm-Features: Ac12FXyQt4pEAVf5fhzS5ubdEtkRViMRFtrqLTmfPA4sKpgrINaSaazpM3ky72k
Message-ID: <CAE1zp74Myaab_U5ZswjCE=ND66bT907Y=vmsk14hV89R_ugbtg@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Andrei Vagin <avagin@google.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>, Andrei Vagin <avagin@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, linux-fsdevel <linux-fsdevel@vger.kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, criu@lists.linux.dev, 
	Linux API <linux-api@vger.kernel.org>, stable <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

If detached mounts are our only concern, it looks like the check instead of=
:

if (!check_mnt(mnt)) {
        err =3D -EINVAL;
        goto out_unlock;
}

could've been a more relaxed one:

if (mnt_detached(mnt)) {
        err =3D -EINVAL;
        goto out_unlock;
}

bool mnt_detached(struct mount *mnt)
{
        return !mnt->mnt_ns;
}

not to allow propagation change only on detached mounts. (As
umount_tree sets mnt_ns to NULL.)

Also in do_mount_setattr we have a more relaxed check too:

if ((mnt_has_parent(mnt) || !is_anon_ns(mnt->mnt_ns)) && !check_mnt(mnt))
        goto out;

Best Regards, Tikhomirov Pavel.

On Sun, Jul 27, 2025 at 5:01=E2=80=AFAM Andrei Vagin <avagin@google.com> wr=
ote:
>
> On Sat, Jul 26, 2025 at 10:53=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk=
> wrote:
> >
> > On Sat, Jul 26, 2025 at 10:12:34AM -0700, Andrei Vagin wrote:
> > > On Thu, Jul 24, 2025 at 4:00=E2=80=AFPM Al Viro <viro@zeniv.linux.org=
.uk> wrote:
> > > >
> > > > On Thu, Jul 24, 2025 at 01:02:48PM -0700, Andrei Vagin wrote:
> > > > > Hi Al and Christian,
> > > > >
> > > > > The commit 12f147ddd6de ("do_change_type(): refuse to operate on
> > > > > unmounted/not ours mounts") introduced an ABI backward compatibil=
ity
> > > > > break. CRIU depends on the previous behavior, and users are now
> > > > > reporting criu restore failures following the kernel update. This=
 change
> > > > > has been propagated to stable kernels. Is this check strictly req=
uired?
> > > >
> > > > Yes.
> > > >
> > > > > Would it be possible to check only if the current process has
> > > > > CAP_SYS_ADMIN within the mount user namespace?
> > > >
> > > > Not enough, both in terms of permissions *and* in terms of "thou
> > > > shalt not bugger the kernel data structures - nobody's priveleged
> > > > enough for that".
> > >
> > > Al,
> > >
> > > I am still thinking in terms of "Thou shalt not break userspace"...
> > >
> > > Seriously though, this original behavior has been in the kernel for 2=
0
> > > years, and it hasn't triggered any corruptions in all that time.
> >
> > For a very mild example of fun to be had there:
> >         mount("none", "/mnt", "tmpfs", 0, "");
> >         chdir("/mnt");
> >         umount2(".", MNT_DETACH);
> >         mount(NULL, ".", NULL, MS_SHARED, NULL);
> > Repeat in a loop, watch mount group id leak.  That's a trivial example
> > of violating the assertion ("a mount that had been through umount_tree(=
)
> > is out of propagation graph and related data structures for good").
>
> I wasn't referring to detached mounts. CRIU modifies mounts from
> non-current namespaces.
>
> >
> > As for the "CAP_SYS_ADMIN within the mount user namespace" - which
> > userns do you have in mind?
> >
>
> The user namespace of the target mount:
> ns_capable(mnt->mnt_ns->user_ns, CAP_SYS_ADMIN)
>
