Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA2CF9DA
	for <criu@lists.linux.dev>; Wed, 19 Mar 2025 15:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.125.188.122
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1742397341; cv=none; b=KR8hBRXRSLuBqE/6nsbd3oh1+2XHZqn+tHHH337CQmvQ9PN9zEjrZcVIlPgWMU0SjEwIua1VSEVgRir8i+s6dXDiSUbJLCZ3jRI6sQLU8nAF8RZWtQGh7PNbOvITiiBq9xeoUfjA/H00FbVoItJPX/6L87QMc+0t1VbpUlG50Ts=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1742397341; c=relaxed/simple;
	bh=qgsA9dpPP3nktpy+wDsF8tYTvdd2TWPWR1XgE6sNtu4=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Rt9r6oFMJp5pXLX6xeqcUDd2CZ9OHwimrgqMrhnKIx8y4JmxzcZLmiX2zdr1aFnqXJr9FN17DCBe9RaQE07XZDovHnLQRIrGC0DH2ZkX1rtevMjHQX/dDXBV3icfSBNaxL0jU8qqhF0uHX9lESvHGR/XQv+IPXd9CmalYJqiVos=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=canonical.com; spf=pass smtp.mailfrom=canonical.com; dkim=pass (2048-bit key) header.d=canonical.com header.i=@canonical.com header.b=kUYTqpav; arc=none smtp.client-ip=185.125.188.122
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=canonical.com header.i=@canonical.com header.b="kUYTqpav"
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 5777E3FCC9
	for <criu@lists.linux.dev>; Wed, 19 Mar 2025 15:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20210705; t=1742397336;
	bh=qgsA9dpPP3nktpy+wDsF8tYTvdd2TWPWR1XgE6sNtu4=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type;
	b=kUYTqpavung5IUy+/BLlGVKJhiW/MKr00Vw0cMy8Woq6AqseGXmo+sb997k7XdC5B
	 aEwL4HF0sNgEUMaVki5gYnvoxUXyLqn/KMuxrS8NUZpSrDFnZL+zNlSshe19kfbSa0
	 eCVvhwbp6B4CsNDWDRZEjyw80hAbpxWx5ODQeFNtG3Q0EPgnRlTQHBPXsS3u0MkRSv
	 UoFXVNVzNcLLzcmd9uudrH4YNV1Wtod82cbfIaEGYBsY0z83Mii8tB2kgtJZKHrVg5
	 MOw8Qw2gcwfKntj/1oXWkJm77i5PPXtc9PmMm7r5Ud6ZKaBgFK7lyrNjXSHuv8C1ej
	 XI2L1F/PVg9cg==
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-523ef27785aso1802017e0c.1
        for <criu@lists.linux.dev>; Wed, 19 Mar 2025 08:15:36 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1742397335; x=1743002135;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=qgsA9dpPP3nktpy+wDsF8tYTvdd2TWPWR1XgE6sNtu4=;
        b=RPHRuSBqA+RKCP9p77taakUHIQji7QmYu46chjEOsZC4zwFiQunZwhoKHdHAtWirGd
         wieSnzgudkX/8OH45GJ9/u9+XLsY7kFBtH+jdagBP+c6Q+ja+sDuhFn96lKUSykFKLsE
         Gd0CwwlCInsvNJp0eE2wVWzoEQDgJ3/kKKG1iCirkxL+6kD4A2RxVzNYZfl30tYQLjIQ
         c66SmGEJG6cZMWYVzTuzwIKVP/alH2N0N0yK2tf5CH7i7j99ER5TKas3H/dRe4EP7PFs
         ETq35ThXtxjaRYUqTSBES3lDbwkWZUOXHG+doMapCAWN64Lh2B0RuJ7OcGAoMpbIkEkA
         pnGQ==
X-Forwarded-Encrypted: i=1; AJvYcCULnK4JH6y73vTcw0k52ma8/763ZNoxlS+Nyg/pBchLxnKUvkaUdieNRbsWj6rYPuCAI7nv@lists.linux.dev
X-Gm-Message-State: AOJu0YxBhQNECTNFIlpAOeVpMUqu6zt3Bgjbo/+jpOrA127YnNr6kiJM
	Kbexx6yUXd8nTAoR7/0XtRTh5EceoyidVqpcK3E9qg+Y+WSbjNslpAxhRaFj51OtdY7dE6GeFFK
	ILG5ELhFssB5Lj+7n3VjQIklq5W0BGfUcik2DDYa3PGGok/4V23tu4VF+RTc8bySrrM/yHulzir
	zA5fQS8/fWPg6O5ZTo0e1rurKIV11nc5qfqv3jUnQwHw==
X-Gm-Gg: ASbGncuiKcAd5h+opzsxfDOncV5N3kZhCPw7SM29L9L8aWiEVeUkAvywu/VR8WkKuOt
	UG2qZFSbP83sgvACpNhlM4dT2SURm2/920VcfFZrhPPL3VJopStBg4v2+NYgYqrjS+WdYACffFg
	==
X-Received: by 2002:a05:6122:8d5:b0:520:51a4:b81c with SMTP id 71dfb90a1353d-525891bfc08mr2198591e0c.6.1742397333473;
        Wed, 19 Mar 2025 08:15:33 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGw7muwol2OI7wSYL9a9iCyn+ZyN/NbRnjdL4AIqfECKKb7LsSD6rIVvzulorR8ijKfurSGNQLANVDULXCR0Sg=
X-Received: by 2002:a05:6122:8d5:b0:520:51a4:b81c with SMTP id
 71dfb90a1353d-525891bfc08mr2198425e0c.6.1742397332338; Wed, 19 Mar 2025
 08:15:32 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <cover.1730123433.git.lorenzo.stoakes@oracle.com>
 <zihwmp67m2lpuxbfktmztvjdyap7suzd75dowlw4eamu6bhjf3@6euydiqowc7h>
 <278393de-2729-4ed0-822c-87f33c7ce27e@redhat.com> <23000b6a-8a58-4c38-a032-ad62637d3fa4@lucifer.local>
In-Reply-To: <23000b6a-8a58-4c38-a032-ad62637d3fa4@lucifer.local>
From: Aleksandr Mikhalitsyn <aleksandr.mikhalitsyn@canonical.com>
Date: Wed, 19 Mar 2025 16:15:21 +0100
X-Gm-Features: AQ5f1JqxdWeNnEOv-kQ64TqNajnS4hkxmZIQ-2f_7rOqGOdfJG9iC0RXfJ9SbYY
Message-ID: <CAEivzxeSupJXyCZthc=vGbocJ-AWCq_=q2f_hMKe7pe_83Q86Q@mail.gmail.com>
Subject: Re: [PATCH v4 0/5] implement lightweight guard pages
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: David Hildenbrand <david@redhat.com>, James.Bottomley@hansenpartnership.com, 
	Liam.Howlett@oracle.com, akpm@linux-foundation.org, arnd@kernel.org, 
	brauner@kernel.org, chris@zankel.net, deller@gmx.de, hch@infradead.org, 
	jannh@google.com, jcmvbkbc@gmail.com, jeffxu@chromium.org, 
	jhubbard@nvidia.com, linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mattst88@gmail.com, muchun.song@linux.dev, 
	paulmck@kernel.org, richard.henderson@linaro.org, shuah@kernel.org, 
	sidhartha.kumar@oracle.com, surenb@google.com, tsbogend@alpha.franken.de, 
	vbabka@suse.cz, willy@infradead.org, criu@lists.linux.dev, 
	Andrei Vagin <avagin@gmail.com>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Mar 19, 2025 at 4:02=E2=80=AFPM Lorenzo Stoakes
<lorenzo.stoakes@oracle.com> wrote:
>
> On Wed, Mar 19, 2025 at 03:52:56PM +0100, David Hildenbrand wrote:
> > On 19.03.25 15:50, Alexander Mikhalitsyn wrote:
> > > On Mon, Oct 28, 2024 at 02:13:26PM +0000, Lorenzo Stoakes wrote:
>
> [snip]
>
>
> > >
> > > Dear Lorenzo,
> > > Dear colleagues,
> > >
> > > sorry about raising an old thread.
> > >
>
> No worries!
>
> > > It looks like this feature is now used in glibc [1]. And we noticed f=
ailures in CRIU [2]
> > > CI on Fedora Rawhide userspace. Now a question is how we can properly=
 detect such
> > > "guarded" pages from user space. As I can see from MADV_GUARD_INSTALL=
 implementation,
> > > it does not modify VMA flags anyhow, but only page tables. It means t=
hat /proc/<pid>/maps
> > > and /proc/<pid>/smaps interfaces are useless in this case. (Please, c=
orrect me if I'm missing
> > > anything here.)
>
> Sorry to hear that.

No problem at all ;)

>
> > >
> > > I wonder if you have any ideas / suggestions regarding Checkpoint/Res=
tore here. We (CRIU devs) are happy
> > > to develop some patches to bring some uAPI to expose MADV_GUARDs, but=
 before going into this we decided
> > > to raise this question in LKML.
>
> There's no need.
>
> >
> >
> > See [1] and [2]
> >
> > [1]
> > https://lkml.kernel.org/r/cover.1740139449.git.lorenzo.stoakes@oracle.c=
om
> > [2] https://lwn.net/Articles/1011366/
>
> As per David, there is already a feature heading for 6.15 which will allo=
w
> this to be exposed by /proc/$pid/pagemap.

Yeah, that's indeed very helpful!

>
> In addition, I plan to add a 'maybe has guard regions' flag that can be
> observed in smaps to assist narrowing down which VMAs to check.
>
> However unfortunately due to the nature of the feature there is no gettin=
g
> around the need to traverse page tables.
>
> That thread (and LWN article :) go into extensive detail as to why. In
> essence - it's the basis of its design to express this information at the
> page table level only, and any attempt to encode this at the VMA level
> (other than a 'maybe' flag) would eliminate the purpose of the feature.

Thank you very much for these explanations!
I'll read the LWN article too.

>
> Let me know if there's any way I can help!

Keep in contact! ;)

Kind regards,
Alex

>
> Cheers, Lorenzo
>
> >
> >
> > --
> > Cheers,
> >
> > David / dhildenb
> >
