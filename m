Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEFA153BE8
	for <criu@lists.linux.dev>; Mon,  5 May 2025 20:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=170.10.129.124
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1746475541; cv=none; b=oHeCZhjiAilQzIPapG8PsLuRJK/LyCsMtMC6omG2slfbMBCp8kPpDgseg1Um6mJuVVfyVpkaLtfW4NF2hCGayB7nuC/ys1m4rdy8mNfW9lLuzcjifQRdB/o0UoVkeBdzxficMF55xCNmPcxN/agNsek28evRJHZ/Xzm7rEWzXoQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1746475541; c=relaxed/simple;
	bh=nacOnyrBarn+yAqaqC6CGmDtmnRJvYgxOqwOXj1IIc8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 In-Reply-To:Content-Type:Content-Disposition; b=qwgm4j5q9eZS/1W9PFes5RmondXlgvEg8Ak9LeLLUfIndeLRj+mSslXIaR+lOBHQ3vJ8sJ4Pb6wGPebehh+kBrXOo0jZ/dbaxSI+Qs9+4ZizMi4TrGQkl1rpptNiZCmL7ryMP/B0qmf11BqzxbeTOvV1FERuZgKaVgPcAZmKnpM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; spf=pass smtp.mailfrom=redhat.com; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.b=N+/ZnJo0; arc=none smtp.client-ip=170.10.129.124
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.b="N+/ZnJo0"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1746475538;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YFUdBwtJFHu0IdSQXDQrNEDkNHrYdeA6mBR+yrTNtIk=;
	b=N+/ZnJo05gKPipR146OvfLspdvcJV+eaImN0AbnYFcgv++6l+RLMsnFiS3+O5UG6HGPrhe
	DeJOaQfwFY2nzvNpgIUchOa1JBKgknFDkAQ6PahltpO2/ZaffNZy7YpWP5iAN3S/Pnpn++
	cMRviNFGUUJTR2vylRNutC1084Nwqj0=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-641-fvkBRsw2NqKTxJAocdcABQ-1; Mon, 05 May 2025 16:05:37 -0400
X-MC-Unique: fvkBRsw2NqKTxJAocdcABQ-1
X-Mimecast-MFC-AGG-ID: fvkBRsw2NqKTxJAocdcABQ_1746475536
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-6f50edda19eso63684886d6.1
        for <criu@lists.linux.dev>; Mon, 05 May 2025 13:05:37 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1746475536; x=1747080336;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=YFUdBwtJFHu0IdSQXDQrNEDkNHrYdeA6mBR+yrTNtIk=;
        b=mVYByPKdZDO3aR0/g1PAVbBFYuGy7uLsQ2lSBOFT0B8HGIBbvGzf8PnaUP81CpBXga
         Ds2qKGgg+qg1fqSyUH9H/bKzePHXxnQln8M8xVPbbRIa+sKrZ0O8BGy5qUhrkddswFRE
         kG7PISktYiRtkVtm5IuY1WsZ2DqtcgQQlJKHBe8PZvLIR+ddK08Q/ViSr71A8mBlVEqN
         3PMQOhUOaHRIyg4Y2nULIslq63OqRI0pfS0GE1efoLCKop3jREjmw6jvXPbLXDZo9TA5
         wFiz0PA5fwpWZPfs4sKRBei28Qqm/xvrQLBQnBIcnERElYHtf83EvGAhrvSzLpGkcp9H
         Q97g==
X-Forwarded-Encrypted: i=1; AJvYcCWpZuu8c9YihpTQM2VptShmTB2pttqH9IiXYta2g4Qv1i77cmK/wvP+PEnaM7jg1ylwgRZV@lists.linux.dev
X-Gm-Message-State: AOJu0YzH/4vWHWXirvfxbubRj13oVXCmz4IrPN1i22O2bj1Pj4I8RhOb
	zmBfCRFqGLPlt1jqTGhVPRrPJV/qzpH6gxgvhyGOTY66ThKdWmb0QY0np1hoJdIl7O9Hy0g82Ry
	nTLbcRdPzSVtz8BA81hleCVVi6qBP4tKMPHhsMnBA7dvbCBWfPYc=
X-Gm-Gg: ASbGnctl9Qo3CI+mIGTJlhRWYiAgKU84xwmxBNkvvpZJtFpoxFddIqSEyHI3YS0UbWH
	36ucLj1MtaFywpvn40yBEG0wXhrwaF0DVrqsxuRsITKgWm9L43y3SeIkpl3Q++fVXj6m4R4nH4p
	LXz86b4eBPV/x21LrUKwi38mknwGOgRMyvDV6ac94Mpema87hJ9Y1j3BuDOOTUQDykCTdTInbIK
	mrobyJUyApQoG7NdJRrxwPEylC/rE7C79eKDPBgBr/QGLiE55w8USD1eSoVC2oXtcOr5pei9Itg
	N54=
X-Received: by 2002:a05:6214:411a:b0:6f4:c602:806e with SMTP id 6a1803df08f44-6f528c51f14mr123959886d6.13.1746475536599;
        Mon, 05 May 2025 13:05:36 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGAX8vD/Mhme2rAizgX3udqaLznlk0blCrJd5nt93pvyI5CBbUh+Ubh3gass9cVF6sOpMENQw==
X-Received: by 2002:a05:6214:411a:b0:6f4:c602:806e with SMTP id 6a1803df08f44-6f528c51f14mr123959606d6.13.1746475536265;
        Mon, 05 May 2025 13:05:36 -0700 (PDT)
Received: from x1.local ([85.131.185.92])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-6f50f4826ddsm59766116d6.101.2025.05.05.13.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 05 May 2025 13:05:35 -0700 (PDT)
Date: Mon, 5 May 2025 16:05:32 -0400
From: Peter Xu <peterx@redhat.com>
To: Kyle Huey <me@kylehuey.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	open list <linux-kernel@vger.kernel.org>, linux-mm@kvack.org,
	criu@lists.linux.dev, Robert O'Callahan <robert@ocallahan.org>
Subject: Re: Suppress pte soft-dirty bit with UFFDIO_COPY?
Message-ID: <aBkaDN7N_6qDGdIz@x1.local>
References: <CAP045Ap3e6x52TvB8WyBHBjJ8HYtAmnKnGgj_fog3P+F5igP-A@mail.gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
In-Reply-To: <CAP045Ap3e6x52TvB8WyBHBjJ8HYtAmnKnGgj_fog3P+F5igP-A@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UD05sVZd4IGm3eL8TR5xM9OOb2G4AN3vyh6FPWeuNfY_1746475536
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi, Kyle,

On Mon, May 05, 2025 at 09:37:01AM -0700, Kyle Huey wrote:
> tl;dr I'd like to add UFFDIO_COPY_MODE_DONTSOFTDIRTY that does not add
> the _PAGE_SOFT_DIRTY bit to the relevant pte flags. Any
> thoughts/objections?
> 
> The kernel has a "soft-dirty" bit on ptes which tracks if they've been
> written to since the last time /proc/pid/clear_refs was used to clear
> the soft-dirty bit. CRIU uses this to track which pages have been
> modified since a previous checkpoint and reduce the size of the
> checkpoints taken. I would like to use this in my debugger[0] to track
> which pages a program function dirties when that function is invoked
> from the debugger.
> 
> However, the runtime environment for this function is rather unusual.
> In my debugger, the process being debugged doesn't actually exist
> while it's being debugged. Instead, we have a database of all program
> state (including registers and memory values) from when the process
> was executed. It's in some sense a giant core dump that spans multiple
> points in time. To execute a program function from the debugger we
> rematerialize the program state at the desired point in time from our
> database.
> 
> For performance reasons, we fill in the memory lazily[1] via
> userfaultfd. This makes it difficult to use the soft-dirty bit to
> track the writes the function triggers, because UFFDIO_COPY (and
> friends) mark every page they touch as soft-dirty. Because we have the
> canonical source of truth for the pages we materialize via UFFDIO_COPY
> we're only interested in what happens after the userfaultfd operation.
> 
> Clearing the soft-dirty bit is complicated by two things:
> 1. There's no way to clear the soft-dirty bit on a single pte, so
> instead we have to clear the soft-dirty bits for the entire process.
> That requires us to process all the soft-dirty bits on every other pte
> immediately to avoid data loss.
> 2. We need to clear the soft-dirty bits after the userfaultfd
> operation, but in order to avoid racing with the task that triggered
> the page fault we have to do a non-waking copy, then clear the bits,
> and then separately wake up the task.
> 
> To work around all of this, we currently have a 4 step process:
> 1. Read /proc/pid/pagemap and note all ptes that are soft-dirty.
> 2. Do the UFFDIO_COPY with UFFDIO_COPY_MODE_DONTWAKE.
> 3. Write to /proc/pid/clear_refs to clear soft-dirty bits across the process.
> 4. Do a UFFDIO_WAKE.
> 
> The overhead of all of this (particularly step 1) is a millisecond or
> two *per page* that we lazily materialize, and while that's not
> crippling for our purposes, it is rather undesirable. What I would
> like to have instead is a UFFDIO_COPY mode that leaves the soft-dirty
> bit unchanged, i.e. a UFFDIO_COPY_MODE_DONTSOFTDIRTY. Since we clear
> all the soft-dirty bits once after setting up all the mmaps in the
> process the relevant ptes would then "just do the right thing" from
> our perspective.
> 
> But I do want to get some feedback on this before I spend time writing
> any code. Is there a reason not to do this? Or an alternate way to
> achieve the same goal?

Have you looked at the wr-protect mode, and UFFDIO_COPY_MODE_WP for _COPY?

If sync fault is a perf concern for frequent writes, just to mention at
least latest Linux also supports async tracking (UFFD_FEATURE_WP_ASYNC),
which is almost exactly soft dirty bits to me, though it solves a few
issues it has on e.g. false positives over vma merging and swapping, or
like you said missing of finer granule reset mechanisms.

Maybe you also want to have a look at the pagemap ioctl introduced some
time ago ("Pagemap Scan IOCTL", which, IIRC was trying to use uffd-wp in
soft-dirty-like way):

https://www.kernel.org/doc/Documentation/admin-guide/mm/pagemap.rst

> 
> If this is generally sensible, then a couple questions:
> 1. Do I need a UFFD_FEATURE flag for this, or is it enough for a
> program to be able to detect the existence of a
> UFFDIO_COPY_MODE_DONTSOFTDIRTY by whether the ioctl accepts the flag
> or returns EINVAL? I would tend to think the latter.

The latter requires all the setups needed, and an useless ioctl to probe.
Not a huge issue, but since userfaultfd is extensible, a feature flag might
be better as long as a new feature is well defined.

> 2. Should I add this mode for the other UFFDIO variants (ZEROPAGE,
> MOVE, etc) at the same time even if I don't have any use for them?

Probably not.  I don't see a need to implement something just to make the
API look good..  If any chunk of code in the Linux kernel has no plan to be
used, we should probably not adding them since the start..

Thanks,

-- 
Peter Xu

