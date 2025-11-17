Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D89B1DF97C
	for <criu@lists.linux.dev>; Mon, 17 Nov 2025 00:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.41
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763340832; cv=none; b=mNe1Pmo7EVrSPYF5CD57yGTsYVYKMlKDza28GWikEUjk3lNRuneuWf4ektc7BPVjwSykxBz+Sch1UcMU7UdWKEVwEEitM5qLEN8NeYEqJoh5YhHxATyROjfmg/t2xCySGLmSkd7+Rhs1JGzrwW9uWkCoVo0daLFdjV7TJ/MtPNo=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763340832; c=relaxed/simple;
	bh=eP2CTP7J+SeN0UbwSilydZKBCwSLq9fWrcIOBTZ4Lw4=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=m8iP/X0+192bZOcuHuMjq7GIr38oYw057uQXpR4XD8rbIpiguhDI12C4YrXouv3SBYkebYal6dOnXyRck5rBc9EGuHa6tFOmDyVcV4ohsF9hAikO5MbUcRZHL7r3XW1YqsAwEgw/3GHoRIyLFXvv4lfXcHigZi2cCi3BITB9c2E=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=fDdRRUYu; arc=none smtp.client-ip=209.85.160.41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="fDdRRUYu"
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-3e80c483a13so2031150fac.2
        for <criu@lists.linux.dev>; Sun, 16 Nov 2025 16:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1763340830; x=1763945630; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JUUKmIT+3Y7jaIwhjA5RkVMHzmBdbQPoW2dXEuh0Auc=;
        b=fDdRRUYugXV6kozwgRheU4U1SuUNMdMwuVNeyKmKRIWsDwMT2FRMRWe5FCAlPMC+L2
         dBlWP0qZz76xoh1RISQDKClHWFqBUPR2aI3T7Jg3h8A7QlhqprmGwYFdCj9/AjcthUcH
         xuIaTsiSyCokVS45cTjbdNvaeXkgJlwH+jW1wUhsWcytXlX0r0d0h5BgEe1kDgXnol/r
         rgwPCynbyl//hXOKKO/fojvH6ivCX5nMySJr1V0BkwdOpH+YHVbPYt/Ucvqv9NU+mC9l
         lh6gRIommBhvItxWixrk5ctTLURA71z4qW+ikgOvrE/DKFgh32K0bboAqnR4H3/YVca5
         zZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1763340830; x=1763945630;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=JUUKmIT+3Y7jaIwhjA5RkVMHzmBdbQPoW2dXEuh0Auc=;
        b=kwb54gvIu2Gi4eAXDF0NHvyege5ZET08pQujkmofR1ua5/xK3MYIfu0Y5UfXRiTYXx
         wph43eIPSsuS/9BARUHlz3XzP1nPgIrH3v/kk+bzgAAKpOTiU3t45n6FWaQr/ZNoA71w
         x2akERjnwo5Ge84LMkhqC5hCqTzggChL/vg65sOlKLWB7M2JnKdZchAZGgAxkELe/ErR
         gjFXaDBCeUxH2u46EeoMvig0yu0XqpUXJ5OYFpEVw4nxBSB3KxRV6ax+xojDm4I9pFeK
         Fg2Ql20nqpqi24pWW1HjHTCvcjSU9DJShQa5nVpzzZYWtQ/U11UPREfHrOsi+KipLHag
         t0lw==
X-Forwarded-Encrypted: i=1; AJvYcCVrQ84CzRlyURqU60k+i85+xoQAoi+kU0O91b55gdLaGN9wzhflbMTZNXpDKwXAMqJvVytC@lists.linux.dev
X-Gm-Message-State: AOJu0Yzuq+xdcDVvW1i0b9zjIkT/7Z/pwjaOLc3AK56HTtfFcBhvbY/E
	6Xd59r1fTOOmFFuSpxbEO6zoV5vxB+Dw+OJ8Fj9ub2gHoI60jskuN7okV69N3FoW8EaBlrHSkpy
	/nVTOnxQHRjKz1JIOZ5p/SbEUQj3qn94=
X-Gm-Gg: ASbGncuhr0fWP49tqMG2FGIqKal6mo+0P82rd76/VdgyFZGy31R6gnjj1EdEZ23NAYF
	5fHiGY13N31m506AhxtD89degk4/rFZsHIWNZjPmArTR/VxdWJv4Y1sg4g+QzSmnBuxTSPF0eaa
	7PGY9xLYcnOtCJjTlflN47C2Y3Y3+4L/4FQnDBwFgG0qd99n3FD9i1wkczUKZej3FR9zTHWuT/F
	F+c4iFzH1+DWE6HyPF7xT0b8Q3k2tKxSXAwGliMGosKeNiL1DKlE0lwUHMWCg==
X-Google-Smtp-Source: AGHT+IHrkXT4ga0eamGpS2zWdQBgHzrdl6WIQctjh7LLswDTPHCsXKchKRw7dIqhqCwD/h62hyHtDeq7HcxQ60l93AY=
X-Received: by 2002:a05:6871:5d18:b0:3e8:983c:c8a with SMTP id
 586e51a60fabf-3e8983c1b8fmr2584368fac.37.1763340829660; Sun, 16 Nov 2025
 16:53:49 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <cover.1763142412.git.lorenzo.stoakes@oracle.com>
In-Reply-To: <cover.1763142412.git.lorenzo.stoakes@oracle.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Sun, 16 Nov 2025 16:53:36 -0800
X-Gm-Features: AWmQ_bmvX0uDONwlpbm6Nmh_pn01wpbgH5cINsWTUdb8ce5wvGjqGcwxvg12ZoE
Message-ID: <CANaxB-yqsphFXvY0diEaHL+Bg4eJ+z_mqezxen9xVyoyL+4NMw@mail.gmail.com>
Subject: Re: [PATCH 0/2] make VM_SOFTDIRTY a sticky VMA flag
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R . Howlett" <Liam.Howlett@oracle.com>, Vlastimil Babka <vbabka@suse.cz>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 14, 2025 at 9:59=E2=80=AFAM Lorenzo Stoakes
<lorenzo.stoakes@oracle.com> wrote:
>
> Currently we set VM_SOFTDIRTY when a new mapping is set up (whether by
> establishing a new VMA, or via merge) as implemented in __mmap_complete()
> and do_brk_flags().
>
> However, when performing a merge of existing mappings such as when
> performing mprotect(), we may lose the VM_SOFTDIRTY flag.

Losing VM_SOFTDIRTY is definitely a bug, thank you for fixing it.

A separate concern is whether merging two VMAs should be permitted when
one has the VM_SOFTDIRTY flag set and another does not. I think the
merging operation should be disallowed.The  issue is that
PAGE_IS_SOFT_DIRTY will be reported for every page in the resulting VMA.
Consider a scenario where a large VMA has only a small number of pages
marked SOFT_DIRTY. If we merge it with a smaller VMA that does have
VM_SOFTDIRTY, all pages in the originally large VMA will subsequently be
reported as SOFT_DIRTY. As a result, CRIU will needlessly dump all of
these pages again, even though the vast majority of them were unchanged
since the prior checkpoint iteration.

Thanks,
Andrei

>
>
> Lorenzo Stoakes (2):
>   mm: propagate VM_SOFTDIRTY on merge
>   testing/selftests/mm: add soft-dirty merge self-test
>
>  include/linux/mm.h                      | 23 ++++++-----
>  tools/testing/selftests/mm/soft-dirty.c | 51 ++++++++++++++++++++++++-
>  tools/testing/vma/vma_internal.h        | 23 ++++++-----
>  3 files changed, 72 insertions(+), 25 deletions(-)
>
> --
> 2.51.0
>
