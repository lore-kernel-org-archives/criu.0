Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A1442E42E
	for <criu@lists.linux.dev>; Tue,  1 Sep 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.179
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1788232180; cv=pass; b=Yvev5zo7k4fFxuW7aBBoP57LWRQghG3HcNOfCLzD+OIKi5JUhbTgPRgHgDTRd1KtoHH0bx7rW/ncRPQL3KhqvD6BfSIv/azk0D69MxEt6khybLXKvmjesd+w7BbEtP8WyYGf36GMRb1SPgJJ1FCM20ZyMUr5kO4vC85T3X64A5Y=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1788232180; c=relaxed/simple;
	bh=HIAZJiHtWz9+gMtzrM8NAa6vkGAgKVgfGJCpQqDbBwc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=dJEHNmnxru2Kfl41xWUABK7zTUDzpLa7XUx3jlH48ro5o9Zblj9A/X54N8BnZ2tGsslGIcmXHCrHWTYvktGHUPGFCaYOlE14kCkKUWkXp8G2i17TiW72AXd9YratOHcRQF9rH6nT9U/Pv4ylihKIitxrqf60/GbtOdgInpwZLEY=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=RGKJimDT; arc=pass smtp.client-ip=209.85.160.179
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="RGKJimDT"
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-52faa58bff5so144761cf.0
        for <criu@lists.linux.dev>; Mon, 31 Aug 2026 20:09:38 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1788232177; cv=none;
        d=google.com; s=arc-20260327;
        b=ETE5A3BkpwcH6Ay7cFaptpiiKPPPf0QbN6OS2iLW58QnSM/YjIBGrNnNnu6+3FceYN
         5OWbKZM9P8+YbUZ52DlLJYFBmUAgQ4j6oCBdRDbOd8+1DLb1WxxAFyaTvFS4NI3+V6kr
         j4HpZYHz/dhSWRr+riCuZuQcFMltBnw6FTdbiBo2NkOHn8+4HsX7MBtjGtXWIJNBEBfT
         CheNil4CYPqAMC33bOHcRr//YKZc+a3geBon8JMIzH2hZrSFnVgghveVjQ8UjC2R6aAG
         Us8kxfDpuDKVz6tnytlCRwXO83RMS65QyAGW3zl63STQzzzJJOQbOyGCrrFFMSTwHjZn
         2Utg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9vK9K2uO+ydqxGT6ll2fvxAZEy1YLj18ZKGE/a2jP08=;
        fh=sptDm0qMii435QmlWEyP8ODmhXE4AOYtobPpgKPe3IY=;
        b=pFSXtj6dC0z8TH+nHpyj6/qD+FkodZ3CnUyMh2KEz1PFjk3wSPRsX4EPhlLUeKDrN1
         yHrkbpu23IU+8H9BAaG/3CASdEOXAYDbY2FOe/7BR9JFd/RIjXtAmYiK+48ZrZv4f4Dq
         4LSigaSYf+BqwFAnzAH7ADuYDg3DafsI+ZuKIBYcW4ln709n4ZgFlt8EmKlh+/KV3YUX
         KKs3qJ2ll3P2Bro9e06+kUmOJFKLppt9nGuRqLTFVXkmAMliu0ldsM9883zzBuqOL586
         nMW3WQOS7FOHrpsRxtrXb7GvSYP7b8UZy+5h5wiFASoJFqWBgRVMGasFBzTjv7kjWqe6
         wjfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1788232177; x=1788836977; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9vK9K2uO+ydqxGT6ll2fvxAZEy1YLj18ZKGE/a2jP08=;
        b=RGKJimDTTqo13EZ8eUew32aaShWWAuBMhqg+NL6p0FxsIAZjNgBKn7C/271UfqdN9S
         8MCHP0IVxwPAwyrB0MQ/RO09H/8qnKkEjsZRUFgV+fZCRSWstq0OYaeoi1bWFevzO4Jb
         o5ZjSiXh8oP+w7nao3GMjtiCEZYDI40y/xEr98T95r8ksjK3d1IRZ5KWCnokCRR56n5U
         qBvac6p530XCEpYjYJAuTXWgTCOn76xIYQ6XooTUIvdZVzwB0ZBsaBXxrsICfDUZ2gJo
         4bJYAa4vG3rgfUvuP+gglhVEXRigNX/uuwkt8KgGdS4S8KbEwaUslwPHqTyy3jk0dP2l
         o/jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1788232177; x=1788836977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vK9K2uO+ydqxGT6ll2fvxAZEy1YLj18ZKGE/a2jP08=;
        b=dNqiAuCbGbiViLAFso3rYqn6jElwqb74V70OiC16N04TBzPL9KP7kqagVH37Pn4RGS
         43UFx2aiU1XHAvzNostod7jVkO4hFEuHXChcdwU9/7P9EEBC0eKXPd7Coo2SoBG1n5tE
         PMeXC0Q1byk4dvXOuiPbetAxE6DSKVSjPlEGZZosDR0XOVp8OuyRP8ZIWqHztGxNxVM9
         0g5/ie1IpLasZKWNEEa3/m/gFsJiAGnOJrPjvo1xr/24lWIex71wdRN+uCms1swHS5xy
         4iW9ek0DZRFM9DGpnFQWTIUMEX59GarOMwJWxSFD8j7L2QxV6bLR0Zuzp4UcTzdTzX7T
         KxzA==
X-Forwarded-Encrypted: i=1; AHgh+RqPlNkq3Z7MNlik4NBZR/oA4kolzJMKdenVFlqeZHDWft4SuGoUNUWH1KS0M6VMkFIx8Ax3@lists.linux.dev
X-Gm-Message-State: AFuF++mnLSIcNSyXqMt9nf+7dc+YuZwZFhcmold388A6vQnB26dORiUz
	ZJeoahifSfHkLrpgBNZ20mOHGMc/HYixfF3qgUK4Z9znWUki8gzMENYI6iPHS0IvTQ4atENbfXG
	wJ+PuorzmTnhAtJUm8jrIjDr/3YjJo4gWpK2DtYnu
X-Gm-Gg: AR+sD10NAPpQl2t9vKjkMAM+ytwJPwnEiilbOTEji5aDvrBlvo9qH1QJwMYkX3xm8Mn
	2iehx2cmvlVVGGI/coB+iOE/Xe+beZuPZ3hA97QItxHGRFN4l83S1NUNSVw//Hd4YKsxvS1I8c4
	Uu57UtHHMB4PfKlGVzI0A+pCJftD0JDJ0U2b1dstt3NAKOU3sL2bKapr3XNtxgsEKwTrnkKXjtN
	DIAds4g58dGWqOb+x5j2Qj2UnjMu526neCaeRurXMmLEWjx7q/xtDXkC0pxV4ux00IRuVnIo+D1
	2RtXaM0r0Mjnx/G3JDcZg0OR3yYBgOl6rX1FTXKaf1g=
X-Received: by 2002:a05:622a:11c6:b0:519:b655:235 with SMTP id
 d75a77b69052e-530274757acmr5868131cf.3.1788232176425; Mon, 31 Aug 2026
 20:09:36 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260816161216.984580-1-avagin@google.com> <20260829180205.16dc4d5ed20150b79533f3c2@linux-foundation.org>
In-Reply-To: <20260829180205.16dc4d5ed20150b79533f3c2@linux-foundation.org>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 31 Aug 2026 20:09:25 -0700
X-Gm-Features: AcwNN1Wh2sszCICdjIl_gd4o3uM6FwIu7k2r-iSFzyxyJ-uR0ZAHOEk8WlZuwtw
Message-ID: <CAEWA0a5ysb2LVovme7BSdoZQq8ZMZaSsXJALc8bZyD1Rgzuc3A@mail.gmail.com>
Subject: Re: [PATCH] proc: Report SIGEV_NONE in /proc/pid/timers if target
 task has died
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Aug 29, 2026 at 6:02=E2=80=AFPM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
>
> On Sun, 16 Aug 2026 16:12:15 +0000 Andrei Vagin <avagin@google.com> wrote=
:
>
> > When a posix timer is created targeting a specific thread (using
> > SIGEV_SIGNAL | SIGEV_THREAD_ID), it takes a reference to the target
> > struct pid in timer->it_pid. If the target thread subsequently
> > terminates, its numeric tid is freed and can be recycled for an
> > unrelated task. However, the timer holds its reference to the original
> > struct pid.
> >
> > show_timer() in /proc/[pid]/timers previously called pid_nr_ns()
> > directly on timer->it_pid without checking whether any task remained
> > attached to that struct pid. As a result:
> > 1. It reported the stale tid, which could mistakenly refer to a recycle=
d
> >    pid.
> > 2. In the kernel, expired signals for dead target threads are dropped b=
y
> >    posixtimer_send_sigqueue() because posixtimer_get_target() returns
> >    NULL, so the timer functionally acts as SIGEV_NONE.
> > 3. Checkpoint/restore tools (CRIU) parsing /proc/[pid]/timers would try
> >    to restore a timer with SIGEV_SIGNAL | SIGEV_THREAD_ID targeting a
> >    non-existent or unrelated thread.
>
> This sounds like a somewhat significant issue for CRIU but that's just
> me wildly guessing.
>
> > Check pid_has_task(timer->it_pid, timer->it_pid_type) in show_timer().
> > If the target task has died, override notify to SIGEV_NONE and report
> > PID 0 (e.g., 'notify: none/pid.0').
>
> No Fixes: and no cc:stable?  Maybe my guess was wrong?

I was not sure this "qualifies" as a regression, as this behavior has
existed since /proc/[pid]/timers was introduced more than 10 years ago.

In CRIU, we already have a workaround checking whether the process has a
thread with the specified TID. The only edge case this workaround cannot
handle is if the original thread dies and a new thread is later created
reusing that same recycled TID. This is a reason why this kernel change
is required.

The proper "fixes" tag is:
Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")

Thanks,
Andrei
