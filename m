Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8F530F7F3
	for <criu@lists.linux.dev>; Tue,  2 Dec 2025 15:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.52
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1764690749; cv=none; b=j9txT0Crn03J4w4+vy1lrnlyVK2lr2t4QUsmfnr9d8tRuW80+es/N466K5K1cAqs8Oo69gTsmztsO23xjENRCKqY3oSuoPisxuhWfOAtxr+sPoFyqrHsXNRTvAF8LJH3t0+pqykBiX4tNUmVgrZTPYkuF/x76+41liuQse9/CXI=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1764690749; c=relaxed/simple;
	bh=GkBYoUW2qrN93TUysIlXM/ON6wKoM5tpeQF1AMakzqM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fuoPr9NVYZiAEA27yE7X3fel8+k8pt6udey3YyjX0masCoYgU8G7EgnJLS3c3MkblCHSNu53p8kcuxOavMaiCMWlJA8CTy24sEKs8QT4nL4zWaifDHItxQxKE2t83Tyebgi1B7J12k0yWzfUyYjbHUnFvbyaAkezPpiIi00dW2Q=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=H1a1Q9gp; arc=none smtp.client-ip=209.85.210.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="H1a1Q9gp"
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-7c76f65feb5so4088547a34.0
        for <criu@lists.linux.dev>; Tue, 02 Dec 2025 07:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1764690747; x=1765295547; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=feKc1u+4lQENkn8pYvf0cy6PA0Ii+7sQgsN0RQiueGQ=;
        b=H1a1Q9gpAapWjt0XsZoQNwRaUxbeUPjADdYAClewxEf133zCX3UBb8o8gLPtoJ3npn
         SKdtKyikzdK184dhDcZesul+fOmrmSwpF3TzNEDaIxI7RZ2e9NFTj8px4e8G0l1wmtS+
         3XPRKyqjvPv+oo9/e0P6C+YtGVvut6luYDXfFU6FeQk9PzVgFY3LouvgGueR8sgBOqV+
         JtvC4oDK2gPnwX9OvX8Fh/9Kc1asakzDu1Na/1GCrIHPRO1Jbmji9kLmO6Dl+Gss0c6d
         SKImNWGzm7ndEjyd2t7fctgIhPGtgYZwqpjLTI63Ot7EtcP24bRv49avMpbtor3OKn15
         EBfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1764690747; x=1765295547;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=feKc1u+4lQENkn8pYvf0cy6PA0Ii+7sQgsN0RQiueGQ=;
        b=bQhy040GQZymieDSifvDeyNsz/iC2N+QI7coJ67MtPycIm0CAkpx9bjBeulJYKhrTq
         mAwu4KOW8ubDGNkQwcRg5dLAerZ/cicLwGLa17J/2L4Y8/cm6ks7aCYHgi0Nn1LaJ+IL
         dLVuoeZVoYHfKrXXBPNgBGrkjs0v/aDWLCOF/Hlbv5ncvgWMYZfEIMjA7sCTbY9ywXzf
         uzuwfMSi4eELiIC3MYojlpwNaApb3c3PqvFTBBYIagxpQyky7kSRyFcgXa+NOQnPbx6I
         VL1UN+/1bHLjdTxeZebIwof4VzmJsgMrsUUli/iCf/HU3B1bMMD6POduYi1F9KXdCQ4f
         Jq7g==
X-Forwarded-Encrypted: i=1; AJvYcCVy+FlEtRJegKt+dGT7RJmb3qFp4m0SIk7OVbh3OOYu10WnIp7lSYpPN5PO64d3Qhuw4rjJ@lists.linux.dev
X-Gm-Message-State: AOJu0YwI30oX8D/ujm2UWb6R2KbGzcaGMV1d/1/IZqmkKjerWQVUkgek
	RUXEFHFIWTZPlmyBUz4gvvQIMl71rXqvy4w8ddhUfNAX4En5XW+k2URTBbELV3gbuwi3RY6NJ7o
	e7bdlr89a3Iok+2JKJ2Nc53VDmIjZ60s=
X-Gm-Gg: ASbGncvsWbo6gpXOTkoYT/ytmmdfIoWOdhftqaia6TgBv2/4dOWuaTOGkpCDmdKe1Xz
	4D55HH8dnIIZxeWWwN7nHy0ooNXYgRgXOa32dkMXqqC9TJlF1tUZ5ptzROEG9bFHgdgO0oZsc/a
	ZqxMbzJlXmYcsKgsa6dnQHojL6KkeBn3uZRff1qSmx0OiCdnp+WSlK0LRvhC4br6wY1sapteFES
	sacGCUtB3cdwso8psoA9b8V2woMtlb9eVkWyfeyHuOmDbQCgiAY0BzDl/ym2n9yDrQBps/T
X-Google-Smtp-Source: AGHT+IHp6tZtEWeFByJZk/vtVUTBda0yahAChbF25/FmOCHgyPwNW8b96ReF11OQ0plce80g1whgm2I9wT8MTG/sn5o=
X-Received: by 2002:a05:6830:440d:b0:7b2:aba7:f4e with SMTP id
 46e09a7af769-7c798be2dbfmr26198349a34.10.1764690746975; Tue, 02 Dec 2025
 07:52:26 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20251129091455.757724-1-b.sachdev1904@gmail.com> <20251129091455.757724-3-b.sachdev1904@gmail.com>
In-Reply-To: <20251129091455.757724-3-b.sachdev1904@gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 2 Dec 2025 07:52:15 -0800
X-Gm-Features: AWmQ_blWeFxHHcTZhTAqG8S6zqfjoT09D7pKTYe9CdzPUdirY1xoFo3obwNHy2I
Message-ID: <CANaxB-zRh1=Azkx3fO4tmUAwzjQVE=-0=PeTN9aM1MxK1UzM+Q@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] statmount: accept fd as a parameter
To: Bhavik Sachdev <b.sachdev1904@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	criu@lists.linux.dev, Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
	Aleksa Sarai <cyphar@cyphar.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	John Hubbard <jhubbard@nvidia.com>, Amir Goldstein <amir73il@gmail.com>, 
	"Martin K . Petersen" <martin.petersen@oracle.com>, Andrew Donnellan <ajd@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 29, 2025 at 1:15=E2=80=AFAM Bhavik Sachdev <b.sachdev1904@gmail=
.com> wrote:
>
> Extend `struct mnt_id_req` to take in a fd and introduce STATMOUNT_BY_FD
> flag. When a valid fd is provided and STATMOUNT_BY_FD is set, statmount
> will return mountinfo about the mount the fd is on.
>
> This even works for "unmounted" mounts (mounts that have been umounted
> using umount2(mnt, MNT_DETACH)), if you have access to a file descriptor
> on that mount. These "umounted" mounts will have no mountpoint and no
> valid mount namespace. Hence, we unset the STATMOUNT_MNT_POINT and
> STATMOUNT_MNT_NS_ID in statmount.mask for "unmounted" mounts.
>
> In case of STATMOUNT_BY_FD, given that we already have access to an fd
> on the mount, accessing mount information without a capability check
> seems fine because of the following reasons:
>
> - All fs related information is available via fstatfs() without any
>   capability check.
> - Mount information is also available via /proc/pid/mountinfo (without
>   any capability check).
> - Given that we have access to a fd on the mount which tells us that we
>   had access to the mount at some point (or someone that had access gave
>   us the fd). So, we should be able to access mount info.
>

Acked-by: Andrei Vagin <avagin@gmail.com>

> Co-developed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
> Signed-off-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
> Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
> ---
>  fs/namespace.c             | 102 ++++++++++++++++++++++++-------------
>  include/uapi/linux/mount.h |  10 +++-
>  2 files changed, 76 insertions(+), 36 deletions(-)
>
> diff --git a/fs/namespace.c b/fs/namespace.c
> index ee36d67f1ac2..73ffa1fbdad7 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -5563,31 +5563,49 @@ static int grab_requested_root(struct mnt_namespa=
ce *ns, struct path *root)
>
>  /* locks: namespace_shared */
>  static int do_statmount(struct kstatmount *s, u64 mnt_id, u64 mnt_ns_id,
> -                       struct mnt_namespace *ns)
> +                        struct file *mnt_file, struct mnt_namespace *ns)

no spaces at the start of a line, code indent should use tabs.

./scripts/checkpatch.pl can help to avoid this sort of typos.

Thanks,
Andrei
