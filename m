Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B8E344044
	for <criu@lists.linux.dev>; Mon, 13 Apr 2026 20:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.43
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776110606; cv=pass; b=Rq19TqcuSJsx+/iZoBYs8Dw8+QrGpCdrQS/ENBb3Ez9RiZbdnYq699IJKuTU9Q71/IsVQ2r9aEIZbK1zpANwW6pHebSIWuBRT70TKubyHHWjAXZ7OYKoYUvtilfGt4kYt69Te+5EL6D60XKxeCfh/TN/AHIpWApfO9IWjKaIh3o=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776110606; c=relaxed/simple;
	bh=cjcDrycMS/YQh0ZMgKw91l3uZ/RXQZqRzWodcv8YR1k=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=nequK4VltTZukNTLW4KTdQRdRCtIK4Z+Fpr34owy71tofcy5UGfE5P8KGx0pCSBL0qMB0Yft9aTX60/b1MHS8gGUfwKm2xQ/ZEfgNcytMDD0JnHd4ZsEmWFQqSNflhpYC+gy00IT1RyTzeIO+bli4yPX0kZaiAVTiDJhTPhWUSc=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Bu0pVS+h; arc=pass smtp.client-ip=209.85.160.43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Bu0pVS+h"
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-41708f6c3feso2774270fac.3
        for <criu@lists.linux.dev>; Mon, 13 Apr 2026 13:03:24 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776110604; cv=none;
        d=google.com; s=arc-20240605;
        b=Uuo0d5Z7vxj0CgBVsXVxSYwgZ0jVFb9iu2Y+weOfgU/4XgGgf3a1skpNmhiWosMu2D
         PgszFgZT1nM/pO1jULeyH2g762SUva2HbHu5wFzpZN3te9T0OPvWKE/Uu9uM1Su+kbfa
         nHQJzzwtBaB8PiWFELoCCYh4gQhOVjEv65U/ht7pQSuaOMXDqhjFH8mGDeIvmkW592RH
         9pCo+uFaJlmXB1oTSw2YR2QISXXGYMioMAmtg0Aj/jKM9rW6M13Yi/eldw5o5WXsSkN5
         Cctm7tx15PGNTk8lCepyLauzinJ9D11Cff2F6UfeBFq73OJd4XzuBbyOcxXJUK56G+QM
         TeAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QzeLoBkYB//PObzs4rm7n+M3hlITO/gLnvxQPXY+mQM=;
        fh=xcHhsJTf7UQuxr2qJcBcOGFwgBT7FN1GALYpyaE4XAw=;
        b=VorgaCOHTz9sZzs1PnptIZ7Nx3QittTMM92F7oq9KcRYENCurKOlR36Hh7azTwAe7M
         m2skTFWcBxkz1AJQYGDXBdhBpZQMFImMErcuwYKUkg2VNUjn3OzTSxHbEKd/uRP39IrQ
         d9tc5agrMQTRlcnQddCqDM8yR9Fe5jNgZoPnxK4rm/s9hEHnd98x9jbRgqQ0jsUvQMWs
         gUIB0fl6VDHXYX4U0lAxrGd8eZmsFdgbqcvnPZf5/MqUYPnvsohMenhQbABAD/H1Ii6r
         amCqlqZ7zSWDxQyFZtTNep/PqRSdUBOm03a1h5B9LkFq4g4ohGAMN0brL6+9cmG3VZxv
         koCw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1776110603; x=1776715403; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=QzeLoBkYB//PObzs4rm7n+M3hlITO/gLnvxQPXY+mQM=;
        b=Bu0pVS+hliE1zZeY0sdNqDpH9OmnvuLLC049vAGuo7DVAtRzBcVPKaV6efTfL/GKun
         du9K3ubEW2j/QRH6XJgFK5VwcQrO2NwE9Ga2QnVIWFaa1QyoLMI8fQtPwiTepIgO+Y1d
         Ob80AZrPprk3JJBh5EXHUpFY5kHmPfXw7hFixF7kIbAdvXfsn1FRgF6HliLyr5uIZZSm
         kQRqkIyHzX56E2+vsYkroNDS80sW7VWgkt9GGEL3GO0LdcmfHVphRlIOEGDP4ZKDaRTJ
         0fPoAaNAWfTzRFHrkaNq5uEZAdlj2DVmNbZP757A7IMlyRtpeNPChzuuuGaHGk9hyu6p
         YwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776110603; x=1776715403;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=QzeLoBkYB//PObzs4rm7n+M3hlITO/gLnvxQPXY+mQM=;
        b=h3R7JcEwaf4Kk+gFWIUw6KnoBNWY/j3nym8qqN5Go3AVO7hHVxUp3fn1mVuMxTAc0C
         0RBoz3kDCYuyDbfb0MX8v8L1GmFKE6IPyfwbNUgiNwaCahSkA0ABrQ5529jCuu91PHYy
         DdAmwnJaCCQU4cC6lq6ZakpeXGxM98Kz/wCF+HhaLAIhvn1yI1xXrMmlP3QS6yZYDQDo
         hScTi3vJ5bwL7UwpJWTjmnDn6wZLoRjC/yoThhcHqWdWl1r7A7BKGe8NYVZy5r8sFKEH
         qqJ5/3FnAVZ3pE9IejNZwZ9Z1ylh0pecG3smCxbmMhy+DGUzFa9n2/vZNke61U4m7j6l
         3KUw==
X-Forwarded-Encrypted: i=1; AFNElJ9MfW7PyIMcQnexAtg5IFE2gSexGTzcGQKUJslu4jY3LX3n/a1Lr2KtixdXRQTnEDrC4c9W@lists.linux.dev
X-Gm-Message-State: AOJu0YxzKLGd3Ykkz7seLKuGhJakbllvhCp/SNKJ9ZCMgKlP/5rf+4iO
	iqH3Vrw/3D/mua3oifyyyHs2sG9TRgyrKpyuaXYOp0CIwixUxKjSY7L/2iYzAtvjaFw3PngXbt7
	bDIqLo2g9GbbFxdrZhJBN3+RHyOVSq9A=
X-Gm-Gg: AeBDieu5LGs2O8NMFNnWeq3zI9IQSmW0Zsa0NxqSxGhMIDaN32e5hbvsewfc4OUeE/D
	s75Kvnxh2UBT8Y1hhSmiNR+WKfoDw9EfCbwtd6wbrLLa0wshlQEbJpldKVX6gh4hlgHokd0qoWz
	29+GLgMLPbqfqFlPHaJJFSlNjdEztOD+Bti8v8gu6pF28PdG8+m6Tu7PN7K/3h1OeCG0T94AICG
	gpooXcqUskyDH0XVBcLjvABuoOaSIXp/WWeh0oX6i0nPNS/z8Ij7fKLqesNMP+BjKfZfQUNcn8w
	l9xRA8M=
X-Received: by 2002:a05:6870:d289:b0:417:5eb:3478 with SMTP id
 586e51a60fabf-423e12046femr8226049fac.40.1776110603355; Mon, 13 Apr 2026
 13:03:23 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
 <CAEWA0a609NGMDjDXEfPvJABh5E-88VPA8oXrEtok=1kcpZvUpA@mail.gmail.com> <85ea39dc-48e2-41cc-8d0c-b96e76ec9f46@igalia.com>
In-Reply-To: <85ea39dc-48e2-41cc-8d0c-b96e76ec9f46@igalia.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 13 Apr 2026 13:03:11 -0700
X-Gm-Features: AQROBzBze3_N3BCAQ73T6tQca2eBqKVHRPag8XmPexqfxP7jLj1zwtTxfUhrmeY
Message-ID: <CANaxB-ybBhOAZKRUGFN4hbzhkJZmH9kkHeprfihT6LG=UThYrg@mail.gmail.com>
Subject: Re: [PATCH v2 00/23] Amdgpu plugin cleanups and fixes
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Andrei Vagin <avagin@google.com>, criu@lists.linux.dev, 
	Radostin Stoyanov <rstoyanov@fedoraproject.org>, David Francis <David.Francis@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Apr 13, 2026 at 12:48=E2=80=AFPM Tvrtko Ursulin
<tvrtko.ursulin@igalia.com> wrote:
>
>
> Hi Andrei,
>
> On 13/04/2026 19:23, Andrei Vagin wrote:
> > On Fri, Apr 10, 2026 at 11:55=E2=80=AFAM Tvrtko Ursulin
> > <tvrtko.ursulin@igalia.com> wrote:
> >>
> >> This series is a subset of previously posted as RFC:
> >> https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrY=
L5r8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2
> >>
> >> And as v1 cleanups only:
> >> https://lore.kernel.org/criu/5e99e181-6e19-4b7d-8c10-a846ed4e74a3@igal=
ia.com/T/#md4284ded141876b7d7b942d2d449d6100bd20a2e
> >>
> >> It still only contains the fixes and cleanups with the render node hac=
ks
> >> removed.
> >>
> >> All patches have now been reviewed, although from v1 to v2 it was a di=
fficult
> >> rebase do upstream movement that happened in the meantime. So I think =
it would
> >> be good to smoke test it in an environemnt other than where I tested u=
sing my
> >> amd_criu IGT.
> >>
> >> Two patches have been dropped from the series:
> >>
> >>    plugins/amdgpu: Check images were opened successfully
> >>    plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_fil=
e()
> >>
> >> The same fixes have since been implemented in upstream at least in:
> >>
> >>    611af0188dfe ("plugin/amdgpu: add open_img_file error handling")
> >>    16b252ee21a8 ("plugin/amdgpu: add missing xzalloc() NULL checks in =
drm")
> >>
> >> Fingers crossed I have not messed up anything in this relatively exten=
sive
> >> rebase and ideally we can merge this sooner rather than later and carr=
y on
> >> working on top.
> >
> > Tvrtko,
> >
> > could you please review comments and ci failures:
> > https://github.com/checkpoint-restore/criu/pull/2999
>
> Sure thing, I was not aware there is all that infra. Also, if I switch
> away from the mailing list workflow, presumably I can get these reports
> for pull requests I make?

Yes, you=E2=80=99ll receive these reports for pull requests. We previously =
used
a mailing list review process, but we switched to GitHub pull requests
to simplify our CI infrastructure.

Thanks,
Andrei
