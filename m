Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801EB3C1FCC
	for <criu@lists.linux.dev>; Wed, 21 Jan 2026 05:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.170
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1768973105; cv=pass; b=liPMzKGc76kMzkQLOYW56r8jgEW8xPl4qyY0UPlSmeaf8WuDcTEIMl6mIALB2km64rJ6CtG7PPqXDe2AmvECaGp71/VhJMtN2ZT/61U03mta8dFIRS+d4vLD4aPx9SnP3otJzO3zwKbDuWG6ToVO8HS+iHSQB77uCsfsVJpCLt8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1768973105; c=relaxed/simple;
	bh=ztpiAiT5hx5HzLWY0Qch6o0CJmKzw+5HIeJUSWc4XIg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=I7w5wCEYsNWczWdfAMu/w/9upLq2nCdgRnNSWEQViarC0DGHiiQb1B3qzN8GLiyYfYLq+S4lRymRZa0OgGqi//XXF1GgE+BxtjcLBJnF9ctsXgqpUta3Q2BVCpCjPgNoyJ5VFpQUyrZ8tz0HA7cBQDOmEbjP2JFkyw3yz1SvYlo=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=dypzW+8k; arc=pass smtp.client-ip=209.85.160.170
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="dypzW+8k"
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5014b5d8551so204951cf.0
        for <criu@lists.linux.dev>; Tue, 20 Jan 2026 21:25:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1768973102; cv=none;
        d=google.com; s=arc-20240605;
        b=OHYuY1lKRldMV1+PNp1sczTpbgRzNMZRqaaYQSmVBctl7ACEDYw+k371kPlU1aupIw
         /b+vKnmZUp1x40JSgqQFhe2c1ZgOS7HF/1V8088YNgRh2d8nJM4RiBufClGk8FWcssLd
         V0QPr3qPUxGd4Kufw1CigTjTR6HgKfpFv1uU71SpZM3vzZ7UldrSiyWGCLKF7OKkWTJ4
         W3cJX4HduPFcbKaYG9V5zGKKAfgbpv+jgTwRoD5lzLS4TN8yffKTWEUgskpDdrEsFt34
         dXy4EWOE7cyOuuE9ZV3+A2JVZihOYKdOboEXVBeIm9uw/2f7Vaaz9cElyLXeSlw/c1ik
         ad7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YJHw0lGeqaxxhmKwhAVb/kT+sCLOXmrYZ/McZsFTgWQ=;
        fh=1/pbHTE+B2PvO0zVtoJK1BZXFMEEKWeCvN0684bMkrg=;
        b=Irhth7SMd9NlO6qs5lQ6ZTtEkUjOiTfDJcRKejAfXsZ2p2CCrr6skhzHx50vEk4hiW
         1o5td4WyP3ASkM4dEKVN6hNHmqqGBnMuYfgD27vvDxFy95Ek4kRot62m992dYbpkfVDI
         sTFvlY1bzl8CzzP1LHUe2hitYVmt+OEPzp1wcsB1ez1BLIX11t30o5vqF/FGytEw51aU
         aMlPRO+t+haQyyA+HTV5dl7WWh92oDnOIk/djcgd0xw1dV6uLimBOYTWOikaZmNACnEH
         RqxfdozcRjly42pff2r105qRdaz8Wpwkp+SvINOihFiO+Q2cGcuoX8ZZb+W0O3ycwLgF
         vkVA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1768973102; x=1769577902; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=YJHw0lGeqaxxhmKwhAVb/kT+sCLOXmrYZ/McZsFTgWQ=;
        b=dypzW+8ksBeruCP+nzwgqXCoYVqBSDCnk77yF/oFe3f7Tyc0bKjNyLuMJlReTnvNEl
         jUct7VB7zsG+UQDkwV9pajPyi0+zM9Fmk6IX3GV733kCAu3cz74yNWj+o8V47mS49pRV
         0wF1DLhgcf5v/Dv0OTYieMdVY5RiejL3Cjb/Y0SquUBteWDUuiIvGYBU/ZUCyFyxL33k
         q8inL4GR5QOTpoKS2LjeDC+WpS960Ps5bNAyHXN2/6DBqVVNpM1dY7FMRHDFIaDeVjcq
         IKwLyzFAJyEJSi4qU08uMzdZtWOCSnBb4jcdA9FeyVczSMxKCeJ/OcpcPm57xPKMymNY
         MB9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1768973102; x=1769577902;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=YJHw0lGeqaxxhmKwhAVb/kT+sCLOXmrYZ/McZsFTgWQ=;
        b=DuQdhCLXNls909xN4/d6XDBOQTrbNNMOU4r+X7OB9XTTRRW6Ah3hdrOxv0UANF60LW
         Cpozxp+DQ+0y/UZcRdKbZiSKkVq40HTgVcL3sFXPrXXbsfiTwKBGMXsNExCtI5gbDYq6
         C8j7F5rVb9UFLMAJhoPxWc411IPtO+xxhPohKbHW8GdqM9V9jAKsgE3RjYrDMDwOYhA8
         sEJEs3JcNyh1VuvVLMG5ujbjF5GUL0p+D9gtrRmueF4BpJKJdO1a0vkmsSD6pU8poSMi
         /okzGcSbhxzUTUsbpsYxVyaoClS6X9e5toQ7L027R28o70N0YKyObdcovrPPA5sHLqWB
         SzBg==
X-Forwarded-Encrypted: i=1; AJvYcCXg1AipWqVkc4eqY6vcnxhaTZF0aAHVIcLa7n03bXSPtx+a/rW0v8FjVe+rP1Lpubm6DhGw@lists.linux.dev
X-Gm-Message-State: AOJu0YwEMjwHrCsxJB4O5Txo5AgCCKLFSY8oYe3cCSNMyBwpw+VOMfg3
	BpkCRdxAf6nCWOiTRN4p71NB97Hz4PD56gzPcbLrvvbTGvbEb95ZEng/NDGTRjdWoSj1ZaY1/PI
	jvHe2TBKTMg1xaXEfxmtnX7no7QFOtE+X1wVuYtiA
X-Gm-Gg: AZuq6aJczYkYgAhf1xjkmRgmCmUsQNBHFTK8skz6GCZHf7lE6+lkSjSTO1brJ+55gem
	OewssbnTlSKcxtaIrjiUfYFGkU5jyLD2kBzopIyKYf6Uk3f6p7yFrbff0geuqHFi/QLT/x3gHp8
	jFygK5zpnlvwh+aE7zk1NZxaoA7QkeMBoJt2P1x0BpqSh4v1ybjYNA0z28GuS0yDYvTZpDz3mfC
	1763AvPxfK+AcvQN6tdI+GCjgbD4oIaITRcVW4kDkABkU/1OzzagBdKiJnokBoKn66wdKc=
X-Received: by 2002:a05:622a:1aa8:b0:4ed:70d6:6618 with SMTP id
 d75a77b69052e-502e0c6fcbdmr7688251cf.10.1768973102108; Tue, 20 Jan 2026
 21:25:02 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260108050748.520792-1-avagin@google.com> <20260108050748.520792-3-avagin@google.com>
 <wfl47fj3l4xhffrwuqfn5pgtrrn3s64lxxodnz5forx7d4x443@spsi3sx33lnf>
 <CAEWA0a4s+Uhm405CnvNsE61ed5_xJ8PUZqL74zfeZnivw1BChA@mail.gmail.com> <sp5yxpqi62ymfhjysggmuvxxcwsxtz5kthu64h6kr2poymesbd@3tjqlq7z372p>
In-Reply-To: <sp5yxpqi62ymfhjysggmuvxxcwsxtz5kthu64h6kr2poymesbd@3tjqlq7z372p>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 20 Jan 2026 21:24:51 -0800
X-Gm-Features: AZwV_QikbJBczuSV0EDJopiu-yF-8IYj7bbdLuSPwFB_-oOLC1uGOeZinh1Bn0E
Message-ID: <CAEWA0a5yShzk-AHvHKCXb3RM_KEY0aKHkvuRcref-46_1pWoqA@mail.gmail.com>
Subject: Re: [PATCH 2/3] exec: inherit HWCAPs from the parent process
To: =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, 
	Cyrill Gorcunov <gorcunov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jan 14, 2026 at 1:25=E2=80=AFPM Michal Koutn=C3=BD <mkoutny@suse.co=
m> wrote:
>
> On Mon, Jan 12, 2026 at 02:18:18PM -0800, Andrei Vagin <avagin@google.com=
> wrote:
> > It is true for all existing arch-es. I can't imagine why we would want =
to
> > define ELF_HWCAP{n+1} without having ELF_HWCAP{n}. If you think we need
> > to handle this case, I can address it in the next version.
> >
> > It is just a small optimization to stop iterating after handling all
> > entries. The code will work correctly even when HWCAP n+1 exists but n
> > doesn't.
>
> Indeed (I accidentally ignored the AT_VECTOR_SIZE condition), it turns
> out no big deal then.
> I like that it's not needlessly searched (and copied altogether).
>
> > The inherit_hwcap function is only called if MMF_USER_HWCAP is set (aux=
v was
> > modified via prctl). However, even if mm->saved_auxv hasn't been
> > modified, it still contains valid values.
>
> Hm, bprm_mm_init/mm_alloc/mm_init would tranfser the flag from
> current, I'm still unclear whether it is necessary here. (It should make
> no harm though.)

It is just another optimization. Without this flag, we would need to
parse mm->saved_auxv even when it hasn't been changed.

>
> saved_auxv validity seems OK then.
>
> One more thing came up to my mind -- synchronization between prctl'ing
> and exec'ing threads (I see de_thread() is relatively late after
> bprm__mm_init()).


Currently, it is a user responsibility to synchronize these calls.
The comment in prctl_set_mm_map states:
  Note this update of @saved_auxv is lockless thus
  if someone reads this member in procfs while we're
  updating -- it may get partly updated results. It's
  known and acceptable trade off: we leave it as is to
  not introduce additional locks here making the kernel
  more complex.

Without synchronization between threads calling prctl() and execve(), a
new process could be executed with inconsistent HWCAPs. However, this
would not trigger any issues within the kernel. If we decide to
synchronize access to saved_auxv, we can use mm->arg_lock for that
purpose.

Thanks,
Andrei
