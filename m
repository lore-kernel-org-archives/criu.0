Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB302877C3
	for <criu@lists.linux.dev>; Mon, 17 Nov 2025 18:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.46
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763404009; cv=none; b=k30TM0xye9Dyb7rTUgvPMFchk0IR7QXR1K5xkCyGEwr5+PhW5xb4S2F5xfJwf8KDiMnDC2is4N84xA05Z5UzVjXE44/ndCl4qxIJazFuWYk64SzVidRUD/6Q3oCcfPsucHuczc/57Rp0GkibvPs4Lk7q8a6Hh9cMgdtKMSK/bXg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763404009; c=relaxed/simple;
	bh=xFXLBaT5A6YdzvelhMPs70iIDnNGzABUclWZpVrkoMo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=tzod/xG3wolhreBmoxBC4ZOjHiIx8hI8a0L4PXS0YQFTpkaNE4w3NlKtoQiUbnnG0Hj6lKJYrs/sQUMXDZHSNnjwyLtSntsil5zAGsbAtDRZETAyGs3BwoV0pofnjjCpVwQGa1A9vFmOsPNjzxr0GBe3X4wMXiI3TnhGrOz5Obc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=MWtyWmsE; arc=none smtp.client-ip=209.85.210.46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="MWtyWmsE"
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-7c765f41346so497915a34.3
        for <criu@lists.linux.dev>; Mon, 17 Nov 2025 10:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1763404006; x=1764008806; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=alGbyc+yBrDtnDx+oU6ypOXsxlSRyXRgXCJucetSUPg=;
        b=MWtyWmsEbAm6uegAJIGSrjq7e3BdD04Q9CNG1WxKitDc+39CybVN8mbSb0xN+JgKFI
         2/q3BGWApAS+AYqfqNDNWYC+uonT8dapl+5pjVy33UMydkqXFzOlN+UXSkERhuJRMA7T
         K+0Y+gfH/2x/zboUeeOiKxeb5hmjumBAYDtf6eHZhaRvv122vIT7Pg2H+zBs5iBWIisS
         BUlfRUccFRL623kK50mQ7pytTtKu1epCaEK7oeWOmuAKIU7Li3bHvNbTtQShxXOvahRE
         IKUxJBLd/8NEDuK4XhPkdmc90xTunNHVvDKJbUe7slJFR5SHsSPbT+crQ4RvdIkxn2MG
         5xyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1763404006; x=1764008806;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=alGbyc+yBrDtnDx+oU6ypOXsxlSRyXRgXCJucetSUPg=;
        b=itgUx5iHOEGxPlZWm5w8WNdK2n2HTuWOP3cpnGZzlGt2pGsLFF0z0bXpZ8DD3hntuz
         474ayFjPYS934W64SxUwOfm2Yo/m60tkysa2KDPU8rjVOsouaujK/Sh1EP3c7Ivws0FQ
         RikNARZEMJrO1HQB1kR9tEvkCySyHZeA4r1RJrdurEVwoV45q2aMvX6i5Uzu838Ze/Do
         lNMs3k52QVWBa3Gd9tLFHcMcf2NyHWdlIbj/2wZgsfUrG1DZdlttAPFMFIyub/Tz7azr
         ci7uQEU3HzA1NMEpecE8HKiM4V7jiHBrjozjsWdAeM0UqFhzP3VWx2R4IXW+glUZfebP
         qL2A==
X-Forwarded-Encrypted: i=1; AJvYcCUPeGKkztz8q5bk8prkOjF4/RP2J9MMZXgMBLujnaL3+q8wIAe29QamuKqGWNBKifCPJGUH@lists.linux.dev
X-Gm-Message-State: AOJu0Yxjs7aMoWf/Lmcb98EzwaMCQOshcI+fEQOQN/txqMbaDCnyjL+Z
	j6mJNGqQ2YThhAqVTB+0icRypTdg+SwxFpdwL8s6I+KLOOjRK7Ejp/7F3x+XsG6IWXegapN2y4Q
	LUTKtU1HbsXEr843h/9hUlLYXrLZ7sK4=
X-Gm-Gg: ASbGncvJucWhIUsorIwqJspFpEKFwopib4JXfJG2B6j8khbIh5BRS2jHbR0UAS+OOSj
	6phNt/f+XOcAj3eugTtmHfR0W5BEdiPkyV0ua1FxRQZRR8lFYA+J2MFTOgw3ER6MAmzemKIdZru
	JXoyepSk6oCDNRBUp05mrEQc2DNo+1RQiiMl98hQj1R9+rjmT+/yMJg+JwHYayjIgxjb5AqFtCT
	xfmZjG++oaJvqt8nx9j1hB1Hg3nCcaK2ViEikugdflSmp2vAxmCvmftvqvrbw==
X-Google-Smtp-Source: AGHT+IFF61CUQlCQyuFHaJQCHfCMYrdPrh0r5dTlUOQtn7WQOt1YdjTPj9U5FmvA/UbUQBPmyGv7Ji5FWFKgePiGy0E=
X-Received: by 2002:a05:6870:e9a:b0:3c9:895a:d9ec with SMTP id
 586e51a60fabf-3e868f17bd8mr5239920fac.17.1763404006346; Mon, 17 Nov 2025
 10:26:46 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <cover.1763142412.git.lorenzo.stoakes@oracle.com>
 <CANaxB-yqsphFXvY0diEaHL+Bg4eJ+z_mqezxen9xVyoyL+4NMw@mail.gmail.com> <1c20ec44-0775-47e0-aabb-e1cf1f38ce94@lucifer.local>
In-Reply-To: <1c20ec44-0775-47e0-aabb-e1cf1f38ce94@lucifer.local>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 17 Nov 2025 10:26:34 -0800
X-Gm-Features: AWmQ_bk15XTDnUj2arkWOdO7K-a4XlaHRTnUWQ9fD4al7Mgd8GhoD1S1ts7TM_A
Message-ID: <CANaxB-zPuxtbpt7wcjDE1X5nv4yWp=JTq_MqWSfDce2gx-WKiA@mail.gmail.com>
Subject: Re: [PATCH 0/2] make VM_SOFTDIRTY a sticky VMA flag
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R . Howlett" <Liam.Howlett@oracle.com>, Vlastimil Babka <vbabka@suse.cz>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Cyrill Gorcunov <gorcunov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 17, 2025 at 3:33=E2=80=AFAM Lorenzo Stoakes
<lorenzo.stoakes@oracle.com> wrote:
>
> On Sun, Nov 16, 2025 at 04:53:36PM -0800, Andrei Vagin wrote:
> > On Fri, Nov 14, 2025 at 9:59=E2=80=AFAM Lorenzo Stoakes
> > <lorenzo.stoakes@oracle.com> wrote:
> > >
> > > Currently we set VM_SOFTDIRTY when a new mapping is set up (whether b=
y
> > > establishing a new VMA, or via merge) as implemented in __mmap_comple=
te()
> > > and do_brk_flags().
> > >
> > > However, when performing a merge of existing mappings such as when
> > > performing mprotect(), we may lose the VM_SOFTDIRTY flag.
> >
> > Losing VM_SOFTDIRTY is definitely a bug, thank you for fixing it.
> >
> > A separate concern is whether merging two VMAs should be permitted when
> > one has the VM_SOFTDIRTY flag set and another does not. I think the
> > merging operation should be disallowed.The  issue is that
>
>
> This patch doesn't change anything in terms of merging, it only _correctl=
y_
> marks VMAs as soft-dirty where certain, very specific, circumstances migh=
t
> result in a merged VMA being incorrectly indicated to not be soft-dirty
> when it in fact contains pages which are.

As I mentioned in the previous message, this patch is correct, and I
appreciate your effort to solve this issue. My comment was about whether
we should allow merging VMAs if one has VM_SOFTDIRTY and the other does
not. You are right, this is a separate question unrelated to this patch.

I recall correctly that initially, merging vma-s with different
VM_SORTDIRTY bit values was not allowed. It was a bit surprising that
this behavior was changed by Cyrill in 34228d473efe.  Cyrill was an
active CRIU contributor at the time, so we can't even blame anyone for
breaking CRIU :).

Thanks,
Andrei
