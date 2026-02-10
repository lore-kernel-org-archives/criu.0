Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2951433120D
	for <criu@lists.linux.dev>; Tue, 10 Feb 2026 19:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.167.43
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770753564; cv=pass; b=bAuHf72uBarzRm2/+85X5BFT7TmPEmcAgy8SG9q+H7c25LBsqn2Vk/1tLjN3EEdXlSq8x77mR3QwiZmXvODFu0uHug2FF/y1UOD4CBRKfK4qNnYuAw4Q71wSBjTkMIrYFshYQHwmeG6/PqWw914yNOFIQwUVVZGWyeiDh/9R4UM=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770753564; c=relaxed/simple;
	bh=GAcYHDM05raVVWAMUANcGMvUzKJFe7KRctF2QqxGS1k=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=diDaNGGJnG9lfVElwv6ymu5KElGKcKcBntX6TyJxcXrpbRD6evHbd2HhuyyyA+H8IMda8OXDaimE13xpsR7MKwNXvRSK7f9pl64sJr0QvpFOKd7VkHXQyOfs+6FwaX35bVVIlrIxGXNt9H1N0gKX9wceDa21K+QF3M85KlR3c3Y=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=OMpq6w/X; arc=pass smtp.client-ip=209.85.167.43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="OMpq6w/X"
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-59dd3e979ceso5148905e87.1
        for <criu@lists.linux.dev>; Tue, 10 Feb 2026 11:59:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1770753560; cv=none;
        d=google.com; s=arc-20240605;
        b=YPYF1Yu4jppZTGIrZqvtQvZ9h4mMh+n9WAGQOPj63DQ7QuCWKURWlgHL2m0+hLHyTG
         4kFzc4QPncVGJvS+BijiCgNplApTJMpZMQJ2FTpM/Z9Lqmmpn/JDLjLy62gtejFwO5aJ
         CL3NF7Sea5vOOgofr4vn2us23CdaFCShMQ+3V+7oc9LR18YhxsYe+Rn/sXyQfXyB1tjf
         TFeTkvWFMLC4PMEIR9vg6oVFNTx7dMrekoSPl0eZLygIDyCoe2HPka4chW9JP/nvV5QS
         d7EGA79YbIYjUvILkhnpIMmt0r/Zv0rPQmTLAJix4wbWHfRko2YeU9s6KRC4Dy6D4OST
         gs6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nzw5m+4TgH1BqV3b1iIXSxKPoOg4yWtxz+G3n6SK2Gc=;
        fh=CBGaCXmiIrQSoq3K0ZvwOqDgTE7CHkv992xz02pXB5s=;
        b=QKPYW8qeqZfLht/rJnNHRfmk2qbZcRsT197XRMCeEwaCyJE+Js7fJTwPs6vjgZ5yji
         479XX/pgSevW4ieYrTrSf4gky/Opk0n8JukiTmrpXJ2FrdnIIJTZZV2v8EMo+6WsK5g/
         I2R7iYFLRffexjI++AADFCz1mprTgJODIILjS2Nt5Zhchbar1QbhQi6jAcmhBnI7j9m6
         SS8hCvsJKs1kFPeqCc6NLRxgRyMz2S/bqUGrNcXLPLW2+Wh1V4AYjls5ZHjVHSkrIQhD
         KfWu8KTF8NuJ+4bgglrPAHY4R3xknLLQn6qVrAb+Ne7S+MHZbAEQ+411Hj0FWt5pZnQN
         Ks9A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1770753560; x=1771358360; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=Nzw5m+4TgH1BqV3b1iIXSxKPoOg4yWtxz+G3n6SK2Gc=;
        b=OMpq6w/XDgj/FgIqRmunkEw2pqsfB2fv026RgIv0gDqLaI6uV0m7WY4hnaXztjpO66
         xTlN9jbrE/HAms3m8CrgBbJb/ltZMOmX7kaQFsoE7ARnPyXJdhE+45l12w9C9nwQikMw
         UC70DSzUN+Eeub2ndcVJQV0YZZjy5OIQnF3YI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770753560; x=1771358360;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=Nzw5m+4TgH1BqV3b1iIXSxKPoOg4yWtxz+G3n6SK2Gc=;
        b=IbVcxiI+5/LnKLhVeu1ChktU5NA63lFRtM5zZYevxmMmygze6MNPDjWQtZmwuV+YaL
         H35pWQQmP8saw9U2huwnb8IkdWbM06pNpqiQV1/BpUd7Rr9J1RXSSKH21KY+sDTYyzPE
         M7OoRO1tN6NR8shstEo7YJWWS4gOdsOGNL05xoAlD09l1kgG7dFkcKkK7YflYsmhDnxX
         AfIxlmU6mvJ03N5aDndB7uQIaCmFnlenHUoGcHz2u6peQ/5okPXjznklFqKryIe61PEg
         GjfkgmL0rbS7OVRQH/fuVZGy4TYR5Aw2K4Uc3kJffz9qMg6Z8W9boV+j/QdZKYRPcOvc
         CoaA==
X-Forwarded-Encrypted: i=1; AJvYcCX5vR2J1JR3CiEMiqQ4lZ0Vo+aM5cbWNuINe7fwmhQxDeoPKn8Q3OgT44K+FmV9d6ELStsz@lists.linux.dev
X-Gm-Message-State: AOJu0YyE15yPgXPRQHZ58kywVc+Q6qLSCG27U+WFiFQla4/xEJxPGzgo
	OuklGOSmn2TXZ2NgGGr0ezaTRnUl7hsT3HRzJ3WYXGNreAhscX7jzOjI4pwUc0XiiP2bNf9OCcZ
	/UV40qlTIy1x+mpbqk9DmoyadwuW7XSqgOTkChkTV0w==
X-Gm-Gg: AZuq6aII6jI8Y8VQn1PrVnDuf9wXeylPiBXVE7oSwGR0DCCTfSziax3p3EihqECewEz
	JAEASu+XR9ukf9T7vd+++q1OVsVlQfLmiXS6vf6QeDbOwv79ZpXmbMeRfriXO2UUL5+EGX00c1+
	cjjOVxVknzXtsSufZJ6Wlp2eercS2L6Toumillss/cW6gFHmlPWcvU2fhM2hNcUUyszCGPcaFv/
	DqUdypdIUjMIuqWcgXYkq7d7EMdF01ylJkVHbEpSuEXtR/vUFOefwP+RqaQ2xPE7qo1mkt2B7Ao
	lHm9Aw4gGbUomRi5zQwmqSsd7tB6ctnunb3f9RE=
X-Received: by 2002:a05:6512:2c85:b0:59e:38cb:2e2d with SMTP id
 2adb3069b0e04-59e5c2db507mr140749e87.30.1770753559975; Tue, 10 Feb 2026
 11:59:19 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260209190605.1564597-1-avagin@google.com> <20260209190605.1564597-2-avagin@google.com>
In-Reply-To: <20260209190605.1564597-2-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Tue, 10 Feb 2026 20:59:07 +0100
X-Gm-Features: AZwV_QiUHp5Yt5UEwEQebOt4h2-FRofwh-qxLXTSMIijW9tK4Y_5N6CUeGnnSQU
Message-ID: <CAJqdLrpjW2TLKkhbQ-pG4tP=TFiJDcLGtGDrBqcxJnD+e1dZ9w@mail.gmail.com>
Subject: Re: [PATCH 1/4] binfmt_elf_fdpic: fix AUXV size calculation for
 ELF_HWCAP3 and ELF_HWCAP4
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>, 
	Mark Brown <broonie@kernel.org>, Max Filippov <jcmvbkbc@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Am Mo., 9. Feb. 2026 um 20:06 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Commit 4e6e8c2b757f ("binfmt_elf: Wire up AT_HWCAP3 at AT_HWCAP4") added
> support for AT_HWCAP3 and AT_HWCAP4, but it missed updating the AUX
> vector size calculation in create_elf_fdpic_tables() and
> AT_VECTOR_SIZE_BASE in include/linux/auxvec.h.
>
> Similar to the fix for AT_HWCAP2 in commit c6a09e342f8e ("binfmt_elf_fdpi=
c:
> fix AUXV size calculation when ELF_HWCAP2 is defined"), this omission
> leads to a mismatch between the reserved space and the actual number of
> AUX entries, eventually triggering a kernel BUG_ON(csp !=3D sp).
>
> Fix this by incrementing nitems when ELF_HWCAP3 or ELF_HWCAP4 are
> defined and updating AT_VECTOR_SIZE_BASE.
>
> Cc: Mark Brown <broonie@kernel.org>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> Reviewed-by: Michal Koutn=C3=BD <mkoutny@suse.com>
> Reviewed-by: Mark Brown <broonie@kernel.org>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> Fixes: 4e6e8c2b757f ("binfmt_elf: Wire up AT_HWCAP3 at AT_HWCAP4")
> Signed-off-by: Andrei Vagin <avagin@google.com>
> ---
>  fs/binfmt_elf_fdpic.c  | 6 ++++++
>  include/linux/auxvec.h | 2 +-
>  2 files changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/binfmt_elf_fdpic.c b/fs/binfmt_elf_fdpic.c
> index 48fd2de3bca0..a3d4e6973b29 100644
> --- a/fs/binfmt_elf_fdpic.c
> +++ b/fs/binfmt_elf_fdpic.c
> @@ -595,6 +595,12 @@ static int create_elf_fdpic_tables(struct linux_binp=
rm *bprm,
>  #ifdef ELF_HWCAP2
>         nitems++;
>  #endif
> +#ifdef ELF_HWCAP3
> +       nitems++;
> +#endif
> +#ifdef ELF_HWCAP4
> +       nitems++;
> +#endif
>
>         csp =3D sp;
>         sp -=3D nitems * 2 * sizeof(unsigned long);
> diff --git a/include/linux/auxvec.h b/include/linux/auxvec.h
> index 407f7005e6d6..8bcb9b726262 100644
> --- a/include/linux/auxvec.h
> +++ b/include/linux/auxvec.h
> @@ -4,6 +4,6 @@
>
>  #include <uapi/linux/auxvec.h>
>
> -#define AT_VECTOR_SIZE_BASE 22 /* NEW_AUX_ENT entries in auxiliary table=
 */
> +#define AT_VECTOR_SIZE_BASE 24 /* NEW_AUX_ENT entries in auxiliary table=
 */
>    /* number of "#define AT_.*" above, minus {AT_NULL, AT_IGNORE, AT_NOTE=
LF} */
>  #endif /* _LINUX_AUXVEC_H */
> --
> 2.53.0.239.g8d8fc8a987-goog
>
