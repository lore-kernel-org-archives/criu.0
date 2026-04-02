Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6443EFD1A
	for <criu@lists.linux.dev>; Thu,  2 Apr 2026 17:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.51
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775152016; cv=pass; b=D9xopHobZ74Yh0CK6Qcxn4sIcwPtXwYM68XLqd63R6lm8sSxg/9IgLXE9aXH6MWoAeu95ThkLvMAAj0ae8syvHYoIXBSgo9PD700dk0AUTFPztPivZHuIjKKgMey1WQp0uzpVLOHT2ssjkEpwXsaX+CtWmXu5T9XKXDjs0jp8M0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775152016; c=relaxed/simple;
	bh=vLWME0cnYtbrYL3id4SXNOx/aCqzr9gZTol9fgRzy2o=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=uTaAtYEvZo9S7N57H/NyFREucIqp+XU8gigcM1RQ6PEhOLOm5/Q4hGiO2JWuwZBvfsv8VNGNpKJk8megCwjxvgD+Sgj1VVs8MLduMIBOzOZdYrGpXthbxqKfCenNT/t37KHzhiXkJIZoBMASndpWv73qtT9Yu5bG9Pn/SBAqivY=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=hK0qPEXM; arc=pass smtp.client-ip=209.85.160.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="hK0qPEXM"
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-40ef10ec84cso918188fac.2
        for <criu@lists.linux.dev>; Thu, 02 Apr 2026 10:46:54 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1775152014; cv=none;
        d=google.com; s=arc-20240605;
        b=DEPsDzOXG4afWPzURN0HlN7eJl6DMqmdBTYooBJjSwBVGvMRYonwXylmZZ7DSvDUyo
         hM7sLHGypFdYyvx1KIz0QkHIlb7ehCGBTLy7aF9IYBuNA5NSDpLm0tI9N3OviwhEWPSX
         6MHxHcu+91OVd81uUfT0sOOqjIpb8oc8BfbrhLoQWLZUikHtq3LaLmcgqmjuQxJMC1Ko
         HHikHaYh1cGrT15ZHWzXGllN255xjdXVNQw5wagEfDTDSskbA0SlP+LIBwh1EoCp5XrJ
         6Ijv078VyfGJ7d6j5yVx+YDLMaznp1F6vTwS8su7j9FPCwKDM8+KltGg9LPv8N5newzf
         +iAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QCWYfKeXB20MomO0D+y1pxAHdIkqRWaleYo5B5V4Oiw=;
        fh=VZeK2lG0UAnftfHUXNStywc8Jc3KtaUlednAU848dsc=;
        b=Q5ToIEK+L262m3sQ/AL+zF6pt+Lst5pozcqfL6FL/JxJisav/0YzLxpMYJACB50nKV
         XjZa2Df23+m4od1MjlwE/9Voj9egi1cCb+kSwvGNekzn5O2dAhzOjRFMeZ8SO2WhXu+2
         YIhsw/n4oKhnX6Z1376D0qWfjvGLkamSvFvYoBUo9Dsn9VCeR3GiuGhFIoecTbr8lIwu
         Vleth1nGFhUVjG4yR0CN8Nel0s3UxiCAmsoz7+3hrF8y6d3I0T2cTNljAOozhR370Icv
         MxOd9vp+/4eY6hkKqwCZjSGaDS89CULhB8l3eV0mTkfqlcRFYRYe3mnGsiEbvyAIjJfS
         5/Ag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1775152014; x=1775756814; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=QCWYfKeXB20MomO0D+y1pxAHdIkqRWaleYo5B5V4Oiw=;
        b=hK0qPEXMu/5jKU/mp9GlIBbnOepMvbZGhKySSMuskrbOEqd549vkGTpo6yd9WTbTBU
         z9eDrFT2h2sWu05BsaMr31yDcF+TsdwXndIzqtLOITiHOLOF/bZIBrVDVGwas1gcS1T9
         2UYWOVc9gr3pF4A/YJh8rtSZ0uC4LvMStl0f5Pz+PgwEz+h1PDLcqqN9/wZKk/c7fmIl
         2pb2tyEMatAe6zvL3TWMm8thdd2+VJdqHCVcm4uJj/YrShlhaLha08wYYQey10gh3jVf
         qolMyxcdvmwAygTA7+y0DHAVqeKjYU2wsDRbHKhjkIdxgefJWh56WOj9I25m+BuZ+p5J
         7wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1775152014; x=1775756814;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=QCWYfKeXB20MomO0D+y1pxAHdIkqRWaleYo5B5V4Oiw=;
        b=rSFNBJOE+b+7B6SwoLQd1uGPzfm9mGZ/Zi4xFNO2pN9AXp9jXJ3ISRqInqjd8OmRz8
         QyQmtPK6liEGD7IjZ8EP8s5FOIV4hNfjI/X8sJhPo3TsVa9vaNQuOiEV2QOf5yLhx1J1
         dqLo/HDLOHucPahuRysGuLmelOoeOSJJFJRhHMEzXlVxpf9JWSW83aMMyUQBrZ5BKQI2
         miQG5fHCQJmS08ntFSz/QeNskDY7loAHCLiO1Rn5jTvnutx15RWbw2101H6+WMM9aXRZ
         8tVXN2pyRt77AXpfL3YiCYodn8As/DMSkFTNvdd8kLu5G1bxUbVU6S/e7DBWswWD1MHw
         TW+w==
X-Forwarded-Encrypted: i=1; AJvYcCXfJIjB7HBypqDBraLBjQJ6deHdtYYRpUl3dPBL83vN+lVMbldpqbP7iJ1ji/ktk7vLpkgp@lists.linux.dev
X-Gm-Message-State: AOJu0YyLNHltpbMYUfsudjX8qDWLm7Mghou6YyQqsZoutDgn4wPQ7BC5
	SK+pqcnqBTSfEAN6ls4GL8gsq0j5beCojxreqFBTJ9W9v4O69UcvUVw2YguOpAFhewsGJxngW7B
	YdSDNioG/e5u/QFIyp+bmGfpRVMFjivA=
X-Gm-Gg: ATEYQzxR5ceqJh6hmj/S4ufVuXlmTgVdu1en0CjxQNrbWF3p9Aa3eowu3aGU6DCpur4
	yQays9nFF/D9+nw3/h29hCBDYUT68xZWQoZUFytx/JvcC9huFMTye122PmUK56i3D15v9NR42YI
	zNtoRoiH2ba8tE52ZY+LjQcushl118UUWN/IZ7XHjbecLdqpbiKRNR4+l1ClEiN+vZgBvLR4e41
	u9SBEGCZ1kPIvZ54adrQJsukizF32pWQEmI5thGBF19TPCLWHbmTb/4aR4i4KEbeH8qUBr94yFi
	CrZy2F4=
X-Received: by 2002:a05:6870:2323:b0:41b:edc8:7bb1 with SMTP id
 586e51a60fabf-422cffec1camr5232458fac.43.1775152013888; Thu, 02 Apr 2026
 10:46:53 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260402111332.55957-1-tpluszz77@gmail.com> <686134c9-c2e3-444f-b83a-dd229c7b0102@lucifer.local>
 <389887c2-ddae-4456-b9d2-417aaaa2b340@kernel.org> <5a45a004-9ad1-4503-82b2-cf46b4ed4f9c@lucifer.local>
 <ea00acf0-e743-453c-aaa3-b688cf87f3e6@kernel.org>
In-Reply-To: <ea00acf0-e743-453c-aaa3-b688cf87f3e6@kernel.org>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 2 Apr 2026 10:46:41 -0700
X-Gm-Features: AQROBzB4xb9cbiOvevc-qc69sOwxlYEMm5dKPC9iiIiSbkUs8mf5C0Pke5hEWyo
Message-ID: <CANaxB-x+UCqd7YMY=xxV1JJq4FtgBifJJVMrzBmqzp+VVsUgsA@mail.gmail.com>
Subject: Re: [PATCH] prctl: require checkpoint_restore_ns_capable for PR_SET_MM_MAP
To: "David Hildenbrand (Arm)" <david@kernel.org>, Cyrill Gorcunov <gorcunov@openvz.org>
Cc: "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, Qi Tang <tpluszz77@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Oleg Nesterov <oleg@redhat.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, criu@lists.linux.dev, 
	Aleksandr Mikhalitsyn <alexander@mihalicyn.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Apr 2, 2026 at 7:29=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 4/2/26 16:21, Lorenzo Stoakes (Oracle) wrote:
> > On Thu, Apr 02, 2026 at 03:55:27PM +0200, David Hildenbrand (Arm) wrote=
:
> >> On 4/2/26 15:06, Lorenzo Stoakes (Oracle) wrote:
> >>>
> >>> We've had a gaping security hole since 2014 and nobody noticed? I fin=
d it
> >>> hard to believe.
> >>>
> >>>
> >>> Hmm there is already:
> >>>
> >>>     if (prctl_map.exe_fd !=3D (u32)-1) {
> >>>             /*
> >>>              * Check if the current user is checkpoint/restore capabl=
e.
> >>>              * At the time of this writing, it checks for CAP_SYS_ADM=
IN
> >>>              * or CAP_CHECKPOINT_RESTORE.
> >>>              * Note that a user with access to ptrace can masquerade =
an
> >>>              * arbitrary program as any executable, even setuid ones.
> >>>              * This may have implications in the tomoyo subsystem.
> >>>              */
> >>>             if (!checkpoint_restore_ns_capable(current_user_ns()))
> >>>                     return -EPERM;
> >>>
> >>> And you're proposing _adding_ this check on top of that? Seems super
> >>> redundant.
> >>
> >> Yes, should be moved.
> >
> > Well, I don't think this patch should be applied at all...
> >
>
> I mean a v2 would have to do that. Whether we would merge that is
> another discussion :)
>
> >>
> >>>
> >>> but also, this seems super-specific buuut... Then again #ifdef
> >>> CONFIG_CHECKPOINT_RESTORE around this. Ugh.
> >>>
> >>> I _hate_ this inteface. HATE HATE HATE it.
> >>>
> >>> Anyway, does updating _your own_ auxv really require elevated permiss=
ions
> >>> like this?
> >>>
> >>> I don't think so? Couldn't you go and manipulate that anyway without
> >>> elevated anything?
> >>
> >> Hard to believe ...
> >>
> >> I was wondering whether this could break some users. At least CRIU doc
> >> states:
> >>
> >>     This option tells *criu* to accept the limitations when running
> >>     as non-root. Running as non-root requires *criu* at least to have
> >>     *CAP_SYS_ADMIN* or *CAP_CHECKPOINT_RESTORE*. For details about
> >>     running *criu* as non-root please consult the *NON-ROOT* section.
> >
> > Hmm. I wonder if we don't have more users than that though? Hard to rul=
e out
> > some weird program somewhere using it for some strange reason.
>
> See my LXC example. My gut feeling is that there are more users.
>
> Which then raises the question why this is still protected by that
> kconfig option.
>
> Something is off here, maybe :)
>
> >
> > Commit ebd6de681238 ("prctl: Allow local CAP_CHECKPOINT_RESTORE to chan=
ge
> > /proc/self/exe") explicitly _only_ restricted the exe link.
> >
> > So maybe these comment is in reference to _other_ operations other than=
 non-exe
> > changing PR_SET_MM_MAP, PR_SET_MM_MAP_SIZE?
> >
> >>
> >> I mean, the check makes sense given that prctl_set_mm() rejects all
> >> these operations without CAP_SYS_RESOURCE.
> >
> > Hmm but the CAP_SYS_RESOURCE check is only applicable to commands other=
 than
> > PR_SET_MM_MAP or PR_SET_MM_MAP_SIZE?
> >
> > #ifdef CONFIG_CHECKPOINT_RESTORE
> >       if (opt =3D=3D PR_SET_MM_MAP || opt =3D=3D PR_SET_MM_MAP_SIZE)
> >               return prctl_set_mm_map(opt, (const void __user *)addr, a=
rg4);
> > #endif
> >
> >       if (!capable(CAP_SYS_RESOURCE))
> >               return -EPERM;
> >
> >       ... rest ...
>
> My point is that you can perform all these modifications without
> CAP_SYS_RESOURCE through prctl_set_mm_map().
>
> Like PR_SET_MM_AUXV.
>
> It's all very inconsistent, that's what I am saying.
>
> >
> >>
> >>
> >> CAP_CHECKPOINT_RESTORE was not introduced before
> >>
> >> commit 124ea650d3072b005457faed69909221c2905a1f
> >> Author: Adrian Reber <areber@redhat.com>
> >> Date:   Sun Jul 19 12:04:11 2020 +0200
> >>
> >>     capabilities: Introduce CAP_CHECKPOINT_RESTORE
> >>
> >> So at the time PR_SET_MM_MAP was added there simply was no such capabi=
lity.
> >>
> >> Likely, now that we have it, we should indeed use it.
> >
> > But we did start using it in the exec_fd !=3D -1 case?
>
> The existing ns check was replaced at some point, yes.
>
> >
> > Hmm actually sorry it does more than just manipulating auxv, you can ch=
ange a
> > bunch of mm->... stuff.
> >
> > But if it's your process does it really matter? You can manipulate memo=
ry all
> > over the place in your process...
>
> Well, I am wondering why e.g., PR_SET_MM_AUXV etc requires CAP_SYS_RESOUR=
CE.
>
> PR_SET_MM_EXE_FILE I understand. The other not.
>
> Extremely inconsistent.

It was a long time ago, and I was not directly involved in introducing
PR_SET_MM_MAP. As far as I remember, the PR_SET_MM_{START,END}_ATTR
commands were introduced first, and they were guarded by the global
CAP_SYS_RESOURCE capability. I believe these prctl calls were part of
the first series of patches for user-process Checkpoint/Restore (C/R)
merged into the Linux kernel.

A few years later, as real users started adopting CRIU, there was a demand
to support user namespaces. There was a discussion about relaxing the
global CAP_SYS_RESOURCE check. Eric expressed
concern that this interface didn=E2=80=99t guarantee the consistency of the=
se
parameters. That was the moment PR_SET_MM_MAP was introduced. I dug into
the history and found the relevant discussion:
https://lkml.iu.edu/hypermail/linux/kernel/1407.1/01621.html
https://lkml.iu.edu/hypermail/linux/kernel/1407.1/00899.html.

```
Subject: prctl: PR_SET_MM -- Introduce PR_SET_MM_MAP operation

During development of c/r we've noticed that in case if we need to
support user namespaces we face a problem with capabilities in
prctl(PR_SET_MM, ...) call, in particular once new user namespace
is created capable(CAP_SYS_RESOURCE) no longer passes.

A approach is to eliminate CAP_SYS_RESOURCE check but pass all
new values in one bundle, which would allow the kernel to make
more intensive test for sanity of values and same time allow us to
support checkpoint/restore of user namespaces.
```

The initial implementation of PR_SET_MM_MAP didn't have the capability
check. It was introduced in 4d28df6152aa ("prctl: Allow local
CAP_SYS_ADMIN changing exe_file").

Thanks,
Andrei
