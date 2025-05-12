Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6206F23AE62
	for <criu@lists.linux.dev>; Mon, 12 May 2025 15:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=170.10.129.124
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1747065266; cv=none; b=ATtw3M9+7nGsR1yQTlnQP2Xry7IqtVVqKwwhbAmeoJjk/JuWgWViywMj6gcPMPIzcw1b/gL4/v1S08cR03d2oLP87AUfcn4SA9TvvV7Iaz0zfuI2mTO6JalfmLE9dgsfC7Cf5n/uiKx9ON6Y3fvo6xRMJAbJs7Ux3X/AZEjZE0s=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1747065266; c=relaxed/simple;
	bh=qfyrJEHn6yZqztQ8qShq6S681pkXysOAYNxOeJNOrdU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 In-Reply-To:Content-Type:Content-Disposition; b=uDjEKX2pfLVHd/AYhCHnRwBrBdNto8P2HP/Ci85aTpdfUep13n5sUA79V9N1s4Zw4kqYjDoe+pCPezONV4kvz/QTWWe4gRU0qbRBMY1tO8Fz4LtbElHMqbttrK+DtpdFwuS/uc4SJOz9Q9d4M043OqrYKkBL2N4mqZCh8Lq+Kfo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; spf=pass smtp.mailfrom=redhat.com; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.b=K4pdjbqf; arc=none smtp.client-ip=170.10.129.124
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.b="K4pdjbqf"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1747065263;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5PiiNv5uyVSUS0u0nlImNDdFDgHHu9GbJcbLZJOQT9M=;
	b=K4pdjbqfINpRLxflEBbJWgb3GcZ8It8bVmoKKifPQMneeWmE5Iq6w8o4ygLHASxEk9fHpV
	N+SlhZ3irZo+zv35hF8XyBnrOMlVLhTzTAYp6xQs9PlnCcSltFtS+yG8r8WkezgbHAAtRc
	5sAIw7He0ocpJhdQSi/IrSe78wqwDwc=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-329-5NzaKw92Nyy8kgNzrxmNaw-1; Mon, 12 May 2025 11:54:21 -0400
X-MC-Unique: 5NzaKw92Nyy8kgNzrxmNaw-1
X-Mimecast-MFC-AGG-ID: 5NzaKw92Nyy8kgNzrxmNaw_1747065261
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-6f6f2c41eddso33245776d6.2
        for <criu@lists.linux.dev>; Mon, 12 May 2025 08:54:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1747065261; x=1747670061;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :mime-version:references:message-id:subject:cc:to:from:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=5PiiNv5uyVSUS0u0nlImNDdFDgHHu9GbJcbLZJOQT9M=;
        b=TgDtm8206symlIBRs40i+iAGHbzZi27nvfu/VckOwBANvPFuNiFDvtZ5RWpcccKb80
         eK9leyLCF6a9cxATtiLtIR2JNV/neURmBxvpyONgBGs6fwmmqwwXnw5oaNhPMQF8KnC6
         s5zBXN/tzYTLLGqt4KgNWWPhf7g7ZSoidI9ZXaO4l4awLfeWi/6j6vSxVesQkUklYLJB
         pfq1UnroaeP7JxCIPRC/MYYfgV/9JJGztZiGKWf/b+a+8VIS55vvqDIu8ls/EI+5+6to
         7UL9o/W2C3j301uUseBgNapHW7v7ybxDBzc7/zzwrtmq/7+pbrv/MyHu1nAnjQN2yjw8
         SyOg==
X-Forwarded-Encrypted: i=1; AJvYcCUKMq74FGF1Ma+fYF6AUugWFuPEGMmXhF572vYxZvu9skWg8lMRdvG7Pypo3mbmnsowZhWm@lists.linux.dev
X-Gm-Message-State: AOJu0YznuaE8wewuRzlnlyTNhNf9dk/SAEsAC8eupbERHMy9SN9yW6GP
	afLUh+gpjB1tFFDPSXrkCtMrArNzwb3fua7EhvziyeU++s4jxyFioMTM27s71QqIJjts5p6e23g
	3Ckj/KYCfT0Efdbq+M2bAUG7oO3MI3cQse2tknIKzHQ/1/M1A+eQ=
X-Gm-Gg: ASbGncvpl6/J8KF9e8778XueUodJsT/RVnA6NXGf0CuR0xNWpY3FOhk/3w7fWBpt7or
	FJYmFQX2Q0ig1PnSNciXQo3mLvVe8E+TXSw++caQanWiX2WS4r8MDmGFm9DvqWduN5y15KSBozZ
	o2rALoFZ26DKfvy+0IlnLycRFGybXk7dCiWuhZ32GTdwoUvFdJIf61ZkSkEAJW78VJjPW77iZCj
	UMh1gmZ9Bf4A10nMK4V9isU26HgyF737xwXyVVHHBbedm7Tc/9m6+nBTpYOr9j2pK8dhGQL08AV
	Hig=
X-Received: by 2002:a05:6214:cc6:b0:6f2:a457:19a with SMTP id 6a1803df08f44-6f6e47f35ddmr223570586d6.25.1747065261007;
        Mon, 12 May 2025 08:54:21 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGt5QJ730e9vS/CHAeWSroZKVwd/nUpoKNZ+4h9isdxMULceGefTs46ICee1XcqyXPlx9/AxA==
X-Received: by 2002:a05:6214:cc6:b0:6f2:a457:19a with SMTP id 6a1803df08f44-6f6e47f35ddmr223570356d6.25.1747065260602;
        Mon, 12 May 2025 08:54:20 -0700 (PDT)
Received: from x1.local ([85.131.185.92])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-6f6e3a472b3sm54258846d6.77.2025.05.12.08.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 12 May 2025 08:54:20 -0700 (PDT)
Date: Mon, 12 May 2025 11:54:17 -0400
From: Peter Xu <peterx@redhat.com>
To: Kyle Huey <me@kylehuey.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	open list <linux-kernel@vger.kernel.org>, linux-mm@kvack.org,
	criu@lists.linux.dev, Robert O'Callahan <robert@ocallahan.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Mike Rapoport <rppt@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>
Subject: Re: Suppress pte soft-dirty bit with UFFDIO_COPY?
Message-ID: <aCIZqV6mEQZftFvA@x1.local>
References: <CAP045Ap3e6x52TvB8WyBHBjJ8HYtAmnKnGgj_fog3P+F5igP-A@mail.gmail.com>
 <aBkaDN7N_6qDGdIz@x1.local>
 <CAP045ArAVtR6_Y-WWcqpB54Z+fwNYSWSyrTZKjctocwA0sK5eg@mail.gmail.com>
 <CAP045AoWZQZvLR8B0h09XL=cS2aD3yDwtthdeZ64JWEOPkZ_=w@mail.gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
In-Reply-To: <CAP045AoWZQZvLR8B0h09XL=cS2aD3yDwtthdeZ64JWEOPkZ_=w@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nJhv5vKzC5yX1wCzzp_kYGaNMoZ9R6L234DQadzgQmE_1747065261
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Sun, May 11, 2025 at 08:06:03PM -0700, Kyle Huey wrote:
> On Mon, May 5, 2025 at 3:15 PM Kyle Huey <me@kylehuey.com> wrote:
> >
> > On Mon, May 5, 2025 at 1:05 PM Peter Xu <peterx@redhat.com> wrote:
> > >
> > > Hi, Kyle,
> > >
> > > On Mon, May 05, 2025 at 09:37:01AM -0700, Kyle Huey wrote:
> > > > tl;dr I'd like to add UFFDIO_COPY_MODE_DONTSOFTDIRTY that does not add
> > > > the _PAGE_SOFT_DIRTY bit to the relevant pte flags. Any
> > > > thoughts/objections?
> > > >
> > > > The kernel has a "soft-dirty" bit on ptes which tracks if they've been
> > > > written to since the last time /proc/pid/clear_refs was used to clear
> > > > the soft-dirty bit. CRIU uses this to track which pages have been
> > > > modified since a previous checkpoint and reduce the size of the
> > > > checkpoints taken. I would like to use this in my debugger[0] to track
> > > > which pages a program function dirties when that function is invoked
> > > > from the debugger.
> > > >
> > > > However, the runtime environment for this function is rather unusual.
> > > > In my debugger, the process being debugged doesn't actually exist
> > > > while it's being debugged. Instead, we have a database of all program
> > > > state (including registers and memory values) from when the process
> > > > was executed. It's in some sense a giant core dump that spans multiple
> > > > points in time. To execute a program function from the debugger we
> > > > rematerialize the program state at the desired point in time from our
> > > > database.
> > > >
> > > > For performance reasons, we fill in the memory lazily[1] via
> > > > userfaultfd. This makes it difficult to use the soft-dirty bit to
> > > > track the writes the function triggers, because UFFDIO_COPY (and
> > > > friends) mark every page they touch as soft-dirty. Because we have the
> > > > canonical source of truth for the pages we materialize via UFFDIO_COPY
> > > > we're only interested in what happens after the userfaultfd operation.
> > > >
> > > > Clearing the soft-dirty bit is complicated by two things:
> > > > 1. There's no way to clear the soft-dirty bit on a single pte, so
> > > > instead we have to clear the soft-dirty bits for the entire process.
> > > > That requires us to process all the soft-dirty bits on every other pte
> > > > immediately to avoid data loss.
> > > > 2. We need to clear the soft-dirty bits after the userfaultfd
> > > > operation, but in order to avoid racing with the task that triggered
> > > > the page fault we have to do a non-waking copy, then clear the bits,
> > > > and then separately wake up the task.
> > > >
> > > > To work around all of this, we currently have a 4 step process:
> > > > 1. Read /proc/pid/pagemap and note all ptes that are soft-dirty.
> > > > 2. Do the UFFDIO_COPY with UFFDIO_COPY_MODE_DONTWAKE.
> > > > 3. Write to /proc/pid/clear_refs to clear soft-dirty bits across the process.
> > > > 4. Do a UFFDIO_WAKE.
> > > >
> > > > The overhead of all of this (particularly step 1) is a millisecond or
> > > > two *per page* that we lazily materialize, and while that's not
> > > > crippling for our purposes, it is rather undesirable. What I would
> > > > like to have instead is a UFFDIO_COPY mode that leaves the soft-dirty
> > > > bit unchanged, i.e. a UFFDIO_COPY_MODE_DONTSOFTDIRTY. Since we clear
> > > > all the soft-dirty bits once after setting up all the mmaps in the
> > > > process the relevant ptes would then "just do the right thing" from
> > > > our perspective.
> > > >
> > > > But I do want to get some feedback on this before I spend time writing
> > > > any code. Is there a reason not to do this? Or an alternate way to
> > > > achieve the same goal?
> > >
> > > Have you looked at the wr-protect mode, and UFFDIO_COPY_MODE_WP for _COPY?
> > >
> > > If sync fault is a perf concern for frequent writes, just to mention at
> > > least latest Linux also supports async tracking (UFFD_FEATURE_WP_ASYNC),
> > > which is almost exactly soft dirty bits to me, though it solves a few
> > > issues it has on e.g. false positives over vma merging and swapping, or
> > > like you said missing of finer granule reset mechanisms.
> > >
> > > Maybe you also want to have a look at the pagemap ioctl introduced some
> > > time ago ("Pagemap Scan IOCTL", which, IIRC was trying to use uffd-wp in
> > > soft-dirty-like way):
> > >
> > > https://www.kernel.org/doc/Documentation/admin-guide/mm/pagemap.rst
> >
> >
> > Thanks. This is all very helpful and I think I can construct what I
> > need out of these building blocks.
> >
> > - Kyle
> 
> That works like a charm, thanks.
> 
> The only problem I ran into is that the man page for userfaultfd(2)
> claims there's a handshake pattern where you can call UFFDIO_API
> twice, once with 0 to enumerate all supported features, and then again
> with the feature mask you want to initialize the API. In reality the
> API only permits a single UFFDIO_API call because of the internal
> UFFD_FEATURE_INITIALIZED flag, so doing this handshake requires
> creating a sacrificial fd.

This is true, almost all apps I'm aware that are using userfaultfd needs
that.  It's indeed confusing.

> 
> If the man page is not just totally wrong then this may have been an
> unintentional regression from 22e5fe2a2a279.

IMHO 22e5fe2a2a279 was correct, and it fixed a possible race due to
ctx->state before. The new cmpxchg() plus the INITIALIZED flag should avoid
the race.

In this case it should be the man page that was wrong since this commit of
man page, afaict:

commit a252b3345f5b0a4ecafa7d4fb1ac73cb4fd4877f (HEAD)
Author: Axel Rasmussen <axelrasmussen@google.com>
Date:   Tue Oct 3 12:45:43 2023 -0700

    ioctl_userfaultfd.2: Describe two-step feature handshake

I'll see if Axel / Mike / Andrea has any comment, otherwise I'll propose a
patch to fix the man-pages and state the fact (that we need a sacrificial
fd).

Maybe I should really add the UFFDIO_FEATURES ioctl to allow fetching the
feature flags from kernel separately, considering how much trouble we've
hit with this whole thing..

Thanks,

-- 
Peter Xu

