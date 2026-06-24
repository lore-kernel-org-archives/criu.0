Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02ABC3DD866
	for <criu@lists.linux.dev>; Wed, 24 Jun 2026 17:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.161.52
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782323545; cv=pass; b=rJzMb/BizbzPkh9ENYaLJfnRI81HAuzm/mCpbfds1LSw2YMQmP1vAcU00zxQXubE3Yh3cW9ZcQCik/h5TG60Y0f05kMCvtIyiDVaH9spcVZfi3dvJa4PbFF4L7IIIfFbeRciyT7CxowRRiOId5qp6ZOMAlD+g5SMZFanlzoto5k=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782323545; c=relaxed/simple;
	bh=BUqTLbaqUYoKdg3iiW+mLowzEHeWjN5LiDlT2QPIVfI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=l2K18MdEOYg2/mjMQiXEr0WlLEPX83UYr25K/hrozq6hbYro73+QC+Xk10tRQdDwChKE18umdaT1rgiQnOyXxEDDapcK5IbI3zmC//qa0e9ROzIppr4BugFVI8zxGyUGAx9JqZTVG+3H7yADw2XgN0Y+/zVk+Q4lHW2acmu/ILo=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=IEQtORcu; arc=pass smtp.client-ip=209.85.161.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="IEQtORcu"
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6a1009f6adeso995534eaf.3
        for <criu@lists.linux.dev>; Wed, 24 Jun 2026 10:52:23 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782323543; cv=none;
        d=google.com; s=arc-20240605;
        b=E1vWlpWkoHxsivILTbrraFvKDa3TvxvEkoQDAcJlAeNEkXwJQFpdk2NUfOYj1fK4iz
         bbFaUHEqtnLFDQYIX6h8ge98w//VnvcoOl+RohWUWgOuQPU2joO+jT8WmjZTYBdO/pOJ
         RoNz3RH88bYHFeUrR2eLX+xzxMrt8EpnXBPGYschtppirsTvHCpbK+BErr10n4Oldev+
         dL89DZx4+oYC6YUtu/xZhIfgsj8nqOu2WPBpqbPnpncCwZ3YC9zFL/hJhpUG8zEgvcxC
         gXLIcqQR15IOIyVg2Rt75CiSPW42zTTRBZxWpRblAl4dUjjTg1Ii0IgJp3mywNX204BS
         mvqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3yIQCK+bzs9AyvsQ75CttiaMe1DqI5YJnh3974Pl4HA=;
        fh=l6VFzWds+sEbzz3R/qmApVWVWVbVQajbxKY8IkzuFjI=;
        b=Rl+G/Lmd8aKLcxLnUGvXdiV3DaaztrE1olTy9X6u0HGdi4//TAAD936MQUxldini9X
         sXTQ15uP482CNa52yosRwq2/1SI+MNGiZtd+TAZONE1yGNdDbiH4kl4pHQUq7BL0m3dT
         I4lYr1XUQ6SuDTCMzRvDKKbe8MK+dV0BPQAYwY+2WZ7yAkT+KRvLGK6nvMJkHTaLhSx2
         DnOzMUEUIb8W3WYOEOfDLQNiRsQYOypUgEiBVeXg4agn4vWWSGJvYYSIzR6pmuMrjHa8
         CMuP5gJ5ZZRk9ae3gt+AHiJJFAlD/nUNg9bdtBPuSlotPVKKziC68S5z0uq7h55fwEzP
         dTpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1782323543; x=1782928343; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=3yIQCK+bzs9AyvsQ75CttiaMe1DqI5YJnh3974Pl4HA=;
        b=IEQtORcu9FfZNKG9zCWq9uT4agMtf7fhH+5Rhd10G+KmSTa5CQL+TF16SB5GU6f4uI
         DyE38MN6D6XnfrJXWuaoQ21BphtZwWbtQvM+zN4mKTEWR2NdZKvtTB8D2mIiHoAOsdw5
         sAVlD0HHnFrtpCnON3zAaLLQV/rzh7kCV3Z32+zRSUpb0aCzYnXc/+cgwecMp9Ocu2XX
         LyPIvYw3I8o444MEL+VpKULIuDEnmODL8WvmTsNxfJlgn5CSl90XW+jLIj7mtOh1/A6a
         edM5yiFSM0Byg9Ckl31QhmJUEztYcTxraAcnyFrukwmuAPV5OKATDrRf/ANnDvzCIbs3
         /7Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782323543; x=1782928343;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=3yIQCK+bzs9AyvsQ75CttiaMe1DqI5YJnh3974Pl4HA=;
        b=jT67Nac7rCYYC3Y+b1S8tJO+EtKA7GWAEzSLJkgotPpfHQlX1NNKXsh9fH06MDoN8e
         7llnAv1jxMMstGbksa6W1XYrm/BHZWcCNRQNkN4pKf5R+8aE5DsM6i5DXuP+B54Ej4Lu
         Q0pCFC5DgAXvxnmwN6GxaFfRq3Lzji89dfxRTjcnfKAV1+Pt/hFQmrb/gFYvp8oO/xlv
         8fF0u7kSlsu9GHgdynBsceQlsFsXBcE1aVVvin/4v+y2FKgTu+QUL5n1CdS9htveKl30
         325Pzj9J1KMtfoIs4CZ+EM485iCeDOPoIMbqJQ1HHq3dXmkQAe0VVm9jqtddzrE94C81
         YvTQ==
X-Forwarded-Encrypted: i=1; AFNElJ/wQ2l8ZKzTXaxSJRAO7s67hU6OmfjeveUo81pt/I3xbDt7CiRT1zLNECjzxoBlI4kIomly@lists.linux.dev
X-Gm-Message-State: AOJu0YwMMbV/ZHHnCk5hmf/Vw3T7kMDxDQXgkHWc4IiWfzgCwWjEltvM
	S66QQJrmX8dJJnIr7QZjJBzhOYWl1GaEMqhuOutqWaWXEiAfdmEWuZWpn4nDEepFoVp00QwIjEf
	eYdGQE8CBlK0z/jmB1sa7A5b9o9BL0rA=
X-Gm-Gg: AfdE7cnRjnhYAxY8KLbIdPpsvey3Mkfbx9lLVdxLP8vklO4tDZW71jtHTYWeaC3Qqdb
	2vSV3X4M0KMHxOr+c6D0R4+1LsOp4y8QZc8OV+xW2/84xdmvCwBNmfTx51hFM1Wdit3ix6n93pl
	TIuKXkB2wo5RtXhhjl0A1e6yWZnu1KH83UNz+4iY54LXCGykTJqkHYYAvhuuvdSWO6oRekStEKS
	mrAjqoFO9KFhvIMc6aOw27W8RXUECr6Q9XqPD798zMuZRFwg+XpvttxH4FX1ZsNcmxV1og=
X-Received: by 2002:a05:6820:4d03:b0:6a1:10da:ab9d with SMTP id
 006d021491bc7-6a123056b05mr2754013eaf.15.1782323542879; Wed, 24 Jun 2026
 10:52:22 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-zK5q=Xw6UZTmeFtXsDZjUsPkFk=p485m-wtNTBnf4hgg@mail.gmail.com>
 <20260624071226.2272209-1-safinaskar@gmail.com>
In-Reply-To: <20260624071226.2272209-1-safinaskar@gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 24 Jun 2026 10:52:10 -0700
X-Gm-Features: AVVi8CfO4ShP8XHn8pnL2N4gaP9BD3pzKdndivNRe-NdNvS8dpf9qzg05LfmNXE
Message-ID: <CANaxB-xUrLQYGiRJZc4Boi+KX=0TJSWymErNovANVko20fMDVA@mail.gmail.com>
Subject: Re: [PATCH 0/3] vmsplice: make vmsplice a trivial wrapper for preadv2/pwritev2
To: Askar Safin <safinaskar@gmail.com>
Cc: akpm@linux-foundation.org, alexander@mihalicyn.com, axboe@kernel.dk, 
	bernd@bsbernd.com, brauner@kernel.org, criu@lists.linux.dev, david@kernel.org, 
	dhowells@redhat.com, fuse-devel@lists.linux.dev, hch@infradead.org, 
	jack@suse.cz, joannelkoong@gmail.com, linux-api@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, miklos@szeredi.hu, netdev@vger.kernel.org, 
	patches@lists.linux.dev, pfalcato@suse.de, rostedt@goodmis.org, 
	torvalds@linux-foundation.org, val@packett.cool, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jun 24, 2026 at 12:12=E2=80=AFAM Askar Safin <safinaskar@gmail.com>=
 wrote:
>
> Andrei Vagin <avagin@gmail.com>:
> > The CRIU fifo test fails with this change. The problem is that vmsplice
> > with SPLICE_F_NONBLOCK to a fifo file descriptor fails with -EOPNOTSUPP=
.
> >
> > It seems we need a fix like this one:
> >
> > diff --git a/fs/pipe.c b/fs/pipe.c
> > index 429b0714ec57..6fc49e933727 100644
> > --- a/fs/pipe.c
> > +++ b/fs/pipe.c
> > @@ -1253,6 +1253,7 @@ static int fifo_open(struct inode *inode, struct
> > file *filp)
> >
> >         /* We can only do regular read/write on fifos */
> >         stream_open(inode, filp);
> > +       filp->f_mode |=3D FMODE_NOWAIT;
> >
> >         switch (filp->f_mode & (FMODE_READ | FMODE_WRITE)) {
> >         case FMODE_READ:
>
> Does CRIU actually rely on ability to do SPLICE_F_NONBLOCK vmsplice into
> named fifos? Or this is merely a test?

Yes, it does.

>
> If this is just a test, I think we need not to preserve this behavior.
>
> I did debian code search with regex "vmsplice.*SPLICE_F_NONBLOCK" and I
> found very few packages. And it seems all them use pipes, not named fifos=
.

In short, this isn't how such cases are handled in the kernel. The fix is
simple and should be applied to avoid breaking random software.

>
> (On speed: I still think that my vmsplice patches are good thing,
> despite performance regressions in CRIU.)

I already explained that this isn't just a perfomance degradation, it
actually breaks the pre-dump mechanism in CRIU. vmsplice is invoked from
our parasite code within the context of a user process, where execution
speed is critical. A heavy performance penalty completely invalidates
the pre-dump logic, making the feature useless.

Under normal circumstances, patches that cause this kind of breakage
would never be merged. However, since there are exceptions to every
rule, we should let the maintainers decide how to proceed here. In CRIU,
we have a backup plan to utilize process_vm_readv to dump process
memory. We already support this mode, but it isn't the default due to
performance concerns. If these patches are merged, it will be the
only option left for CRIU to implement pre-dumping.

However, we need to look at this case in a broader context. This is yet
another example where the change introduces a workflow breakage, meaning
there might be other workloads out there that could be broken by this
change.

At a minimum, we may need to consider a deprecation plan where vmsplice
with SPLICE_F_GIFT triggers a warning for a few releases before these
changes are applied. Alternatively, we could introduce the proposed
behavior alongside a sysctl to fall back to the old behavior and explicitly
state that this fallback path will be completely deprecated in a future ker=
nel
version.

Thanks,
Andrei
