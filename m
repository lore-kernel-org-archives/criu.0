Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0236F38E8A8
	for <criu@lists.linux.dev>; Thu, 20 Aug 2026 18:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.167.178
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1787249438; cv=pass; b=iw9VXkS5XlBlnyIEIgC9HW/VlSnriH0CBgYrF12VQn/3rkVxsdjrzkrMjJL+CQpaeM7d5isddheIagzGq/beLM6pW+YrbbOOj+nQGvdRPF39sJCxawGNTxGpcLAEuffucXT/+IBGISFgkr/DUij81GAXrBoSNdjlIBuGL/v/6k0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1787249438; c=relaxed/simple;
	bh=GPKNsQVRKteygiUUQFo3CD5m6cbEPryBhZ4CWgEtGiA=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=nZa5Y4QHTdwPXeEM8bJKqkxJNR7O+EXOzGZnkC2L/nVQ+DlTx33lXv1fyh66R2UyJmpqpqrIeliOA/sDmeS5DBqoUnNCHbrMgds2e5lFex0mIEueJO/W0MARoHh0p8oEy8ttLkcFGUuzkq6HRFzsqaX+St934eKDj4xZqnOgI/M=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=QpAhutQP; arc=pass smtp.client-ip=209.85.167.178
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="QpAhutQP"
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so158396b6e.0
        for <criu@lists.linux.dev>; Thu, 20 Aug 2026 11:10:36 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1787249436; cv=none;
        d=google.com; s=arc-20260327;
        b=Q2Dx6sE/BFb/Deo/jilR14UspBUEuDzzFdqO21OOKODnFnVlEYe1LiQCIjG2SVFlCh
         QCOmYdFs8hMJfGEP8WkSCoG+ommGRp9AZeTGGlSO4+QCK3H00yPS7/KBXsEmKroSNkaI
         H295IezerDCXkrQIoIZrksFK9r3qhYNEdWXXlJ5q1FDvYKIy4tTwADlkElVGMc47iNue
         VJoKgO1ngcjfgXYVoYsE9uq0onPdfVRN9pRQbY9DJD+P8GeFYcPB8DkKsYu8txfWQ6D4
         uLR2vdwnMliKV3lyQC8ihJ4kEqF5cpXA/jpdsJbSMFWv1anDbe9MH0s0GMkwbZL9AsFu
         hFVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g2vjpIYpYIzeEJBLIUdkrMnIVhOmaLurKflgudSs2lo=;
        fh=XJ01Rqo3LlBipstIrg7Dj8jNY8pzgFG2uH+sNK+d6Vg=;
        b=NGy/Z/cFefVvZkU6OfTxrAfCZ5D4tOzzPrzpfAhKOTUSyQIC6Sl0l5xOp0pRvRlE9z
         v3e6tRlcX+9ZfT/1C2M9cxeKIcyNZO70A8GFQxdFXUhFyNGlp3fwT6fWpkOOXZM6Ma2m
         Tg/BYepZ6v73X7IceJx60S1vppzRMCDgZaQeZVTS3TrUkzuakQiyznqHiFpvwxGYtnAI
         ikYYaWm95JD+wujRHy6fK9iaihyoZvM7O7eN/ZoVLPRm0naQmPPeacHoE/uv0WJGvZGW
         kMGQKfRAwEEkRi0wpsm/txvn14WHaT/p5LBB4rmdaSlhmUcqI1PFQiB+E94C1jVUXeqP
         tcRg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1787249436; x=1787854236; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g2vjpIYpYIzeEJBLIUdkrMnIVhOmaLurKflgudSs2lo=;
        b=QpAhutQPsp51yKTMrryqxbf52mgW8Vn4CFrCDF1tIuXWan6xHeSb77OQ/wrvX52CHy
         nrx+KS6ksqQ1Rxn6rSYLwQ1dHsL7xmDZiQVkmkBPSu7AU0WX5LUTQSxDt4KjRwTK7Y7V
         EVxbMh1YrDDnxDJ6wgaqSVWKcecjYWzhcHjC7rQ5oHZ0LedBpVq31Q3Cek4YQIzzTydK
         gAPGY0J2V+O52ALNsnLmwDiULeKb1okReCyy420v1S1r5qY3dvsbl9cwwlvUvOXn1dvr
         5XOIKGuHpRY2yOrmxyr4NNl4x0yUcwKxrTuKGvbFcs8eBAikNOYhhMwOhgs28fAQ9x8l
         OCfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1787249436; x=1787854236;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g2vjpIYpYIzeEJBLIUdkrMnIVhOmaLurKflgudSs2lo=;
        b=pOqXe6Yj5cmFyjA2h6oZm67YkEGhTdpSQFFpkO6GzU01GPvFdNrLOv94dBjIhkdc0Q
         k3y7Es+7bXDsgsFget1idC299Tj8OBvV8Ltc3TcUoK3lm2rkCX9KZ15OW2DK9dEU+1P3
         CjfCvN5FyZPjAOrOZiRM8cdYKSYinf+Te99MVGSn7pqTyjZzAh1UEnGFT9aWYfFk+f2P
         yPk9taj6gJ5rbJpMYNH/d1VrQo6oj60ZcXInNIUNIS3J3BahxJEuZpbBVrzUsUSHdY5a
         lt1o7e3OOAG3YUmu39Ua5EddjfL4C3ISeIdFuOSsOypKZ2SidZilpPVtFaM9PwgKsIJr
         eEGw==
X-Forwarded-Encrypted: i=1; AHgh+Rr3b3QQ+0pPBPK1gwx3mEGfWZNRqYP1n3/QCyr+NMnjOhL9zcXQizUA+Zy49vYz4zcnvQFd@lists.linux.dev
X-Gm-Message-State: AOJu0YyMcFVi1pbMh1vSH5mJhXEI9Xv14/LPNhc5i3VyIpUAAMuvOxHN
	GgloD7jp/fvMLQylPoOG3fXEIqI9L/JWoUAkOI7rdbA/k3InCCRcbXYoS0x8K7YwfoMq0kw30MR
	BcDXeipvp5RilflBzqtfFwgoHsjY0rqg=
X-Gm-Gg: AR+sD11bGWF4g85QP00pKXraQSRj+oz+HcFBFGpHUdEAMgAjeNQEGV42yIDAKImEGRm
	G6409wUBcdokGdOuYhEBq7MweUqK2CA3G8ouPlT2dBckywT2Djm7naz0qDvEK/pgXq2xRBCDjBa
	hy/pcY1ggumGHUk7gITdIHA48O03dZ15KxU19a3UFfGHEviyVjqSQSbltaiiu2hHWNc9mi8dPue
	IzinzHitvyL+em/5I3yXpHHzv9HtpJRd9LOjdg188o5deLLrFboQh5Ys+mBrQxddbRMXUSJaYcq
	OmGE62Y0RHcb8IWfo9jZnFO3F80iXzR4RCtScpzYsBc=
X-Received: by 2002:a05:6808:5292:b0:4b2:98a3:a567 with SMTP id
 5614622812f47-4b2bc8b825cmr14773867b6e.4.1787249434828; Thu, 20 Aug 2026
 11:10:34 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260816161216.984580-1-avagin@google.com> <bfd5e627-6ba7-403b-8e42-e3e09f9eb106@virtuozzo.com>
In-Reply-To: <bfd5e627-6ba7-403b-8e42-e3e09f9eb106@virtuozzo.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 20 Aug 2026 11:10:23 -0700
X-Gm-Features: AcwNN1U8d-3U6Pi2Hgerwu98O5b9Ca0JWnfk2XPAz-Z472gQzBn6o09FoXEbs3k
Message-ID: <CANaxB-xQN=WWCvd9eGaTbZqwFvnOZb1pAb0ab-ErR6b3hJ5BCA@mail.gmail.com>
Subject: Re: [PATCH] proc: Report SIGEV_NONE in /proc/pid/timers if target
 task has died
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 19, 2026 at 2:30=E2=80=AFAM Pavel Tikhomirov
<ptikhomirov@virtuozzo.com> wrote:
>
>
>
> On 8/16/26 18:12, Andrei Vagin wrote:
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
> >
> > Check pid_has_task(timer->it_pid, timer->it_pid_type) in show_timer().
> > If the target task has died, override notify to SIGEV_NONE and report
> > PID 0 (e.g., 'notify: none/pid.0').
> >
> > Cc: Thomas Gleixner <tglx@linutronix.de>
> > Signed-off-by: Andrei Vagin <avagin@google.com>
>
> Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
>
> Hopefully a useful note:
>
> Though the fixed interface is not full-proof by itself, e.g. there is
> still window that task alive at the time of check can be already dead at
> the time when userspace uses the reported pid.

Pavel, this isn't a unique problem. We can say that about any pid reported
in /proc.

>
> That gap probably can be closed easily from userspace, e.g. with taking p=
idfd
> on this reported pid and re reading the info (to make sure it's still the=
 same
> task), or in CRIU we just have container processes frozen/ptrace-stopped =
so the
> reported pid task should not go away under us.

I think you answered your question:)

Thanks,
Andrei
