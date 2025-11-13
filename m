Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29313502A1
	for <criu@lists.linux.dev>; Thu, 13 Nov 2025 12:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.178
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763038678; cv=none; b=UGLsHTlxCGM//uIxDXy2hUWcpvCLCrEmRzgLWGpX0mDX35UjM0dZWwv9eQcwTCXEsWYoZKNJzWNrnDBGX9S72ptxblpa5FIoiK+CCser3WLhMfn0zjH8sKh4GuR23Q+pgDccqe6KmZ4PknbFGoutSKSw8UniEMyDQwtkBsvUnM8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763038678; c=relaxed/simple;
	bh=UuykYNghY8cjdLXcnioQh+q4Y/0JQBN6iWveDbD24zI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=J933iApJigrTLAd+4fAllYNcggsnS45SwA/i01rYrr80WmOf9+3JsfuKiBsBkc1ilgkXNRhgTax/zYa3nNbdNAboFcf8LzGRCRZBpwsqOU06GiJ6xZ/CKyJkkEX3i/nWzbwlzloG+buWG2A1169oEeTmu26icWxgBKnwUPnl2Tw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu; spf=pass smtp.mailfrom=szeredi.hu; dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.b=pzu+fZEb; arc=none smtp.client-ip=209.85.160.178
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.b="pzu+fZEb"
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-4edaf8773c4so8765171cf.1
        for <criu@lists.linux.dev>; Thu, 13 Nov 2025 04:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1763038676; x=1763643476; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=JV5AC59Od/LO61Xrf+sQtKn+a1SsnrSa/ocpfU5ZRqI=;
        b=pzu+fZEb2Ja1oSElyXe63kZYVbKgBfXtYn8w3uSByj2nX4TGmMBuHmoHwbCVTTz7QS
         DR1n/dsXfzoLTe1FebZq/okGpvK6EtGtlGXS5+MeoSkrECsEnzvGMpH6rGN4Q1/NnyHF
         UzMw1fMhecVXF08gPwgPoSzAaOH7KEJJYZGWM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1763038676; x=1763643476;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JV5AC59Od/LO61Xrf+sQtKn+a1SsnrSa/ocpfU5ZRqI=;
        b=nKWci0Wl/WrbXuHTOj8rHI3TeYH3OmM4Lno4Pr+Zhq4rfN6sy8tUMi07E06o8QIscT
         VhI+n7Q7jHzeF7I7MQTD6NnVXjdUg9bG8RGQYSKlEi2F3KnaLxiM/efdTO7pn+mRNFRz
         zI4ic5VazSyhAU9Y5SSrwu6AIn0JuOkyAsMR6AAprZV0aABLgQCnb3/xLLnt5Fx4+cCZ
         Whw2GUqS3/cIxcK8GJwDFvdRSDmRuFpBdxi+z0+LIP+98GzDSOXV0Rh/HtOvaJP456Mu
         HDWomjuW5ck7d3urW0MujkYm1zG+DYAXl44tCjUYH9/TNZSoxNBsupTQYAune93ifQzd
         YaOQ==
X-Forwarded-Encrypted: i=1; AJvYcCWLCy52RKqBRrydmrzbA/M1qh5xOHm46rdFZEUqkB523dYinqLZ5jZtr2OnvmDaaAS9B6Uf@lists.linux.dev
X-Gm-Message-State: AOJu0Yx2lZp/CnAOIxAT4JHOdvYybo5kUKitmRr7HGdzQ0RciUdwuwOc
	vyQG/w2pDwDESpkgrOJtx21yognXVRpXcEYcrstSjfa9KngGxYEeB/pAq9cd4oqpbfC5OsAKjaa
	oNdvF19FofJ2ynGrWnXb/0EITNsjneQLY+9c0VJmMmg==
X-Gm-Gg: ASbGncsK+mrhmSKnlesrt8IeI2ZNjflQhMd2aJOl0os11JTkmsy4FYLfgzeuyn+j7Zj
	ClQDZk9gyJIrumemZ/tLWc+eXFUjHEkfmcpHlDurbL0FsSjUuHfK8GfCnjwgwCkG4B86gMaepWF
	TTtEHc6nGsvefKQ2Kp4qZbMuBU/w3rBcH0TjJnJlyPiS1VojMrhvXapioxFc7NriZbZFTs4jvIc
	nYFxYEs+x26xIIny3e4T0It/Orofq2Dh1Vh3QTSM/2Vs2ujEFUGwYDKof/j
X-Google-Smtp-Source: AGHT+IEkue0vILCzJ3nMj3uJJ/DyMAkFMn6fvJWDL0szaRfV89d1DYt6jZ9Jd9WTAdCQBL3Kef0VAnEQq9umHAMQkt8=
X-Received: by 2002:a05:622a:1a20:b0:4ed:aa2b:169c with SMTP id
 d75a77b69052e-4eddbdd69femr93851171cf.71.1763038675839; Thu, 13 Nov 2025
 04:57:55 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20251109053921.1320977-2-b.sachdev1904@gmail.com>
In-Reply-To: <20251109053921.1320977-2-b.sachdev1904@gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Thu, 13 Nov 2025 13:57:44 +0100
X-Gm-Features: AWmQ_bltIenYvXBn-XTkyay6sGpGShW4dw_IBjKv2NYTfBsQfpdOMLqKp6YJUwM
Message-ID: <CAJfpeguX8syNaGZahMeOD8cE4ZaQEropPTBMyCXLvgkHgGVjqg@mail.gmail.com>
Subject: Re: [PATCH v5] statmount: accept fd as a parameter
To: Bhavik Sachdev <b.sachdev1904@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Aleksa Sarai <cyphar@cyphar.com>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Jan Kara <jack@suse.cz>, 
	John Garry <john.g.garry@oracle.com>, Arnaldo Carvalho de Melo <acme@redhat.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Andrei Vagin <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, 9 Nov 2025 at 06:40, Bhavik Sachdev <b.sachdev1904@gmail.com> wrote:

> diff --git a/fs/namespace.c b/fs/namespace.c
> index d82910f33dc4..153c0ea85386 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -5207,6 +5207,12 @@ static int statmount_mnt_root(struct kstatmount *s, struct seq_file *seq)
>         return 0;
>  }
>
> +static int statmount_mnt_point_unmounted(struct kstatmount *s, struct seq_file *seq)
> +{
> +       seq_puts(seq, "[unmounted]");

Please no, There's statmount.mask for this purpose exactly.

>  static int statmount_mnt_point(struct kstatmount *s, struct seq_file *seq)
>  {
>         struct vfsmount *mnt = s->mnt;
> @@ -5262,7 +5268,10 @@ static int statmount_sb_source(struct kstatmount *s, struct seq_file *seq)
>  static void statmount_mnt_ns_id(struct kstatmount *s, struct mnt_namespace *ns)
>  {
>         s->sm.mask |= STATMOUNT_MNT_NS_ID;
> -       s->sm.mnt_ns_id = ns->ns.ns_id;
> +       if (ns)
> +               s->sm.mnt_ns_id = ns->ns.ns_id;
> +       else
> +               s->sm.mnt_ns_id = 0;

Same here.  Please clear mask if the requested field cannot be meaningfully set.

>  /* locks: namespace_shared */
>  static int do_statmount(struct kstatmount *s, u64 mnt_id, u64 mnt_ns_id,
> -                       struct mnt_namespace *ns)
> +                       struct mnt_namespace *ns, unsigned int flags)
>  {
>         struct mount *m;
>         int err;
>
>         /* Has the namespace already been emptied? */
> -       if (mnt_ns_id && mnt_ns_empty(ns))
> +       if (!(flags & STATMOUNT_BY_FD) && mnt_ns_id && mnt_ns_empty(ns))
>                 return -ENOENT;

This check does not make sense without the lookup_mnt_in_ns(), so
please move it right before the lookup.

>
> -       s->mnt = lookup_mnt_in_ns(mnt_id, ns);
> -       if (!s->mnt)
> -               return -ENOENT;
> +       if (!(flags & STATMOUNT_BY_FD)) {
> +               s->mnt = lookup_mnt_in_ns(mnt_id, ns);

A comment would be nice about s->mnt being set in caller for the
STATMOUNT_BY_FD case.

> -       ns = grab_requested_mnt_ns(&kreq);
> -       if (!ns)
> -               return -ENOENT;
> +       if (flags & STATMOUNT_BY_FD) {
> +               file_from_fd = fget_raw(kreq.fd);
> +               if (!file_from_fd)
> +                       return -EBADF;
> +
> +               fd_mnt = file_from_fd->f_path.mnt;
> +               ns = real_mount(fd_mnt)->mnt_ns;
> +               if (ns)
> +                       refcount_inc(&ns->passive);
> +               else
> +                       if (!capable(CAP_SYS_ADMIN))
> +                               return -ENOENT;

Why is this not EPERM?

I think this check belongs together with the  ns_capable_noaudit() check below.

> +       } else {
> +               ns = grab_requested_mnt_ns(&kreq, flags);
> +               if (!ns)
> +                       return -ENOENT;
> +       }
>
> -       if (kreq.mnt_ns_id && (ns != current->nsproxy->mnt_ns) &&
> +       if (ns && (ns != current->nsproxy->mnt_ns) &&
>             !ns_capable_noaudit(ns->user_ns, CAP_SYS_ADMIN))
>                 return -ENOENT;

(This should also be EPERM?  Searate patch, though).

Something like this:

        if (ns) {
                if ((ns != current->nsproxy->mnt_ns) &&
                    !ns_capable_noaudit(ns->user_ns, CAP_SYS_ADMIN))
                        return -ENOENT;
        } else if (!capable(CAP_SYS_ADMIN))
                return -EPERM;
        }

Thanks,
Miklos
