Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFDA259CB2
	for <criu@lists.linux.dev>; Tue, 14 Apr 2026 16:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.180
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776184813; cv=pass; b=Z/Zm+USEHwzg5FiDi2jwOj5BB65B3BsDavPAZXUhcwx4WGInnKJxvjnXtXluSQWk3VzExKDXa0LQesmTEo142LOspI8yowBxNfUOJDrVq8VGRPYGjBkjWlfjIWdBLCJuH9c7SOMTZkmGy1GXr04PyU/Xe1Cnq89pcEvKxdEymfs=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776184813; c=relaxed/simple;
	bh=NLl4eaXZd637LJFHcydRD5ilW1x8KAqg0fh9t36dzEY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Yw5ZBRSYGHVt964BQ8W2JH6mhxxktmW+uzC1vG7hspe1azu58kViWju6VxKxtgq0tJ77z74kiN+c9G0HOG4xMQiRaHJmACQF1zgBDCQ2eLg91OOY6Ju+YDH902Q63hBsyDUSNyJjZZoDjJXS3zCGn3qejqiGeX8CVbs07r1FKm0=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=Nhyx62NF; arc=pass smtp.client-ip=209.85.160.180
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="Nhyx62NF"
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-50d6b393d60so4411641cf.0
        for <criu@lists.linux.dev>; Tue, 14 Apr 2026 09:40:12 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776184811; cv=none;
        d=google.com; s=arc-20240605;
        b=fxJ7KiPiXgwKVjJ0pfZVWr28Qkrut74g3ty1RQUCJOvBnlf5p1fzGS5h63zTFn83zM
         HsuQoteGyhDY4k4Po3jxMoObv6+zGGszK/z6Z5M3le7rWHYHLhZ1UudR9fiF74DihNSm
         +eia8GQOBC7rtCu8X7FleRj3jXjND3iQuCONi5aooOldX/s3a0MyXnC6IesVYHAZ6s89
         0vHQcOSHsegQZCJRckWJiidLtrmxbn6Q2lGyLI2VHPn/WqHXFHVOW+TmjqykfJarV82S
         xbRE7pFtMiogFCPzFSe8gF4CS2VKvH4aMm0xUDVHMp6SSc7DrTmNS2ZD7qV05G/wMRmG
         S1NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fakvxY3ZK3oqsklOHMinsQpTU0ADtkPJSbO3VBF4qe8=;
        fh=AgLZ4TEU78fUfOWMKTwqZJD2/qDy5XZ9OZkCdIgYfG4=;
        b=IVVlboCAfTIs7YkPzs2SsOmuq+SDEmIZaAtN2Hco/YWXqZU2mZApksHqMszYOxix8p
         LphYkgQWA6CgVWz0PmkOkOix/ZdAKd7+z8HI3KafcaXcrtFpRtqZ58IMgUQQfdyqJUSf
         L6s3SnvUsYQaPjzMYCAUtUTBpvsqH+Mxif2TuELagNk0JFcdVE5GmL7EKaWxBVlhldq/
         wXO95hHz3aLdc0APVNVII7z2Z2Syp8sxJlQ4QYLOZGqfJxS54LDPLEFO70TUUGZTgzrs
         3S7bcVTLUX/1qhDIxnoe1q83XohPLTdfrYPMdlhcyOPDGRSI3Z1w2aV1P1R3MmBQf4RC
         Vbuw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1776184811; x=1776789611; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=fakvxY3ZK3oqsklOHMinsQpTU0ADtkPJSbO3VBF4qe8=;
        b=Nhyx62NF8CzFMySIn48VL/FTxa8Zh9HI7ZOAQjAdR+Bd3XKoPiQ3MngGjYS7puMtGH
         PvIuiIEjGf36vhgQ6sWeFErwCxNRnwotBh71Xw3mM8CRptAiIsVoklpe9h6uReSUtZE+
         yXkZmNnTiZMUnxQWvrdoI8sql67RUPxnJNYxfESIaAvOdBDPWLOFTuZxT6VsfXqZgwFy
         SH7j+KpIQ/Ca09LCFdHSgqQ4Lms/iFuI4pwpTcDP5jumoVJA+BXephxtrpb9xmIQouS+
         KQlrihxVI2J8gqQprObnOVXXS9zsfEU0uky63hDZQ/KHZf9VzAyNZDIQ+17vrhVs1Hr7
         V4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776184811; x=1776789611;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=fakvxY3ZK3oqsklOHMinsQpTU0ADtkPJSbO3VBF4qe8=;
        b=SORa6i3yP0swSm1g6qVi4AkidtkYkmnklUVhJSXGArzUDrvNokVELOQumGVQyEOA4W
         XzAYNBZE3zGGgplFjiGADxWI1J5VH6OB1L0PPNhYHgrxQRf9H4yEUziBhLJ6kZ/U3SeB
         yosOSpczk96cahjDWmqobT23ev/XupSa0kxt/Pq2Dv41P7UfoLpNBNc4/zr/vtfVFjBg
         bCNkWHtvWVKg6sqm8p8E8o+cotJi/e9IAmOjBr+XFv/pf57mIs9FsI99sru8p3mT4AKv
         wMXMXV5E1v0wRcOabB11EcLI1SA9kuQkGsuCUteJwfab81rVB46ZUU1H8koGdIK7iqi5
         KyWg==
X-Forwarded-Encrypted: i=1; AFNElJ/m7whf2+5q6rS5Vrx80g1XP3xsCPKka2OCxfd0bhCRXjafNy76lxRKpSDPYQP7aY2bm0V/@lists.linux.dev
X-Gm-Message-State: AOJu0YwRD8P9mT+3Dm+nyE5f/M8ji2heTS9BhRFKMYuZAFQPi7f13Y0a
	PrHQ7yLmZdg1bN8UQyyoleLq7gnARnXHb/8ydo5EagG649HJgNWUKhOUtDY6k41Ul4dCNXfZ2sE
	bAFuw/I0MXzIwxrP367D4UJs9aB1psSoeueGfXgRM
X-Gm-Gg: AeBDieuOPraBt8D2nGxUHcbXI/tFmDT29EQhHB7EDN/WGYTdrBRRX8+guoCU+QEaA1L
	+M7ppg6rZSJNInFpGEk6PJNkxdZdxLk5yOPDo40btaIRPVCGQXujez0xen8aJNoO8OYlWvdAxEq
	gs9K97g9F4s6lbEr5UtsL5+kPdDwk0g2x9ZXemrLj5C82V8+FhzRrtLFJWLur+puWxLu1oKewct
	e1M05aI8aPrCYYiZhbE+PDGZPpm+T93E3G2rHa8OZejCgoKy3WJVyFW3SFiV3/mK6/RbJ1t5GSe
	D7mM+e/UaT2kGTxmGyoliDZ5fFty
X-Received: by 2002:a05:622a:4d93:b0:509:15b6:f6a0 with SMTP id
 d75a77b69052e-50dc267cdf9mr91028401cf.6.1776184810825; Tue, 14 Apr 2026
 09:40:10 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260408095219.26350-1-academic1mathura@gmail.com>
 <CANaxB-yLxYS43+uJ8Ag7+O9mieqoq6UHd+sXaSOTSDbJ3efCTA@mail.gmail.com>
 <CA+QNo220nhDmyazh=JQi0OEfhsGAc7az+GRkM=G5KdZj4+SyNg@mail.gmail.com>
 <CA+QNo21xqr2+8uHe6FXPgo0213unvDEDFS3Yp5kZw0uU-ZLObQ@mail.gmail.com>
 <CANaxB-wMBRb9-kJ7kpUiONQuOo+T-pgLCub1m_N_mcqGR_o0Ng@mail.gmail.com> <CA+QNo21u-tbb30fOUROspvHpykTvsdRhSpcLfCnD9e+9+do7yg@mail.gmail.com>
In-Reply-To: <CA+QNo21u-tbb30fOUROspvHpykTvsdRhSpcLfCnD9e+9+do7yg@mail.gmail.com>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 14 Apr 2026 09:39:59 -0700
X-Gm-Features: AQROBzAz_lKpNRdt6bVxu8PvcOnZqahbCz9_6hj1uDjStbO_6NPhCrJOka1PuAw
Message-ID: <CAEWA0a6To8dmVXJduSCz8m8ip79MWv0C5-JWHjEpZVKJR9BD5w@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Add new system call for non-destructive peek and
 inspection to posix ipc mqueue
To: Mathura <academic1mathura@gmail.com>
Cc: Andrei Vagin <avagin@gmail.com>, criu@lists.linux.dev, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, rstoyanov@fedoraproject.org, 
	Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Apr 13, 2026 at 5:40=E2=80=AFPM Mathura <academic1mathura@gmail.com=
> wrote:
>
> Well, I will see that for reference
> Before that here is quick question from my side-
> Which better and clean approach
>
> 1) Current implementation follows one system call to one msg copy to
> user space as per priority and FIFO with a given index value from
> posix IPC RB Tree, this allows us  to go beyond Just from peek to
> early inspection in some other use case by passing valid index.
>
> 2) Just dump everything  and all data in one call to user space.

It probably will not work reliably. I think we can do something
inspired by recvmmsg:

mq_recvmmsg(mqdes, iovec, iovec_len, attrs, attrs_len, flags)

where attrs is an extandable structure:
struct mq_recvmmsg_attrs {
  uint64_t peek_offset; // MSG_PEEK
  /* new fields can be added in the future */
}

It is just an idea...

Thanks,
Andrei
