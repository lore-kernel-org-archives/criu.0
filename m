Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC677083C
	for <criu@lists.linux.dev>; Mon,  7 Jul 2025 14:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.54
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1751896820; cv=none; b=iO7TKmcTlACq7/j2UAvH23E56T+i1PDcJbKw8/nUDaSVWGgtIYdW5LBwWvufgb3QM3A5x/p4KbHcbmohoI1PIDHJHbVYPMkgtAN1vUzh9yQ1laQNsKzAufyAi/D9bx7dWciN/66UAhTAQ+OchLaB2Z/60wlmnM7PMWKEcpOco4g=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1751896820; c=relaxed/simple;
	bh=VgCLolMMDPIVCP60zVcTNhuFuF11MdLHQh0c9c2rmak=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Content-Type; b=J3ZQYjbKEjKWw4zrHr3nO7NQF3vlHuBM59t1fayIF2DS7mwxaq6HNukbLD+oK2Te14cUUgaRjBCAg+HF33VpMWhCGPVZ9qJEavY700jk5s95VvNaFu/9yL0PVCI37lU/28MEE+2SI+YRmUVHzdR5p7emdWgmvISEdyNiO0fGDGc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seqera.io; spf=pass smtp.mailfrom=seqera.io; dkim=pass (2048-bit key) header.d=seqera.io header.i=@seqera.io header.b=o5HUcejw; arc=none smtp.client-ip=209.85.167.54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seqera.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seqera.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seqera.io header.i=@seqera.io header.b="o5HUcejw"
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-553b9d85706so106283e87.3
        for <criu@lists.linux.dev>; Mon, 07 Jul 2025 07:00:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=seqera.io; s=google; t=1751896814; x=1752501614; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=VgCLolMMDPIVCP60zVcTNhuFuF11MdLHQh0c9c2rmak=;
        b=o5HUcejwdwlvpW84P2Qugf76w/xVQyJQD6pXkGBoy9NiESH189QlW+MhH4m9Q1lDe4
         JTAezV2qI9MeU9dsh2PxxmRho0Xpry3gkdrOD4yatSyT5SNZrln9D1SFiVJmTrbwxvOj
         FV/vnXuA18yb8AsnbfcZ5yxL1Id3kqArPbkUJpXZM6ifmyWeZ1q+5nE6zC+hNNkmV/tA
         r5Okg/ldd7yrTMsL/G/UgiD1R67pmcZtZqlaykHL5wKkasV3OM+SbFdTfmYU8PtKRrBb
         myqqGQ2IK+0wGeuPgPKwfTx0YLAAXSwv/GDt7GdHU3pmo5AIgln4+r7GXQm0uoW0c0JE
         wydQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1751896814; x=1752501614;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=VgCLolMMDPIVCP60zVcTNhuFuF11MdLHQh0c9c2rmak=;
        b=EfvBnHPzcbiyNdrH3AOpQaYC4oRSM/IPxMC5BmQAOWqNdRm/rQGlGoN/hxobf6xoEG
         YzXyu5l/ZKLhqFyZe0vuBB8BSMbCeexY7MNt6o0zpPj1q5S2jzDC+S9cxfzn+DHm4iCg
         KrphVauwBE4DSEAs9BwhJyPeOlzoKW0Y+U+TZTpb4pFjYu1zikBFIHHkGbCVkUtyub6t
         H/PJlxUDjIUijZSFL00DpnBGNs7sg85ga7Ps2zMMnCxQn7IfeWWpDjg1gOp0Tdgq93Ot
         3IID9mayXjd9bqCJkCksCxJiCYAqRGfc344j5pnZ7R5CWXfD7wNCIsiHBboZ5kwNZGM9
         df/A==
X-Gm-Message-State: AOJu0YxJ3e/Cn5lK4FvxWEeoaOqBJxI8pzIm4+3G5HVSwemKJGKBAm6o
	3M3vxDYy6HijSCiCM0tfzZWQf7LYIIigY+8V7MFBMiv4EOViuUvTrByd8ZlqVo0qcPx+y1W5CKy
	Q85pOAnf6kZR8+L8DnWBzp+xUXDQNFa/tmqakbPmLtq5i3TE3dHgDe7+zXg==
X-Gm-Gg: ASbGncvLgMStO5w4Txa1wPYCjNGxOieUwjRndT2q12znq+Af3daygocZZ6RZPeuRSzM
	ErfjaSyqUeCsC8MNZyKFQgz6Un5aloxPaXKcOW+eiQmNEFL7yAAvoJ3672HZ6zsHh2dPRj8T9tT
	aK5QicObp91Uo45fQH9EuvUrVlzi5XzLp7XunRtJLad3mU8Mfk0nRM3NvXn/Ebww==
X-Google-Smtp-Source: AGHT+IHDRBcfzQHKylQOMfsNp5WUr3AKY0KRzBn9dYJys1cWhu0zJ7M3q9952PqVRD2iVqYxigQ9Xv+JtqmYoHWBQDY=
X-Received: by 2002:a05:6512:3d0a:b0:54f:c1ab:2cc8 with SMTP id
 2adb3069b0e04-556e71185fcmr1115252e87.10.1751896813474; Mon, 07 Jul 2025
 07:00:13 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANsVd3aWn_h2+RndRoWvyNTEMww6FtCdjj+n_FdYbZKJNkvY8Q@mail.gmail.com>
In-Reply-To: <CANsVd3aWn_h2+RndRoWvyNTEMww6FtCdjj+n_FdYbZKJNkvY8Q@mail.gmail.com>
From: Lorenzo Fontana <lorenzo.fontana@seqera.io>
Date: Mon, 7 Jul 2025 16:00:01 +0200
X-Gm-Features: Ac12FXxMQFNTPW6vJQ3FL4AO5yTmAyaON9TUAQrol-4T7xf9WsyyZdIESsJk1_k
Message-ID: <CANsVd3byXsSSZdw29=r3NAK0nJeeF5jGzVJW64oTZgfd0S-4rw@mail.gmail.com>
Subject: Re: Static criu builds
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Jul 7, 2025 at 3:53=E2=80=AFPM Lorenzo Fontana
<lorenzo.fontana@seqera.io> wrote:
>
> G'day.
> Over the past few weeks we have been working on building and packaging a
> static distribution of criu (and libcriu) using musl and with all the
> dependencies
> statically compiled as well.
>
> I don't expect so many people here to have the same need, however I wante=
d
> to signal here that the repository containing the build and packaging scr=
ipts is
> open source.
>
> The idea is to mirror the criu releases providing the static artifacts fo=
r them
> as soon as they come out.
>
> The final tarball also includes source code and third party license notic=
es.
>
> If y'all have any feedback or ideas it will be appreciated and thanks
> for the work
> you put in criu!
>
> Ciao!
> Lore


Apologies, forgot to add the link to the repository, here is it:
https://github.com/seqeralabs/criu-static

Lore
