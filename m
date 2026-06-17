Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4393B0AF3
	for <criu@lists.linux.dev>; Wed, 17 Jun 2026 19:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.161.45
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781726254; cv=pass; b=UT/M5j9ghcAWWkCJbjH3GjgznNRABXgEYKuIBsPhughEztlknb4pk2+pBq5jaYV84wMy21hop2h529/GlGedkIwH8cfuD+m1PeEVV+eYMYNAZXgtKzImCcBTOmmUz6125Dhofj2T1d7WJBC1qJjfGE0KZP0YIejV7y7kPPdz73U=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781726254; c=relaxed/simple;
	bh=zJ0IUeGHsdJdPluNaERbeBaxMQit3LG3hz6ZGuJa0tY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=KGyAvaRLpP5bfTekMkdFJZiGEQTcTae89LINpoujAIfmB2hBxBeGblpie531YcMLz2bp6SvbLrP+Yf1cUH8iK0EdP2G2SXhYlWHutbBjqFjEPjY883v3Nd2GLO/rWiWIThVSn5UuTuJqHvmhhMC8/XWRQHJ4Srq+wZMjKBKS5p0=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=CaiTZoYL; arc=pass smtp.client-ip=209.85.161.45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="CaiTZoYL"
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6a0b1edbe32so188490eaf.1
        for <criu@lists.linux.dev>; Wed, 17 Jun 2026 12:57:26 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1781726246; cv=none;
        d=google.com; s=arc-20240605;
        b=ClGngkiy059Sh+gc40mvHeErygz/+dRSmet3x7qqADJA8NfMYWeE9yNNE5BTLwAJrM
         GT6cZGHRMg/mHQWtFLQNyVzEayuZ3qONEtpEEdb+88ZtkSg+iGC4cv0XPcsGjaWxQFUm
         fL90yWiSpr5jbwbfIzY9kaJLLd0+cNJhwITDQwFSuKSfRNbC/bIfxg3sKDufFCwfcImO
         +4LICQijOHkK97r5g756KqP+Pfk2dcjrOiTXTDm3M2kRlGJhx70Dtnzg5sP/zFSsAdJi
         RYbsajK1iTU41i7D6kLw7v0QQE+QkfbEfOw5W+YE8fZdhHjItF68wA/ybsGpFdtepux/
         QgOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i6aC/adY0+BnTZkQLrAHVNjq6XIIvBAX4bGpMQTnTwE=;
        fh=kZRGrk1S1B4NnghC/D3OJwu9RA6G2YyXcuQqkpJlrgc=;
        b=CdmLrxRVjPmO8krbOYZF5dPrxLKxh8S0NtWq6x8ywEL8LQNzWKRxBjQj1sgJOqYQFj
         HAs/37ot25+JRtjwY4kMC1XZ/0nCJz3kqTHuytfLPB/g9WG4Eh2QrCGHQmrKFcJcuYvZ
         2BjvX7T44P2yxf5aBvQdTyAwDiqYq7fK8NeaMFzr1Pjsh0SfwOJT5LLc/DmC4HcCludy
         Q1Dh2bL2YvCX54DbOEgX0eiYUu8vjfNzQw4wuXssLDb/FOf/G/TvN8yOTlGiGjI0uG/7
         fnV0xBiPVXEZUPOEe0JqfJZd4W9ewVrrS+8t92kn0tFqcHvKorWFNo9vDf1MTx9PoA7P
         kV2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781726246; x=1782331046; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=i6aC/adY0+BnTZkQLrAHVNjq6XIIvBAX4bGpMQTnTwE=;
        b=CaiTZoYLO0HoZl/P0oTtm9M5wWyU041uYxv0NCPXj0pRR25VxhCnU5NIHY8Aq1EJSo
         U3sn8Up9OBSHDscNvXbrccy/2m8+m1hJnP/SrWYzs9TW5GSCo6+E8m7detawrN3zH6It
         +3NnO9w6JK95NY3TZYUkko4QuajrOJIqBzPMgzOHqwT8ajOeiZ+QiFX1BeeZjZxtAfVK
         0jovjSvTc+v4OlAe7q2eIJxDaoSmxtIVObAB7M9h4Yaqw8TsNcVYmXhR7MHzy4mA3vJD
         WxlSTDkGazDvTTjMZX/HnATHh3WXujEMzrmC4iszFzZU72dvSjowwpDF4g++yBOrDC1I
         Mv/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781726246; x=1782331046;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=i6aC/adY0+BnTZkQLrAHVNjq6XIIvBAX4bGpMQTnTwE=;
        b=DX1pOeFK50s3MkJJ8lcs4nVDuCxSMbmUeWkWQBrPESZXNVKoT09v6+yXXPAC3Smfw9
         lgwsHvh/fG7wA6SENPDjofdMuNwy0uoenaNBVU7GeLRxcESlyRjQziAPtjbk1D1KEgQt
         3JrEi+QkpNyApBT15/gGmwWepWA//aImjovkEPHLtKYTB/NNRx1/LmNt1lJhPALfnnsA
         1cmWjWa33B989C9ypFRk2YKSCftRKtrXzVLtsny7j57vXptdWIB88VVlcFYF/j/fSpDc
         imP/RBkR99fdag/SHN6pQ2gExI1w8cPaOFgdUvJ+lKkFadir0f+6fXwN9FPh0ofbejvT
         7UjQ==
X-Forwarded-Encrypted: i=1; AFNElJ9FWYxbbieH52R3hkdivtjoPM28TFJOi2t/INVqjnOxh5llcIG8bx/2wZUBDT9wyLXPjgKm@lists.linux.dev
X-Gm-Message-State: AOJu0Yyathp5PgcbfKqCqs28aDg+HVcz06+iFRGUwLsQzM+pu0acbS92
	sqQ+v9Hyl3XTHWy+SdIx0r34hQxm+U1KRJk4tq5dJqX8bvu6xyMiSHBn9YRPIUtyU9zwQ3pgqX6
	dUk30lcHCZf/EP9BHXVIMfiffeVKSIW0=
X-Gm-Gg: Acq92OHXgLl+6lDRtKo0N8Mhc15dheyNdoOxiu8skiiMYMtqdIJLCzB01nXWWhu9Xn8
	XA7zmYqg1yQqR4Wb3/qg+cvle3+kogCgWBQMPaqDk9i6aZkNzLy7qV7NgodLXOkMkFzsilEWPQh
	7zr2bSjRtiJ9erN6me53ujjvfhMnD/qq4VDmvQA/lo6p3gy3DZ57jvPTXMYXhcSUYdpGIkSQeg2
	sP5XCCKEFORLyR9NLB5kQQ0EP5jaQnNXYTaHU6TC4G151lCw2AfbX8c6IlXhYTjQHu+2g0=
X-Received: by 2002:a05:6820:1c90:b0:68a:f494:e8fc with SMTP id
 006d021491bc7-6a0b60c0b36mr3762306eaf.33.1781726245995; Wed, 17 Jun 2026
 12:57:25 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260531010107.1953702-1-safinaskar@gmail.com>
 <20260601-enthusiasmus-canceln-anlehnen-0e62317a9784@brauner>
 <CAHk-=wifX_rrDjRGnDnOqE-usptAukuXKrmuPuVDP5bOCBWzGQ@mail.gmail.com>
 <20260601173325.GH2636677@ZenIV> <83f05c55-efba-4bf5-abfe-d2ab0819e904@packett.cool>
 <CAJnrk1Y9egYizkx1H9K0cqxSYuB+7vLvQbV7Tf4C5eHFqnnC-A@mail.gmail.com> <20260617-attest-gewechselt-tragik-7ed473860051@brauner>
In-Reply-To: <20260617-attest-gewechselt-tragik-7ed473860051@brauner>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 17 Jun 2026 12:57:14 -0700
X-Gm-Features: AVVi8CcHFrVPI3Twv4VAYTkdhufN4WGXszz_j2JUYmYPkPtYdrsmDFCM1RURvTg
Message-ID: <CANaxB-zK5q=Xw6UZTmeFtXsDZjUsPkFk=p485m-wtNTBnf4hgg@mail.gmail.com>
Subject: Re: [PATCH 0/3] vmsplice: make vmsplice a trivial wrapper for preadv2/pwritev2
To: Christian Brauner <brauner@kernel.org>
Cc: Joanne Koong <joannelkoong@gmail.com>, Val Packett <val@packett.cool>, 
	Al Viro <viro@zeniv.linux.org.uk>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Askar Safin <safinaskar@gmail.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-api@vger.kernel.org, netdev@vger.kernel.org, 
	Matthew Wilcox <willy@infradead.org>, Jens Axboe <axboe@kernel.dk>, 
	Christoph Hellwig <hch@infradead.org>, David Howells <dhowells@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Miklos Szeredi <miklos@szeredi.hu>, patches@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Steven Rostedt <rostedt@goodmis.org>, fuse-devel <fuse-devel@lists.linux.dev>, 
	Bernd Schubert <bernd@bsbernd.com>, Aleksandr Mikhalitsyn <alexander@mihalicyn.com>, 
	"criu@lists.linux.dev" <criu@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jun 17, 2026 at 4:08=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> > After this patch, step b) is a straight copy which means step d)'s
> > fixup doesn't modify what's in the pipe. This could be fixed up in
> > libfuse to not depend on modify-after-vmsplice, but I don't think this
> > helps for applications using already-released libfuse versions. I
> > think this patch needs to be reverted.
>
> Note, nothing was merged. I deliberately kept in -next though for a long
> time to see how quickly we'd see regressions.

The bait worked. CRIU wins a prize in this lottery.

The CRIU fifo test fails with this change. The problem is that vmsplice
with SPLICE_F_NONBLOCK to a fifo file descriptor fails with -EOPNOTSUPP.

It seems we need a fix like this one:

diff --git a/fs/pipe.c b/fs/pipe.c
index 429b0714ec57..6fc49e933727 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1253,6 +1253,7 @@ static int fifo_open(struct inode *inode, struct
file *filp)

        /* We can only do regular read/write on fifos */
        stream_open(inode, filp);
+       filp->f_mode |=3D FMODE_NOWAIT;

        switch (filp->f_mode & (FMODE_READ | FMODE_WRITE)) {
        case FMODE_READ:
