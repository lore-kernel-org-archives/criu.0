Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72AF3033FE
	for <criu@lists.linux.dev>; Mon, 13 Apr 2026 23:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.128.173
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776123052; cv=pass; b=dc+e9G4RzASddQpFFVs08yM6LlyGDablPk/aXC7nPL0pncyaMNAzYuY8xykDnIrFG8BVnW0q8zudARf88xgi8JabYtodx/2puPPnadamleO/xlzxgv9Oj5l1EmI+AiylzOKcdq65R8A5cb9R/ByQYO/kUTez/c7ES0VKWkYp3sc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776123052; c=relaxed/simple;
	bh=6x+FP8mpsKs1dToKrpbXI/2M0RCCmwrsjTNZHbWScLU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=GKQl8rCrNELwVt9c+7Zc0Ei4ZW6CNUa2v0ZwM3bwNIzxtKqIPSSjhIJykej19/E9HSRsIOQj5jEQllCABJdl02k2U5NuwuA/Hnu+Y7kjWop/TLLNhbuyO9Hd4R5k8XKZNB0GitQLN4HyPktdX4hr7uo5+YOSmM9Mye/tSES5lXg=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=iIaK4oHT; arc=pass smtp.client-ip=209.85.128.173
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="iIaK4oHT"
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-79f855b2575so52455807b3.2
        for <criu@lists.linux.dev>; Mon, 13 Apr 2026 16:30:50 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776123050; cv=none;
        d=google.com; s=arc-20240605;
        b=ESWRWxjb2vFrH/pCxvAqkttxt4EW/Ol+iy/4lfHQi6raUNH5r/TpWnlG8vDFEPQf+r
         LvMgS8mrfU+7bUbaHG+0NC+oU6ZgJjK9Reffuj3nJ2fa6rIwNFxbgq+fz0zcTj05tXeY
         3r/9c+EDhfrgSiOFPSTwZY5hX0yq9ZrpfsJZTHrvTSFUYEHVTOk8uV8g2NgGSRT9SlGa
         MpqOeb+8zaEDPgAbuqKYjWdwst+meD3NIzSAVvTreFaR7iT9JpnsTw/xjtPjFqxxs+zs
         A/ilocLMPKObYmLKv8R5RpYB4jrmyrTn+1saap/iD6KSM/+JxRQdaDO4L/1YWylW6Ic/
         ddKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ol457atEpm5Xcby5ghhD7ijdgl1yV7Kpesm+Zy2PBps=;
        fh=whDERZDHAzXMTXEtE6cvtJ4VHVW0C57SCsKkRuOUqqE=;
        b=H4/R3owN72/U5oR1GC9EfB7CicbsQeQLfkFwgVNhSenrgafK3uYwe/7Hy/k/k9Zeap
         3gKLttJjd7COVghWEH59066HIy3N+LvVXC8yWwFQadHA9gQWy7IqaeT7rtUU0hHZL7X0
         QqwWLVa1RKnsmJxQ9o175S014AQ2JPMCm6c/K4OIwDJcmPvL+3Ebnz5lszQ9DKffU/X0
         kJrmbukRuNvjYFrDk/ggE1es8s0vcrK9fizJiepRMTGVBY1UBLm+BG6bxS0tc8QEhfs4
         HG2fBn7ighJFSy/yroxBjG8gwSrN9wHaPcHsYEsSO2OWx2PaQe30pFNSvXnqeuCk7em6
         A8OA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1776123050; x=1776727850; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=ol457atEpm5Xcby5ghhD7ijdgl1yV7Kpesm+Zy2PBps=;
        b=iIaK4oHTda8lP8q5Ba01tB3LuY+diXGqkoHSN8USogFudiK3R6nuR7dCrqot+Sz0Qv
         QC6+0tjMUhxG4BVwW1Wh8NR5y7V3xW8fmyg8eXXtDedbYR4RmZkabo5XXwzq2x91Vfar
         fpgll/ii0gOIOFYFx0/qhKhdDO5qR2EzwxEPqLz9iKn747ut0fVAYXL2PmhMceTfotI7
         btoxl2m5gkDz6u1kUYSJbmwOIZTNL1F5Lnn0HoVSBybSy93083PrcfQqNLL57wHP/ezn
         vNeOY3BR61uUEvbHY/KybBC+ky2lnfpfHqILMtK2dULpUEoXn0dP94GZFsbRkvBbvS0R
         4Eew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776123050; x=1776727850;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=ol457atEpm5Xcby5ghhD7ijdgl1yV7Kpesm+Zy2PBps=;
        b=L6p8tAm41CYGsFc+W7fXV1hRuI4nKvIeo9Xk02UTz9/s74lB8UfHpKLqHCOXaTyCaR
         e2OKO+EfhX7QNi12miHcOl0DeBYJWVf/l24mNBrr5dqOkH7sAB9FKjYv+7uhJPj7zmt4
         RTszocQEDKTXMdMZpyXSHPrSKo8CJVmuNXkalWnp35iTrZjpmdBpXCIVfx2rksypWNR8
         MTt3GFmUUN2InpyeXiTHwgQ5KojfDkglSpX7dBxyy09UI4GyQDnVY3oVQsi452lOLCsg
         2dlQNdTzB7DdWmaGld31hvRVQCLI4Jd8rEClsrp2itt0Yqe28yHRzAc32vmY1XOXz97a
         3+FA==
X-Gm-Message-State: AOJu0Yzddmw1JmtT0uny+fc5okICi6DnIDb5+mZpUFJ6D9+B4KmkBiSN
	8wNEfGJtlCAAoRjw4IvwxdHxgFDZIXAMZxSyNgCJxGQt+eRzRHo+wwucxeXbPhymt7ojrJI9L59
	DKhY3KCR6PNlXi7EoZcNWtiDQqbpsWqk=
X-Gm-Gg: AeBDieu1BXmWtg16mQO9iSumdJBXPJOWw25HbWzYQi7afwJZsmf7gMacDonBkPYZ1s/
	X6Ggko5UZ3iVLcSjAutOWc4Fzv6CkkvJoouuwzukh5BaE9EYVoxSuFodr5OeqXE81a9cYbCLPD5
	j7VlBof8Ie3pSOB5eEj3pnV0Jgfu0gMMLPyFBdJu7ReSTipq36juabLnzu4hBAwDTf+6gw35N1V
	rtK2GnQsUrpwfwl9ybI+KPPSyrU2DYXQwBEd7JrHLicOnWBVUKGY452d/oiIDInWgykqsgSFD+p
	kyfrjg5Hf7UfTAoxi3jJ8+UaR4Gse+fMJ/irWGiy3g==
X-Received: by 2002:a05:690c:e086:b0:7b0:4bc1:d71c with SMTP id
 00721157ae682-7b04bc1e064mr128957327b3.40.1776123049606; Mon, 13 Apr 2026
 16:30:49 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260408095219.26350-1-academic1mathura@gmail.com>
 <CANaxB-yLxYS43+uJ8Ag7+O9mieqoq6UHd+sXaSOTSDbJ3efCTA@mail.gmail.com> <CA+QNo220nhDmyazh=JQi0OEfhsGAc7az+GRkM=G5KdZj4+SyNg@mail.gmail.com>
In-Reply-To: <CA+QNo220nhDmyazh=JQi0OEfhsGAc7az+GRkM=G5KdZj4+SyNg@mail.gmail.com>
From: Mathura <academic1mathura@gmail.com>
Date: Tue, 14 Apr 2026 05:00:36 +0530
X-Gm-Features: AQROBzD5yelmzUUqG4Nbo5pJP7K2y5JlhbUjMIE1xvL5YlhbZAk22Q8R0G6MvNg
Message-ID: <CA+QNo21xqr2+8uHe6FXPgo0213unvDEDFS3Yp5kZw0uU-ZLObQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Add new system call for non-destructive peek and
 inspection to posix ipc mqueue
To: Andrei Vagin <avagin@gmail.com>
Cc: criu@lists.linux.dev, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	rstoyanov@fedoraproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Andrei

Thanks for reviewing and time,
I saw the code what you pointing to, here is current constraint what I see-

 1) "Kernel will figure out dilemma"- current implementation is seems
to be highly tied with System V MSG semantic, If we try to add logic
to handle Posix queue as well, then I think we need to mix posix queue
and current system V path, its create cross subsystem coupling,we need
to detect is msqid input passed in arg of msgrcv() is file descriptor
for posix queue or integer id of kernel object for system V (As we all
know posix queue is implemented on virtual file system), then route to
SysV path or POSIX path.We require  extra lookup attempts and
ambiguous failure modes.
Both are integers so in extremely rare cases ,it may overlap then, We
may end-up copying unrelated data to user_space

2) Readability issue- we need to think  about many things before
merging both, like Wakeup semantic,data structure, priority and FIFO
handling for posix msg.

3) Backward compatibility risk- changing behavior of msgrcv() to
accept FDs behave differently based on detection, Could break existing
programs and introduce silent misbehavior.

4) Non-Trivial to extend existing one- from given below snippet, it
seem pretty much clear that no input to size of user_space struct
taken, "msgsz" used for buffer or how many byte actually going to
copy, if we just add new member in struct as input in case we required
,it may cause compatibility issue with different arch and 32 bit or 64
bit struct layout handling be tricky without the size of struct.

SYSCALL_DEFINE5(msgrcv, int, msqid, struct msgbuf __user *, msgp,
size_t, msgsz, long, msgtyp, int, msgflg)
 {
  return ksys_msgrcv(msqid, msgp, msgsz, msgtyp, msgflg);
}

and static long do_msgrcv(int msqid, void __user *buf, size_t bufsz,
long msgtyp, int msgflg,
      long (*msg_handler)(void __user *, struct msg_msg *, size_t)){}


Thanks,
Mathura


On Tue, 14 Apr 2026 at 04:53, Mathura <academic1mathura@gmail.com> wrote:
>
> Hi, Andrei
>
> Thanks for reviewing and time,
> I saw the code what you pointing to, here is current constraint what I se=
e-
>
>  1) "Kernel will figure out dilemma"- current implementation is seems to =
be highly tied with System V MSG semantic, If we try to add logic to handle=
 Posix queue as well, then I think we need to mix posix queue and current s=
ystem V path, its create cross subsystem coupling,we need to detect is msqi=
d input passed in arg of msgrcv() is file descriptor for posix queue or int=
eger id of kernel object for system V (As we all know posix queue is implem=
ented on virtual file system), then route to SysV path or POSIX path.We req=
uire  extra lookup attempts and ambiguous failure modes.
> Both are integers so in extremely rare cases ,it may overlap then, We may=
 end-up copying unrelated data to user_space
>
> 2) Readability issue- we need to think  about many things before merging =
both, like Wakeup semantic,data structure, priority and FIFO handling for p=
osix msg.
>
> 3) Backward compatibility risk- changing behavior of msgrcv() to accept F=
Ds behave differently based on detection, Could break existing programs and=
 introduce silent misbehavior.
>
> 4) Non-Trivial to extend existing one- from given below snippet, it seem =
pretty much clear that no input to size of user_space struct  taken, "msgsz=
" used for buffer or how many byte actually going to copy, if we just add n=
ew member in struct as input in case we required ,it may cause compatibilit=
y issue with different arch and 32 bit or 64 bit struct layout handling be =
tricky without the size of struct.
>
> SYSCALL_DEFINE5(msgrcv, int, msqid, struct msgbuf __user *, msgp, size_t,=
 msgsz, long, msgtyp, int, msgflg)
>  {
>   return ksys_msgrcv(msqid, msgp, msgsz, msgtyp, msgflg);
> }
>
> and static long do_msgrcv(int msqid, void __user *buf, size_t bufsz, long=
 msgtyp, int msgflg,
>       long (*msg_handler)(void __user *, struct msg_msg *, size_t)){}
>
> Thanks,
> Mathura
>
>
> On Mon, 13 Apr 2026 at 22:06, Andrei Vagin <avagin@gmail.com> wrote:
>>
>> On Wed, Apr 8, 2026 at 2:53=E2=80=AFAM Mathura_Kumar <academic1mathura@g=
mail.com> wrote:
>> >
>> >
>> > Patch series overview:
>> >
>> >   1. Add New system call do_mq_timedreceive2() and handler implementat=
ion
>> >   2. Add system call number in all most common arch.
>> >   3. Prepared Documentation and test
>> >   4. Add entry in performance tools all most common file
>> >   5. Add bitmask flag and user struct size as input for extensibility
>>
>> Could you please explain why MSG_COPY can't be used to implement C/R?
>> It was introduced by 4a674f34ba04a ("ipc: introduce message queue copy f=
eature")
>>
>> >
>> > change since v2:
>> >  - bitmask flag is added and check for valid operation
>> >  - userspace struct argument size is added for extensibility
>> >  - new test is added
>> >  - documentation is updated approximately
>> >  - increased the total system call count in performance tool as well
>> >  - v2 Link: https://lore.kernel.org/linux-arch/20260320052340.6696-1-a=
cademic1mathura@gmail.com/T/#t
>> >
>> >
>> >   Thanks for reviewing.
>> >
>> >
>> >  Documentation/userspace-api/index.rst         |   1 +
>> >  Documentation/userspace-api/ipc.rst           | 228 +++++
>> >  arch/alpha/kernel/syscalls/syscall.tbl        |   1 +
>> >  arch/arm/tools/syscall.tbl                    |   1 +
>> >  arch/arm64/tools/syscall_32.tbl               |   1 +
>> >  arch/m68k/kernel/syscalls/syscall.tbl         |   1 +
>> >  arch/microblaze/kernel/syscalls/syscall.tbl   |   1 +
>> >  arch/mips/kernel/syscalls/syscall_n32.tbl     |   1 +
>> >  arch/mips/kernel/syscalls/syscall_n64.tbl     |   1 +
>> >  arch/mips/kernel/syscalls/syscall_o32.tbl     |   1 +
>> >  arch/parisc/kernel/syscalls/syscall.tbl       |   1 +
>> >  arch/powerpc/kernel/syscalls/syscall.tbl      |   1 +
>> >  arch/s390/kernel/syscalls/syscall.tbl         |   1 +
>> >  arch/sh/kernel/syscalls/syscall.tbl           |   1 +
>> >  arch/sparc/kernel/syscalls/syscall.tbl        |   1 +
>> >  arch/x86/entry/syscalls/syscall_32.tbl        |   1 +
>> >  arch/x86/entry/syscalls/syscall_64.tbl        |   1 +
>> >  arch/xtensa/kernel/syscalls/syscall.tbl       |   1 +
>> >  include/linux/compat.h                        |   6 +-
>> >  include/linux/syscalls.h                      |   6 +
>> >  include/uapi/asm-generic/unistd.h             |   7 +-
>> >  include/uapi/linux/mqueue.h                   |  14 +-
>> >  ipc/mqueue.c                                  | 211 ++++-
>> >  ipc/msg.c                                     |   2 +-
>> >  ipc/msgutil.c                                 |  48 +-
>> >  ipc/util.h                                    |   3 +-
>> >  kernel/sys_ni.c                               |   3 +
>> >  scripts/syscall.tbl                           |   1 +
>> >  tools/include/uapi/asm-generic/unistd.h       |   6 +-
>> >  .../arch/alpha/entry/syscalls/syscall.tbl     |   1 +
>> >  .../perf/arch/arm/entry/syscalls/syscall.tbl  |   1 +
>> >  .../arch/arm64/entry/syscalls/syscall_32.tbl  |   1 +
>> >  .../arch/mips/entry/syscalls/syscall_n64.tbl  |   1 +
>> >  .../arch/parisc/entry/syscalls/syscall.tbl    |   1 +
>> >  .../arch/powerpc/entry/syscalls/syscall.tbl   |   1 +
>> >  .../perf/arch/s390/entry/syscalls/syscall.tbl |   1 +
>> >  tools/perf/arch/sh/entry/syscalls/syscall.tbl |   1 +
>> >  .../arch/sparc/entry/syscalls/syscall.tbl     |   1 +
>> >  .../arch/x86/entry/syscalls/syscall_32.tbl    |   1 +
>> >  .../arch/x86/entry/syscalls/syscall_64.tbl    |   1 +
>> >  .../arch/xtensa/entry/syscalls/syscall.tbl    |   1 +
>> >  tools/scripts/syscall.tbl                     |   1 +
>> >  tools/testing/selftests/ipc/.gitignore        |   1 +
>> >  tools/testing/selftests/ipc/Makefile          |   9 +-
>> >  tools/testing/selftests/ipc/mq_peek.c         | 813 +++++++++++++++++=
+
>> >  45 files changed, 1343 insertions(+), 45 deletions(-)
>> >  create mode 100644 Documentation/userspace-api/ipc.rst
>> >  create mode 100644 tools/testing/selftests/ipc/mq_peek.c
>> >
>> > --
>> > 2.43.0
>> >
