Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C801428033F
	for <criu@lists.linux.dev>; Mon,  5 May 2025 22:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.208.179
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1746483318; cv=none; b=O6OzWorh86bXG2P/ZA1iBaQAOeQS5hT+L7XMmB0n0GrSABHQeCEGELIkXsgGDwkx+blIzh+2zRQ+UI4xSswIHRIJtyVlI4qgFEOs+QKYntzAv19PcpWRbHOqlwvBMJm7uT+jHWretFTK2MMl2sv+dJ2kNKBrPgAs++GIV+BGxIE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1746483318; c=relaxed/simple;
	bh=CR+pLE1ztr65gg7kzvoU5YS0CTmgYB7fdUWiHfpbjWc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ZNGp78COCZT5+AXC1iCW7iooKR3ybO3f1LSmcqbRavcYQ/EpP4r1TC04LXok7dgZ+gWdwlkI99SgMQAq9wDfxbDQxCjvI7ALEuK6xWYHEFUnC/F1LehTyqOQYnCrc+IMj2xsN0VPEE79e+GWtTBMpi8k/hXos3Pw2N+WnDzEDio=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylehuey.com; spf=pass smtp.mailfrom=kylehuey.com; dkim=pass (2048-bit key) header.d=kylehuey.com header.i=@kylehuey.com header.b=Z6WErSPX; arc=none smtp.client-ip=209.85.208.179
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylehuey.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylehuey.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kylehuey.com header.i=@kylehuey.com header.b="Z6WErSPX"
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-30bfb6ab47cso44072011fa.3
        for <criu@lists.linux.dev>; Mon, 05 May 2025 15:15:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kylehuey.com; s=google; t=1746483314; x=1747088114; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=TQ5eBrFfOmcah0yJB/jEfTuCEypZVE8gaZUWNHeUUC8=;
        b=Z6WErSPX9AtAuDPNli4frgRH8WfCGPz6bJ3MCIECZrxeUTF2UTQdtd0gJXGOCvXlOX
         fLgBc9B5xMHqoo4o2bxG+FYRZrE1kX+OFKUP82/NPtPvE3VXPqdVdAcrc8DB3KZpk+fC
         IMyAKCd39rmuc99vt+uTl2OzIY6PSZCXmcKJroYsu4/QZ1cwQx+U1OvRklJ5qR8tm/Ch
         T6e67P32IZr2xR2PfQZmdbkR2yPWfo5OzXN4tS5E035lVtvXrqoqMpQg41gPhLFzgYvS
         NuLLB8Q585YzLxMKxU0w5ufpEsqIluPsusNjxDKPZh7y/8gOkNK5sfQk2TeQ9tDcL0au
         w+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1746483314; x=1747088114;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=TQ5eBrFfOmcah0yJB/jEfTuCEypZVE8gaZUWNHeUUC8=;
        b=A6VRsDaqqQMtnjGEj4p5yrvBkuazEtOTnWRaLnXr6TZ+v/VvV4NKksKbQ6D7gm5wb+
         CSJv1ZjSO5v0RaQKFH9d6kya609uGo0bIlS431rDHvPPgIbCKN3MTv54iBlygIr40koL
         2nGhbvGiG3dVv0G7v4Tzoc9dk/ulZ3bckOLR3pzf94z3s41VjGvX4fHv8aUvOYJcNQKA
         4o+kBu8komn7A85bLdvWY2GnMPZ84pntEQyAJaMDJUUzCR+Wx3B3viFwFVIyUMBnvZym
         IXIDzorn7DBpF1pk6UMzziy1zeqFOAbG1t45I/My6FNSJaF5ipc5tf4yA2LcTJFYwcGl
         SsWw==
X-Forwarded-Encrypted: i=1; AJvYcCXefqg5wZwdKK53B7RpNYSbE5LJuuR8fnt8fi3Ccj+yBDg/AxII3t8BIsDAdcxq01OHdUwy@lists.linux.dev
X-Gm-Message-State: AOJu0YztmsuES+iKHHQ0imn9nPr/SJ9ke9cp66zRNtaRgaOeeytCG+si
	ce88iD7RDQg/4m1i4fuJDZgjaEiRamju++2gNIWUx+vTvMRSSbyG/GTLbjOuqtUNooGMijI52fH
	C3BGjXCHRq2kNQjvupp4H09uuoT0dsG1qNTUj
X-Gm-Gg: ASbGncvVLLm1HM2xp+ae8qQ9UOKX9RFPXElASu3bqDBkuVuZy6dfhrNt4f/F19E6DtY
	6d68164RFvXjZj5N01XpF7Xhmaf613E5xbKcFlpy/c2Xaad3xguZhlXeMO21mdzVYGzNV1qpN8a
	5EsoNFM7b5HNswuQrer12+zA==
X-Google-Smtp-Source: AGHT+IFgzVRcS9mdsTk87FEhrDFQ5jFKeoi6nutbirWAHEtPPAbw81TGSNj3TVoWMr7WdMW7l5qoV87uzdF62e4sk08=
X-Received: by 2002:a2e:be08:0:b0:31a:6644:25c with SMTP id
 38308e7fff4ca-3264f00f29amr3080161fa.12.1746483313188; Mon, 05 May 2025
 15:15:13 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CAP045Ap3e6x52TvB8WyBHBjJ8HYtAmnKnGgj_fog3P+F5igP-A@mail.gmail.com>
 <aBkaDN7N_6qDGdIz@x1.local>
In-Reply-To: <aBkaDN7N_6qDGdIz@x1.local>
From: Kyle Huey <me@kylehuey.com>
Date: Mon, 5 May 2025 15:15:00 -0700
X-Gm-Features: ATxdqUEzTn2NHO1OHMFM-6gWIqCZ6B2vpcStPrXwsgZOLdP2CnJ9U-2q1q9HPeQ
Message-ID: <CAP045ArAVtR6_Y-WWcqpB54Z+fwNYSWSyrTZKjctocwA0sK5eg@mail.gmail.com>
Subject: Re: Suppress pte soft-dirty bit with UFFDIO_COPY?
To: Peter Xu <peterx@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, open list <linux-kernel@vger.kernel.org>, 
	linux-mm@kvack.org, criu@lists.linux.dev, 
	"Robert O'Callahan" <robert@ocallahan.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, May 5, 2025 at 1:05=E2=80=AFPM Peter Xu <peterx@redhat.com> wrote:
>
> Hi, Kyle,
>
> On Mon, May 05, 2025 at 09:37:01AM -0700, Kyle Huey wrote:
> > tl;dr I'd like to add UFFDIO_COPY_MODE_DONTSOFTDIRTY that does not add
> > the _PAGE_SOFT_DIRTY bit to the relevant pte flags. Any
> > thoughts/objections?
> >
> > The kernel has a "soft-dirty" bit on ptes which tracks if they've been
> > written to since the last time /proc/pid/clear_refs was used to clear
> > the soft-dirty bit. CRIU uses this to track which pages have been
> > modified since a previous checkpoint and reduce the size of the
> > checkpoints taken. I would like to use this in my debugger[0] to track
> > which pages a program function dirties when that function is invoked
> > from the debugger.
> >
> > However, the runtime environment for this function is rather unusual.
> > In my debugger, the process being debugged doesn't actually exist
> > while it's being debugged. Instead, we have a database of all program
> > state (including registers and memory values) from when the process
> > was executed. It's in some sense a giant core dump that spans multiple
> > points in time. To execute a program function from the debugger we
> > rematerialize the program state at the desired point in time from our
> > database.
> >
> > For performance reasons, we fill in the memory lazily[1] via
> > userfaultfd. This makes it difficult to use the soft-dirty bit to
> > track the writes the function triggers, because UFFDIO_COPY (and
> > friends) mark every page they touch as soft-dirty. Because we have the
> > canonical source of truth for the pages we materialize via UFFDIO_COPY
> > we're only interested in what happens after the userfaultfd operation.
> >
> > Clearing the soft-dirty bit is complicated by two things:
> > 1. There's no way to clear the soft-dirty bit on a single pte, so
> > instead we have to clear the soft-dirty bits for the entire process.
> > That requires us to process all the soft-dirty bits on every other pte
> > immediately to avoid data loss.
> > 2. We need to clear the soft-dirty bits after the userfaultfd
> > operation, but in order to avoid racing with the task that triggered
> > the page fault we have to do a non-waking copy, then clear the bits,
> > and then separately wake up the task.
> >
> > To work around all of this, we currently have a 4 step process:
> > 1. Read /proc/pid/pagemap and note all ptes that are soft-dirty.
> > 2. Do the UFFDIO_COPY with UFFDIO_COPY_MODE_DONTWAKE.
> > 3. Write to /proc/pid/clear_refs to clear soft-dirty bits across the pr=
ocess.
> > 4. Do a UFFDIO_WAKE.
> >
> > The overhead of all of this (particularly step 1) is a millisecond or
> > two *per page* that we lazily materialize, and while that's not
> > crippling for our purposes, it is rather undesirable. What I would
> > like to have instead is a UFFDIO_COPY mode that leaves the soft-dirty
> > bit unchanged, i.e. a UFFDIO_COPY_MODE_DONTSOFTDIRTY. Since we clear
> > all the soft-dirty bits once after setting up all the mmaps in the
> > process the relevant ptes would then "just do the right thing" from
> > our perspective.
> >
> > But I do want to get some feedback on this before I spend time writing
> > any code. Is there a reason not to do this? Or an alternate way to
> > achieve the same goal?
>
> Have you looked at the wr-protect mode, and UFFDIO_COPY_MODE_WP for _COPY=
?
>
> If sync fault is a perf concern for frequent writes, just to mention at
> least latest Linux also supports async tracking (UFFD_FEATURE_WP_ASYNC),
> which is almost exactly soft dirty bits to me, though it solves a few
> issues it has on e.g. false positives over vma merging and swapping, or
> like you said missing of finer granule reset mechanisms.
>
> Maybe you also want to have a look at the pagemap ioctl introduced some
> time ago ("Pagemap Scan IOCTL", which, IIRC was trying to use uffd-wp in
> soft-dirty-like way):
>
> https://www.kernel.org/doc/Documentation/admin-guide/mm/pagemap.rst


Thanks. This is all very helpful and I think I can construct what I
need out of these building blocks.

- Kyle

> > If this is generally sensible, then a couple questions:
> > 1. Do I need a UFFD_FEATURE flag for this, or is it enough for a
> > program to be able to detect the existence of a
> > UFFDIO_COPY_MODE_DONTSOFTDIRTY by whether the ioctl accepts the flag
> > or returns EINVAL? I would tend to think the latter.
>
> The latter requires all the setups needed, and an useless ioctl to probe.
> Not a huge issue, but since userfaultfd is extensible, a feature flag mig=
ht
> be better as long as a new feature is well defined.
>
> > 2. Should I add this mode for the other UFFDIO variants (ZEROPAGE,
> > MOVE, etc) at the same time even if I don't have any use for them?
>
> Probably not.  I don't see a need to implement something just to make the
> API look good..  If any chunk of code in the Linux kernel has no plan to =
be
> used, we should probably not adding them since the start..
>
> Thanks,
>
> --
> Peter Xu
>
