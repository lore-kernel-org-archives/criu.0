Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A6119ABC6
	for <criu@lists.linux.dev>; Tue, 14 Apr 2026 00:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.128.182
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776127234; cv=pass; b=KCwPoCLoNNQaLmgvPC/3C3T7KL8SwG9anQhb7U1uoZTbwv3VXlYgCKN7wWylWqXqbGI7M1IC3XAe+i2I1+grN0K34R/zH2rsyLsTgMR99K4WHCd9MKTCtiyBgqYsjKpTuiCBF1fZekb1WKQsAeEjW7EI50LGtrGKpYhJ3+tkhKc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776127234; c=relaxed/simple;
	bh=02FMn6Xz3BIoGcxutZ1aF5wuHrJtdHPe6S11oh08WMI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LnJonxAazerKSSpsEdw6mfzye+aknQzQIq16i3U+EJbhN3/5t0+JQIyZBMjXQgHUhWWSx5TOT9E93036STeoi8Tdid1b7DTRf0fQvabydsHoLHztSXfQewxoyI/+w7JyA5mqx8S/UeRqVRN/7bWzuNJ56Fa7JQKcStz+RNBrzcs=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=dvZfeHN5; arc=pass smtp.client-ip=209.85.128.182
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="dvZfeHN5"
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-79be0de8610so49627227b3.2
        for <criu@lists.linux.dev>; Mon, 13 Apr 2026 17:40:32 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776127232; cv=none;
        d=google.com; s=arc-20240605;
        b=NM9p3/dAqUBcCU2WNS7kWQZFoKdkct5XQ5sL9JVnTN/P8ZDmyTXnIWR2Muwq28hL/S
         DlU+6ztJpYbe0zVE8c5T+yV4JbLVg8cEOcp9PsKM+HyYIbszvD6ANe6T4PcoXOLSGVDM
         eI7VaWdqLp0+1vLjQxxU6558LTNy1ws/So8LSAvP1uSiM0Zq6RtGbh4wpWDhMJB9Yi3M
         tDpz/zjy7O2ZljpA5NVjxy1iDPinnH1nwqOBTUuO0bJRLXe/HQGcR6RqKB3ETGmt270v
         DNOxKM+sT2GZlZp+Xf2yrSDYih6BLv9h50NVDz/NZk922tqm8xC5GhVHC/3cWBR2Mvth
         fakw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uSq7YpQiD8ku6jPLnqDivtb6OllU6iQFCfQCvfNoqyk=;
        fh=whDERZDHAzXMTXEtE6cvtJ4VHVW0C57SCsKkRuOUqqE=;
        b=SoEvGvJf8Syhx4WbLFZCcoMfsdc0uK1GVKu8RdjHe1B09TEJ9A6Wk01fWWE0wuFwIc
         9UlWdFZh3x+CJns5p7FYdRSi035VsHANT6inO1T4EMBqi0uX7n3Wj477IkKIL4N22WuH
         XaNj+iTX32pLX38UCUWsc3CG/9Twxtu3LMgbPU7XQYKxvc512OmUgpcn0mFWpYSraltA
         h6Ia081YHJi0fFOwMBa4lHCRi5uCyRFeNE+nsEdNKlvCrDZZ7V96WR8yE1yhUW+cljR1
         GH5WGMxPrj6ofq2gGHNXcY99rHgoIb1sPlVpdQJCkWbtIABzgl3Ce8Ju41u3YICl7Rjb
         j1lw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1776127232; x=1776732032; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=uSq7YpQiD8ku6jPLnqDivtb6OllU6iQFCfQCvfNoqyk=;
        b=dvZfeHN5+AAfNqRsZcHzsDAJfB7QWAnFuwvjq0Lnmr66uf6/5yVLZlJ+e/S+EQK3E+
         8vR2im5DlyAOIsOUs/Ge+/GCDGoVNrYoV3TNu9V7J8tV0wPN8UZ1nL8Ujid9A/zvc2YF
         TsY0CtLnVqkhSUj+Lat9gwwXxKfgB1/X+/JCCQGEHNR2VPKRtuyiXjM4liriSB3MD4y/
         Qe1YtEkv7/LGzvRbQuPEp7lZQDOPydeiUWmjxh3GJFvvDGRgt5l69o2tbTwVxnh7dcke
         kip863HP1mX55jZwAKjivAPfy2ueWh2z/2zOaqAgEQs6Yn6O64lA76vmwlr9SmZShOoP
         DTSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776127232; x=1776732032;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=uSq7YpQiD8ku6jPLnqDivtb6OllU6iQFCfQCvfNoqyk=;
        b=Ubjw7hdV5Htkq1yrTQKeLaQObal7uSmLUFvgazoVIwPK3Y04U3QWK4WQ9+y7Oo3+6b
         rMb40NB5DHrCyBSMqdm2VT7A7ulN9/V/y7taB972juZGPLQoUZ82ln4vq326qc+2PPiR
         RM52nz8vNac7lqMLpRSachw2/O59O0e8z0vrPagg42JU9InrUqJBudDL6/a1trqzX7Ae
         kPOwL0GlQtt/K5NYLSHtsxwlMzoGB5A3+iYvrEwTkzqB7072YucurwgEKMN1rb+UMxfv
         VvXdqiS3IZH4CNtMfj8yVKgDp9RI+B1M6kuxZMUNF50kjxPaJRo2wTu669Hkbiar/qJC
         Fleg==
X-Gm-Message-State: AOJu0YxfaXdIzvHPnbueLb57xObjFS2gHx+0KUirl1G2ZOW94I1lJTj1
	RKxCY2bNPZYWlWkoHxH0a+YoqChGUO4qwVlPaEMHwi0LyjI5VJ/Wu49NuGEI26iOkNo/Bhd/czt
	F3EJQ4X6n2I/jZcgj2tantiEMD90Vsio=
X-Gm-Gg: AeBDietlP6NdktKUs0mllUiyEUBngCSe+8fXVeT86j2CmZKapx0NgREktndncJaarzZ
	pR63FYIMq2SQrzttf2epEdhnRqrnENACkI4gJTXo0ZzQZVVQCdXcCHGzFQCQEiPXXaMZvG8dlsj
	CswslRzWYDTgBlXptvOwSa2Hz4nTHxqkLp2m6pi4yFBUmhR7QG5jnGJAJGNb63+33v74RL+1Ykw
	UI5G31XDzCjDyC041sWjGVyxMTVWM5wtIVnyepHC61rESh89h5D9KsMpDA3ICqvNE2DP7YmDgOP
	WGnbWJSLulyYgd1qXDgrg6U9
X-Received: by 2002:a05:690c:e3ca:b0:7b3:6ff8:fdb4 with SMTP id
 00721157ae682-7b370085591mr56719997b3.34.1776127232169; Mon, 13 Apr 2026
 17:40:32 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260408095219.26350-1-academic1mathura@gmail.com>
 <CANaxB-yLxYS43+uJ8Ag7+O9mieqoq6UHd+sXaSOTSDbJ3efCTA@mail.gmail.com>
 <CA+QNo220nhDmyazh=JQi0OEfhsGAc7az+GRkM=G5KdZj4+SyNg@mail.gmail.com>
 <CA+QNo21xqr2+8uHe6FXPgo0213unvDEDFS3Yp5kZw0uU-ZLObQ@mail.gmail.com> <CANaxB-wMBRb9-kJ7kpUiONQuOo+T-pgLCub1m_N_mcqGR_o0Ng@mail.gmail.com>
In-Reply-To: <CANaxB-wMBRb9-kJ7kpUiONQuOo+T-pgLCub1m_N_mcqGR_o0Ng@mail.gmail.com>
From: Mathura <academic1mathura@gmail.com>
Date: Tue, 14 Apr 2026 06:10:20 +0530
X-Gm-Features: AQROBzBHQ2Kzo-FeztKh-XXzXux8C7iwexAgHA9E9AJXXb5xDJIqcPycyCW4tps
Message-ID: <CA+QNo21u-tbb30fOUROspvHpykTvsdRhSpcLfCnD9e+9+do7yg@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Add new system call for non-destructive peek and
 inspection to posix ipc mqueue
To: Andrei Vagin <avagin@gmail.com>
Cc: criu@lists.linux.dev, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	rstoyanov@fedoraproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Well, I will see that for reference
Before that here is quick question from my side-
Which better and clean approach

1) Current implementation follows one system call to one msg copy to
user space as per priority and FIFO with a given index value from
posix IPC RB Tree, this allows us  to go beyond Just from peek to
early inspection in some other use case by passing valid index.

2) Just dump everything  and all data in one call to user space.


Thanks,
Mathura


On Tue, 14 Apr 2026 at 05:41, Andrei Vagin <avagin@gmail.com> wrote:
>
> On Mon, Apr 13, 2026 at 4:30=E2=80=AFPM Mathura <academic1mathura@gmail.c=
om> wrote:
> >
> > Hi, Andrei
> >
> > Thanks for reviewing and time,
> > I saw the code what you pointing to, here is current constraint what I =
see-
>
> That was my mistake. It happens when I am rushing through some
> unfamiliar code. I wasn't aware that IPC queues and POSIX mqueues
> shared some kernel logic. However, I still think it=E2=80=99s worth looki=
ng at the
> MSG_COPY implementation for IPC queues as a reference.
>
> Thanks,
> Andrei
