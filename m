Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3600F2D0C7E
	for <criu@lists.linux.dev>; Mon, 13 Apr 2026 16:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.48
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776098219; cv=pass; b=hW9w+43V+Bw5YBy8ZRLL+NyW2UGDXemOvKgIubGgaduoN0M5FQNfO3yb7355C0kcDS3u5i+3n7LqA9hRcWC0ipLrlsfHdHO56w3891P+ECnJeAZ8e51+kFyL1hbnceNYsVHnpZaJdpp4cC+KEvJN9a5DZkwANdpXATNalnJYV/A=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776098219; c=relaxed/simple;
	bh=kl10l8T0WE3rPq1F+fOVKB074wHcOitYhGjr+VUZhR4=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=M4VHRX4Ypa8UDWwQpB5zxQaZaBp0U5waYhGiP7ukK4eWSq+d/XaSWYpyZfodnKSSmF3WEM/rg/v4DrzAHpBlSFWzK6HlsRCftup3RWTtePkHVkWkhOejqxcLs3XQSosf2avjJH2JRTMHEcM2akQNY+uChQ7TM+Dq7vqqGdxmoDM=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Kj7Hei7K; arc=pass smtp.client-ip=209.85.160.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Kj7Hei7K"
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4152698e745so1731399fac.1
        for <criu@lists.linux.dev>; Mon, 13 Apr 2026 09:36:58 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776098217; cv=none;
        d=google.com; s=arc-20240605;
        b=WB98wm25NqAlYY+jDEujcM6sMLUEIifLM/9vxY2nUOofpmGkVVP/HolYjXNalpcaC+
         goSDCNXQC6E/ZIswGgoW4oXUCG1P+2U7Z3fAsVc7uQ9YYhJceAzq8NcEa46CbczvfgSZ
         4yxzwrPtRxBuJdhshf1KbaFga7qcRFxXv+V802nc4whDd7lzhGiW6kopFZf8iLBOKahf
         PyvaXmjjvBGwnVXmIl4CIC+pCz0gh9OZKlA3a/pKwCkaG4zY/4K/BLQCLZ2MHR6CARdp
         iup2Ko6+aVWasKV0Tu0UGWeqSpUUWzu3usA0OzenuhhELgBjK5YlQb3KutgLYnjszXmI
         tEUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VS4oXdJQu7LADm8yugewAud+rBJanEdQuGFiL1B1pFw=;
        fh=D+O3kOP6/8D8NUDXICYcEJSoCzatjZqzdlWD0gJS0oY=;
        b=cLVpcUFHTT8ircft10leoMOZiw+zwS/hVlYE0id93WGAACG/+am9vhOjx+rNDGQaQJ
         qHeZYfocTP0L606gxXG0kSQDZZ5RhQTRikCMkhWM8Xw3ZtrexOvSO9zbYMP+YbwfzTcG
         SEG1ZhitK1W/Wp+6gRs6M1/oiPBXAp25uK6VMwERIEtfGwo/c1VLjYp+hIBEwLvmqMcs
         CjiUzNWMDNAYecJqhdxQcdos4sVLt/rhKq2+nIWOx4DXK8v6wuXDYwxUjBOavnI9/Kvs
         nt2M41E2FKlF3Luxl61JEl1BqE9eLW0E73WZzmJFXJRjcqkPjor3MS3tNdy6mAmHjBS9
         1FUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1776098217; x=1776703017; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=VS4oXdJQu7LADm8yugewAud+rBJanEdQuGFiL1B1pFw=;
        b=Kj7Hei7KKHlE+nYp5jVcU8M5hB37mMpWbdEIGscAR04pc3SIjgCw/L399qZ8CHfNee
         YUZ97dImftER6M1TNgK2eCAJPHwlTWMp1Hh8IswNcyCOH38nDzpX/1PNcNEDMM5KbzFt
         guIhJWswmDlS9Gc3TqIR5Zc+h4H+fKNiA/d02FxM/O0drWULwrvU3TmBV1odWAM5UP8R
         3XbR90laM6f/quz3M+81G7jgABnlqHit3QuzNiEB0AnK/RdW8mWKQGhIQKJ8Q9y4B4Tx
         M1HB0FCfl4KRKozPhf1l/bAZNm6aZk0FFKx20vuP403D9ObjFbTfeqjgSJC5Q5AJ6tgh
         fEkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776098217; x=1776703017;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=VS4oXdJQu7LADm8yugewAud+rBJanEdQuGFiL1B1pFw=;
        b=DTuN0M0soHNTx2SwYZPT3CeOfbRL/6Q7DDUi3mvYRDL0oURsuyciy/wShkyWq1SL17
         syWv0+QjevaHBqdk9Fm9RUumn8pyEjoDyic3UDRg+dOEeYfDdTBTTi/c/dzpjFdSuDjy
         J3tyTjKKjd+qjYWg1g7IFMa+iafNlHjAz7Uz+VI5ROmCrlcFkPgmZ+nPFJ+cHximv3Tn
         oq/PMDtFj4Ae6pFZFc3vJEN5MWn8eKv5Tl38sQMsY2lO0W6J5OThl2fdK9odZNe195yL
         ys2jcF42ZDJUFLA3p25GU9anBxMe6OMYa+RX9oYWW03dTHvInfUMqWg+RjF22ri0rO8E
         5U/w==
X-Gm-Message-State: AOJu0YwaugybWa6StaYRh+KoaqufBNffyyBDAITnLsp3q9LwaSfgjiff
	K4dYAMYQuZSo5KZ++a5aQcOcaMDiLH04d8KnvjTtYUYbN/bwMn7KQCiVJkz32GRcb2vq8dru8QM
	Q3+fJ6t+hDevVxYJYEaaURDx7tuIw5Ys=
X-Gm-Gg: AeBDievoFFLo87fqWBLdONCY/uwgnuJBfWLQcurwSJVmyUNQszEIvuDmPJjoy42J5F/
	yBJ2/Pcyh+Tolw68CbQuFbiIB3Y+jATQxb8gELKnsLkB2bmb9bGIfG+uO79aWrufxWUdU7GZTcL
	mecghj1CbZjFtWrbmpMsYc90Ffck14O0XgrauLIJ0Tb36NB7+o7CNsukRi9Ud5t3htN61jsy5ZC
	GRi4mFywwLIqRsu9FYdezU6Vq/NRe5n1youaFfVY3AUdPKDqcPjpdtnYF5y2/HYTnhDiouIXUF1
	GCuEz00=
X-Received: by 2002:a05:6808:2202:b0:450:4782:2b0e with SMTP id
 5614622812f47-4789d03fd6bmr6529581b6e.15.1776098216024; Mon, 13 Apr 2026
 09:36:56 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260408095219.26350-1-academic1mathura@gmail.com>
In-Reply-To: <20260408095219.26350-1-academic1mathura@gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 13 Apr 2026 09:36:44 -0700
X-Gm-Features: AQROBzB19__G2UCT69JfpfMBeLrG50RRMnpb7WZH8NhOj-kDnz3GwtJG7m_U1bg
Message-ID: <CANaxB-yLxYS43+uJ8Ag7+O9mieqoq6UHd+sXaSOTSDbJ3efCTA@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Add new system call for non-destructive peek and
 inspection to posix ipc mqueue
To: Mathura_Kumar <academic1mathura@gmail.com>
Cc: criu@lists.linux.dev, ptikhomirov@virtuozzo.com, 
	rstoyanov@fedoraproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 8, 2026 at 2:53=E2=80=AFAM Mathura_Kumar <academic1mathura@gmai=
l.com> wrote:
>
>
> Patch series overview:
>
>   1. Add New system call do_mq_timedreceive2() and handler implementation
>   2. Add system call number in all most common arch.
>   3. Prepared Documentation and test
>   4. Add entry in performance tools all most common file
>   5. Add bitmask flag and user struct size as input for extensibility

Could you please explain why MSG_COPY can't be used to implement C/R?
It was introduced by 4a674f34ba04a ("ipc: introduce message queue copy feat=
ure")

>
> change since v2:
>  - bitmask flag is added and check for valid operation
>  - userspace struct argument size is added for extensibility
>  - new test is added
>  - documentation is updated approximately
>  - increased the total system call count in performance tool as well
>  - v2 Link: https://lore.kernel.org/linux-arch/20260320052340.6696-1-acad=
emic1mathura@gmail.com/T/#t
>
>
>   Thanks for reviewing.
>
>
>  Documentation/userspace-api/index.rst         |   1 +
>  Documentation/userspace-api/ipc.rst           | 228 +++++
>  arch/alpha/kernel/syscalls/syscall.tbl        |   1 +
>  arch/arm/tools/syscall.tbl                    |   1 +
>  arch/arm64/tools/syscall_32.tbl               |   1 +
>  arch/m68k/kernel/syscalls/syscall.tbl         |   1 +
>  arch/microblaze/kernel/syscalls/syscall.tbl   |   1 +
>  arch/mips/kernel/syscalls/syscall_n32.tbl     |   1 +
>  arch/mips/kernel/syscalls/syscall_n64.tbl     |   1 +
>  arch/mips/kernel/syscalls/syscall_o32.tbl     |   1 +
>  arch/parisc/kernel/syscalls/syscall.tbl       |   1 +
>  arch/powerpc/kernel/syscalls/syscall.tbl      |   1 +
>  arch/s390/kernel/syscalls/syscall.tbl         |   1 +
>  arch/sh/kernel/syscalls/syscall.tbl           |   1 +
>  arch/sparc/kernel/syscalls/syscall.tbl        |   1 +
>  arch/x86/entry/syscalls/syscall_32.tbl        |   1 +
>  arch/x86/entry/syscalls/syscall_64.tbl        |   1 +
>  arch/xtensa/kernel/syscalls/syscall.tbl       |   1 +
>  include/linux/compat.h                        |   6 +-
>  include/linux/syscalls.h                      |   6 +
>  include/uapi/asm-generic/unistd.h             |   7 +-
>  include/uapi/linux/mqueue.h                   |  14 +-
>  ipc/mqueue.c                                  | 211 ++++-
>  ipc/msg.c                                     |   2 +-
>  ipc/msgutil.c                                 |  48 +-
>  ipc/util.h                                    |   3 +-
>  kernel/sys_ni.c                               |   3 +
>  scripts/syscall.tbl                           |   1 +
>  tools/include/uapi/asm-generic/unistd.h       |   6 +-
>  .../arch/alpha/entry/syscalls/syscall.tbl     |   1 +
>  .../perf/arch/arm/entry/syscalls/syscall.tbl  |   1 +
>  .../arch/arm64/entry/syscalls/syscall_32.tbl  |   1 +
>  .../arch/mips/entry/syscalls/syscall_n64.tbl  |   1 +
>  .../arch/parisc/entry/syscalls/syscall.tbl    |   1 +
>  .../arch/powerpc/entry/syscalls/syscall.tbl   |   1 +
>  .../perf/arch/s390/entry/syscalls/syscall.tbl |   1 +
>  tools/perf/arch/sh/entry/syscalls/syscall.tbl |   1 +
>  .../arch/sparc/entry/syscalls/syscall.tbl     |   1 +
>  .../arch/x86/entry/syscalls/syscall_32.tbl    |   1 +
>  .../arch/x86/entry/syscalls/syscall_64.tbl    |   1 +
>  .../arch/xtensa/entry/syscalls/syscall.tbl    |   1 +
>  tools/scripts/syscall.tbl                     |   1 +
>  tools/testing/selftests/ipc/.gitignore        |   1 +
>  tools/testing/selftests/ipc/Makefile          |   9 +-
>  tools/testing/selftests/ipc/mq_peek.c         | 813 ++++++++++++++++++
>  45 files changed, 1343 insertions(+), 45 deletions(-)
>  create mode 100644 Documentation/userspace-api/ipc.rst
>  create mode 100644 tools/testing/selftests/ipc/mq_peek.c
>
> --
> 2.43.0
>
