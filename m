Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F11140D56B
	for <criu@lists.linux.dev>; Sun, 21 Jun 2026 08:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.224.52
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782029555; cv=pass; b=rVH44JP/9f7fyWfj6DEaVQc2BKuOGKqbBYJYLt2fR5sh/jFLlgAXNBxEbaclj35Urql+ihzRfyMFdH7TgovPpdIvEc3JjIi9WxisWmyAQvDKUBrju1oFuafXv7gODNKY4OH/jCeDDtgv099GQNooy9LD9JtIddbJ4SnK81B31Ko=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782029555; c=relaxed/simple;
	bh=igLte237+Ssi4BvGW2XVpkZx2/A9PW7ar2GYdFAQGaU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=sWxlD1W9dUfgLnU/RHnARbJ4xxu73wEF3tmcTChVJHqSu1E5tfC76COvQgO3J/iLACxP7U8Lj2DnHLnoRn/+WTV1tdahubX3PqS/UelNw/IwQtxjFB4rNDT5ojuQQcuMG9RJbwkRnRUmxtxXVuaoXl0VzJflkYkMuwig7o40LPY=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=h9D8nL95; arc=pass smtp.client-ip=74.125.224.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="h9D8nL95"
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-660512d80b4so4019280d50.1
        for <criu@lists.linux.dev>; Sun, 21 Jun 2026 01:12:32 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782029551; cv=none;
        d=google.com; s=arc-20240605;
        b=K8xEjGuMhlb2LjzMxKo8oD7cEcaaKmDIQ9qNVZ+hGlvNna3FYpIMoath/jwJtAlOcd
         ozOBfhBsVVPJueoDNWIX200tZmGNK16T8HZrFat8No94ZZb1g3llhYK7GuhAJwKuHbKp
         1uRDhVTR3/12p9zCdgKuxgcNzeiN42Hfzk3UnAm3PrJUk9QVpHH/jdzaJsdIO0+7n8Hm
         stx6nLZxuJNLjI6aLS1EdE+bEcPg3YM0pcnaOX/WqT5iZLxYbttMpBe4Uk47z/8PT5uR
         kBG2VWJu4/FSfwSL5jgfPXz7m2/KnP4sUQ8eOA5m51mcd+3zsLme8vYMhWwOy/ga3cax
         5X6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hCS7XFs6vxmVAD7YFNkWTgOEGp1ouP0i7TKwozOpBAU=;
        fh=AHFP1vtyJUc/woAiOy52gmo0yuLJbnO2cYGj8zBgblc=;
        b=SBL01/I5AmOtMjbDPMPSl0pN88bGO+yS/8ZTpRKe0Ic2g5GWpQBcAyoeHuoiH/ZOIU
         TnlW5QJxBsLgLG/wtFK4FJKLiAjn16Q2FX41vuO7x8z0AMnP7NpVsMkgixCYz10hFtml
         B9aUJSlKjNjOCCMfeGTnpcAj6xTOheLjgNwLBOJnSyncq0n2Ei8if+g7P/VBZuvWeLQF
         d0WoCCw/0XDnX8eRVS0DNo3eIb6f9/h/7bAoVxdFDUyaW3nQoV3rOlCWrkZdaeSYgu48
         h8fIoopuX3XYuUhm1JEA8zWCu0wqngrQzbffGeS6dfN3iPv3rvOcvyECkO03qRJVkNnK
         bl9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1782029551; x=1782634351; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=hCS7XFs6vxmVAD7YFNkWTgOEGp1ouP0i7TKwozOpBAU=;
        b=h9D8nL95rSrw/cIuixQGIvjsPqHc2YRQL3gFj2q6LH2JWEsVlujNNwH2D7L0mREQ7b
         GLzOsP9m+1JwBv2RcXcxXNuR7kkIfil55NKzRk5zBOcftSHM8IE4ixMxVqRATgckKFGc
         nhjV/qFwI2d2a0zBcWZcRhi/n2CyI/cGlYf8/bgMIl7WvzSN9lTPe0IIYCDfGHI/eKSr
         ztlcqt9dulbslXygNslW+5P9uxb4BFLzLcXo/YnkaC7VxIzcvinW2tWv3uM2di5yUD7m
         KV9kKKJi5Cqir6ypnRI6TKy+67umdcgurkplllRdj5D0/irefQQWJ3QmDwna4DJckevB
         NLMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782029551; x=1782634351;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=hCS7XFs6vxmVAD7YFNkWTgOEGp1ouP0i7TKwozOpBAU=;
        b=VSuUNLkB1db9vpxkihPnBnCRkNriI2hMCf4s2DkGgKenFPCgfUI5GGHi7N2lbuD/Jn
         7NABC/FERy2U8WRPvXvTzxILtX1B0SClw3A3Z3ZR9iYTMYWyopF70zRUxy1T1hzfcCoG
         GWDHJMDsY/9I9ipuhU7zQdF+mHNKUwIykoQlzs/PF8d59TwK67ecOQu4qmqYPcSV7kYL
         jUomF1XL8JmBaxWIsdX02bsz2XcL5+7DdyrN1x0kr1AzTgwCuj4V414RIjm4uIsmg2+O
         zOYFBZbuewSFW1yV4UKjjLZpYm3uP/f5lvWL7wIS2Oa7pNUtns5tbscFBTFFdFsvmyfq
         8KsQ==
X-Gm-Message-State: AOJu0YzLm84TtSNu1cRXfKlLP9DCXwXsA8TI3SxoTIuNxFFDFb+nxhIj
	I0Q9iV5EVtGkJrV3Y7dYTpbh+a8BZzSA579Q2eLYGpo6dMKLuOl7mY77iFdpggJqCmui46G5dLh
	wfGJBaDkL5vtmnjcAPYrcF13rSXMvRT0=
X-Gm-Gg: AfdE7ckgu6QocSSeaQskM7CIbdUHmKlIjA+v2eDvCYTSzr9ztlW8L1bFQ85jAocEsXa
	oYrSttDXK6P3NwTtSAJkqQ9Uso545Q94tQDF5jxYOCRoXoiKh6oNlpgYHD/rdosplHjvBKcm5Hj
	ssAw/roCB+bqUBQkHSbf2sE7Sk4UjMaxHANLUrdQpQQkItENwR7CKhySjedaEnZa2fljilqx8ux
	L54ZZpcGlcASW1Le55aunhxNS7leCnT/gW89GLoqHcnsmVWi6L9/gsT5XgxGbD6xdWjtUtDNId7
	QxuSpDki8c8I1EjyEMU9pTKzXo6qdX4=
X-Received: by 2002:a05:690e:1505:b0:651:bbb8:3ef3 with SMTP id
 956f58d0204a3-662feed03a1mr7354873d50.7.1782029550768; Sun, 21 Jun 2026
 01:12:30 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260620230913.390133-1-academic1mathura@gmail.com>
 <20260620230913.390133-2-academic1mathura@gmail.com> <CANaxB-zVrQ5zhGHFU7_J_hBKApE8Vg8eXhtzMnLncBarV92AxQ@mail.gmail.com>
In-Reply-To: <CANaxB-zVrQ5zhGHFU7_J_hBKApE8Vg8eXhtzMnLncBarV92AxQ@mail.gmail.com>
From: Mathura <academic1mathura@gmail.com>
Date: Sun, 21 Jun 2026 13:42:17 +0530
X-Gm-Features: AVVi8CfM0bZcvyqIw4CfCtJ9FvrMmY5IDlN147sMZ4sQys3fLxVbxJteK_E1HoU
Message-ID: <CA+QNo20zjZ=4j747_ykNU5TmW-5vXb43_knnDhYHEB9tLxt-tw@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 1/4] IPC: Added two new system call
 mq_recvmmsg() and mq_sendmmsg()
To: Andrei Vagin <avagin@gmail.com>
Cc: criu@lists.linux.dev, ptikhomirov@virtuozzo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Andrei
Thanks for clue of tab regarding formatting error,

Although it is not tabstop but related with tab, I was literally surprised
It just fixes all problems (every bit of styling inconsistency solved now)
by taking tab width size '8' and after that taking indentation in code.

For a long time I was boggling my head with the same style inconsistency.
I have tab width of 4, visually looking in code all seems properly
indented by taking
multiple of 4 then, what the hell happens after creating a patch ?
but guys, all of your configuration and environment
interpreting in different ways include git.

So, finally I would say Thanks and insist on doing a complete review
and if there are
any implementation bugs.

Please reply to me after that, I will now only submit  patches after
all is ok because it is also
creating a mess as I was not increasing the version of the patchset.

Some of the main concerns are syscall wiring end to end connected,
tree augmentation properly propagating subtree count or not, self test
on live kernel
 for 64 bit as well as 32 bit compat seem ok from my end and all tests
seem passing.

Thanks and regards.

On Sun, 21 Jun 2026 at 10:59, Andrei Vagin <avagin@gmail.com> wrote:
>
> On Sat, Jun 20, 2026 at 4:09=E2=80=AFPM Mathura_Kumar
> <academic1mathura@gmail.com> wrote:
> >
> > Implement two new POSIX message queue system calls, mq_sendmmsg() and
> > mq_recvmmsg(), analogous to the existing sendmmsg()/recvmmsg() socket
> > system calls.These allow sending and receiving or peek multiple message=
s in a
> > single syscall, reducing the overhead of repeated context switches per =
discrete
> > message.
> >
> > It contains the core implementation of both system calls as
> > part of a larger patchset.
> >
> >   int mq_sendmmsg(mqd_t mqdes, struct mq_mmsg_attrs  *attrs,
> >                 unsigned int attrs_len, unsigned long start_idx,
> >                 const struct __kernel_timespec *u_abs_timeout);
> >
> >   int mq_recvmmsg(mqd_t mqdes, struct mq_mmsg_attrs *attrs,
> >                  unsigned int attrs_len, unsigned int flags,
> >                  unsigned long start_idx, const struct __kernel_timespe=
c *u_abs_timeout);
> >
> > Implementation complete details available under
> > mq_recvmmsg.rst and mq_sendmmsg.rst
>
> Please don't forget to run ./scripts/checkpatch.pl. It reports many warni=
ngs
> for this patch. I think tabstop is set incorrectly in your editor.
>
> Here are a few links that you may consider to read:
> https://kernelnewbies.org/FirstKernelPatch
> https://docs.kernel.org/process/1.Intro.html
>
> >
> > Signed-off-by: Mathura_Kumar <academic1mathura@gmail.com>
> > ---
> >  include/linux/compat.h            |  12 +-
> >  include/linux/syscalls.h          |  10 +
> >  include/uapi/asm-generic/unistd.h |   9 +-
> >  include/uapi/linux/mqueue.h       |  27 +-
> >  ipc/mqueue.c                      | 564 ++++++++++++++++++++++++++++--
> >  ipc/msg.c                         |   2 +-
> >  ipc/msgutil.c                     |  48 ++-
> >  ipc/util.h                        |   3 +-
> >  kernel/sys_ni.c                   |   6 +
> >  9 files changed, 616 insertions(+), 65 deletions(-)
> >
> > diff --git a/include/linux/compat.h b/include/linux/compat.h
> > index 8da0a15c95f4..87ba67ae700d 100644
> > --- a/include/linux/compat.h
> > +++ b/include/linux/compat.h
> > @@ -18,10 +18,10 @@
> >  #include <linux/aio_abi.h>     /* for aio_context_t */
> >  #include <linux/uaccess.h>
> >  #include <linux/unistd.h>
> > -
> >  #include <asm/compat.h>
> >  #include <asm/siginfo.h>
> >  #include <asm/signal.h>
> > +#include <linux/mqueue.h>
> >
> >  #ifdef CONFIG_ARCH_HAS_SYSCALL_WRAPPER
> >  /*
> > @@ -428,6 +428,8 @@ struct compat_sysctl_args;
> >  struct compat_kexec_segment;
> >  struct compat_mq_attr;
> >  struct compat_msgbuf;
> > +struct compat_msg_attrs;
> > +struct compat_mq_mmsg_attrs;
> >
> >  void copy_siginfo_to_external32(struct compat_siginfo *to,
> >                 const struct kernel_siginfo *from);
> > @@ -805,8 +807,12 @@ asmlinkage long compat_sys_pwritev64v2(unsigned lo=
ng fd,
> >                 const struct iovec __user *vec,
> >                 unsigned long vlen, loff_t pos, rwf_t flags);
> >  #endif
> > -
> > -
> > +asmlinkage long compat_sys_mq_sendmmsg(mqd_t mqdes, struct compat_mq_m=
msg_attrs __user *attrs,
> > +                                                                      =
   unsigned int attrs_len, unsigned long start_index,
> > +                                                                      =
   const struct __kernel_timespec __user *abs_timeout);
> > +asmlinkage long compat_sys_mq_recvmmsg(mqd_t mqdes, struct compat_mq_m=
msg_attrs __user *attrs,
> > +                                                                      =
   unsigned int attrs_len, unsigned int flags, unsigned long start_index,
> > +                                                                      =
   const struct __kernel_timespec __user *abs_timeout);
> >  /*
> >   * Deprecated system calls which are still defined in
> >   * include/uapi/asm-generic/unistd.h and wanted by >=3D 1 arch
> > diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
> > index 4fb7291f54b6..98979e26de55 100644
> > --- a/include/linux/syscalls.h
> > +++ b/include/linux/syscalls.h
> > @@ -9,6 +9,7 @@
> >  #ifndef _LINUX_SYSCALLS_H
> >  #define _LINUX_SYSCALLS_H
> >
> > +#include "linux/mqueue.h"
> >  struct __aio_sigset;
> >  struct epoll_event;
> >  struct iattr;
> > @@ -79,6 +80,8 @@ struct mnt_id_req;
> >  struct ns_id_req;
> >  struct xattr_args;
> >  struct file_attr;
> > +struct mq_msg_attrs;
> > +struct mq_mmsg_attrs;
> >
> >  #include <linux/types.h>
> >  #include <linux/aio_abi.h>
> > @@ -93,6 +96,7 @@ struct file_attr;
> >  #include <linux/key.h>
> >  #include <linux/personality.h>
> >  #include <trace/syscall.h>
> > +#include <linux/mqueue.h>
> >
> >  #ifdef CONFIG_ARCH_HAS_SYSCALL_WRAPPER
> >  /*
> > @@ -739,7 +743,13 @@ asmlinkage long sys_sysinfo(struct sysinfo __user =
*info);
> >  asmlinkage long sys_mq_open(const char __user *name, int oflag, umode_=
t mode, struct mq_attr __user *attr);
> >  asmlinkage long sys_mq_unlink(const char __user *name);
> >  asmlinkage long sys_mq_timedsend(mqd_t mqdes, const char __user *msg_p=
tr, size_t msg_len, unsigned int msg_prio, const struct __kernel_timespec _=
_user *abs_timeout);
> > +asmlinkage long sys_mq_sendmmsg(mqd_t mqdes, struct mq_mmsg_attrs __us=
er *attrs,
> > +                                                          unsigned int=
 attrs_len, unsigned long start_index,
> > +                                                          const struct=
 __kernel_timespec __user *abs_timeout);
> >  asmlinkage long sys_mq_timedreceive(mqd_t mqdes, char __user *msg_ptr,=
 size_t msg_len, unsigned int __user *msg_prio, const struct __kernel_times=
pec __user *abs_timeout);
> > +asmlinkage long sys_mq_recvmmsg(mqd_t mqdes, struct mq_mmsg_attrs __us=
er *attrs,
> > +                                                          unsigned int=
 attrs_len, unsigned int flags, unsigned long start_index,
> > +                                                          const struct=
 __kernel_timespec __user *abs_timeout);
> >  asmlinkage long sys_mq_notify(mqd_t mqdes, const struct sigevent __use=
r *notification);
> >  asmlinkage long sys_mq_getsetattr(mqd_t mqdes, const struct mq_attr __=
user *mqstat, struct mq_attr __user *omqstat);
> >  asmlinkage long sys_mq_timedreceive_time32(mqd_t mqdes,
> > diff --git a/include/uapi/asm-generic/unistd.h b/include/uapi/asm-gener=
ic/unistd.h
> > index a627acc8fb5f..1d06486d3aa5 100644
> > --- a/include/uapi/asm-generic/unistd.h
> > +++ b/include/uapi/asm-generic/unistd.h
> > @@ -863,9 +863,14 @@ __SYSCALL(__NR_listns, sys_listns)
> >  #define __NR_rseq_slice_yield 471
> >  __SYSCALL(__NR_rseq_slice_yield, sys_rseq_slice_yield)
> >
> > -#undef __NR_syscalls
> > -#define __NR_syscalls 472
> > +#define __NR_mq_recvmmsg 472
> > +__SC_COMP(__NR_mq_recvmmsg, sys_mq_recvmmsg, compat_sys_mq_recvmmsg)
> > +
> > +#define __NR_mq_sendmmsg 473
> > +__SC_COMP(__NR_mq_sendmmsg, sys_mq_sendmmsg, compat_sys_mq_sendmmsg)
> >
> > +#undef __NR_syscalls
> > +#define __NR_syscalls 474
> >  /*
> >   * 32 bit systems traditionally used different
> >   * syscalls for off_t and loff_t arguments, while
> > diff --git a/include/uapi/linux/mqueue.h b/include/uapi/linux/mqueue.h
> > index b516b66840ad..836bb77a6758 100644
> > --- a/include/uapi/linux/mqueue.h
> > +++ b/include/uapi/linux/mqueue.h
> > @@ -18,8 +18,9 @@
> >
> >  #ifndef _LINUX_MQUEUE_H
> >  #define _LINUX_MQUEUE_H
> > -
> > +#include <linux/uio.h>
> >  #include <linux/types.h>
> > +#include <asm/compat.h>
> >
> >  #define MQ_PRIO_MAX    32768
> >  /* per-uid limit of kernel memory used by mqueue, in bytes */
> > @@ -33,6 +34,30 @@ struct mq_attr {
> >         __kernel_long_t __reserved[4];  /* ignored for input, zeroed fo=
r output */
> >  };
> >
> > +struct mq_msg_attrs {
> > +       __kernel_size_t msg_len;
> > +       unsigned int __user *msg_prio;
> > +       void __user *msg_ptr;
> > +};
> > +
> > +struct mq_mmsg_attrs {
> > +       struct iovec __user *msg_attrs_vec;
> > +       __kernel_size_t vlen;
> > +       int __user  *ret;
> > +};
> > +
> > +struct compat_msg_attrs {
> > +       compat_size_t msg_len;
> > +       compat_uptr_t __user msg_prio;
> > +       compat_uptr_t __user msg_ptr;
> > +};
> > +
> > +struct compat_mq_mmsg_attrs {
> > +       compat_uptr_t __user msg_attrs_vec;
> > +       compat_size_t vlen;
> > +       compat_uptr_t __user ret;
> > +};
> > +
> >  /*
> >   * SIGEV_THREAD implementation:
> >   * SIGEV_THREAD must be implemented in user space. If SIGEV_THREAD is =
passed
> > diff --git a/ipc/mqueue.c b/ipc/mqueue.c
> > index 4798b375972b..c568c013a5ad 100644
> > --- a/ipc/mqueue.c
> > +++ b/ipc/mqueue.c
> > @@ -38,8 +38,10 @@
> >  #include <linux/sched/wake_q.h>
> >  #include <linux/sched/signal.h>
> >  #include <linux/sched/user.h>
> > -
> > +#include <linux/uio.h>
> > +#include <linux/uaccess.h>
> >  #include <net/sock.h>
> > +#include <linux/rbtree_augmented.h>
> >  #include "util.h"
> >
> >  struct mqueue_fs_context {
> > @@ -54,6 +56,10 @@ struct mqueue_fs_context {
> >  #define SEND           0
> >  #define RECV           1
> >
> > +#define MQ_PEEK     0x02
> > +#define MQ_RECV     0x04
> > +#define MQ_VALID_FLAGS (MQ_PEEK | MQ_RECV)
> > +
> >  #define STATE_NONE     0
> >  #define STATE_READY    1
> >
> > @@ -61,6 +67,8 @@ struct posix_msg_tree_node {
> >         struct rb_node          rb_node;
> >         struct list_head        msg_list;
> >         int                     priority;
> > +       unsigned int msg_count; /* Total messages at exactly this prior=
ity */
> > +       unsigned int subtree_msg_count; /* sum of messages in this node=
 and all descendants */
> >  };
> >
> >  /*
> > @@ -186,7 +194,41 @@ static struct ipc_namespace *get_ns_from_inode(str=
uct inode *inode)
> >         return ns;
> >  }
> >
> > -/* Auxiliary functions to manipulate messages' list */
> > +static inline unsigned int get_subtree_count(struct rb_node *node)
> > +{
> > +       if (!node)
> > +               return 0;
> > +       return rb_entry(node, struct posix_msg_tree_node, rb_node)->sub=
tree_msg_count;
> > +}
> > +
> > +static void msg_tree_propagate_subtree_msg_count(struct rb_node *node,=
 struct rb_node *stop)
> > +{
> > +       while (node !=3D stop) {
> > +               struct posix_msg_tree_node *leaf =3D rb_entry(node, str=
uct posix_msg_tree_node, rb_node);
> > +               unsigned int new_count =3D leaf->msg_count +
> > +                                        get_subtree_count(node->rb_lef=
t) +
> > +                                        get_subtree_count(node->rb_rig=
ht);
> > +               if (leaf->subtree_msg_count =3D=3D new_count)
> > +                       break;
> > +               leaf->subtree_msg_count =3D new_count;
> > +               node =3D rb_parent(node);
> > +       }
> > +}
> > +
> > +static void msg_tree_copy_subtree_msg_count(struct rb_node *old, struc=
t rb_node *new)
> > +{
> > +       struct posix_msg_tree_node *old_leaf =3D rb_entry(old, struct p=
osix_msg_tree_node, rb_node);
> > +       struct posix_msg_tree_node *new_leaf =3D rb_entry(new, struct p=
osix_msg_tree_node, rb_node);
> > +
> > +       new_leaf->subtree_msg_count =3D old_leaf->subtree_msg_count;
> > +}
> > +
> > +static const struct rb_augment_callbacks msg_tree_callbacks =3D {
> > +       .propagate =3D msg_tree_propagate_subtree_msg_count,
> > +       .copy =3D msg_tree_copy_subtree_msg_count,
> > +       .rotate =3D msg_tree_propagate_subtree_msg_count,
> > +};
> > +
> >  static int msg_insert(struct msg_msg *msg, struct mqueue_inode_info *i=
nfo)
> >  {
> >         struct rb_node **p, *parent =3D NULL;
> > @@ -216,13 +258,19 @@ static int msg_insert(struct msg_msg *msg, struct=
 mqueue_inode_info *info)
> >                 INIT_LIST_HEAD(&leaf->msg_list);
> >         }
> >         leaf->priority =3D msg->m_type;
> > +       leaf->msg_count =3D 1;
> > +       leaf->subtree_msg_count =3D 1;
> >
> >         if (rightmost)
> >                 info->msg_tree_rightmost =3D &leaf->rb_node;
> >
> >         rb_link_node(&leaf->rb_node, parent, p);
> > -       rb_insert_color(&leaf->rb_node, &info->msg_tree);
> > +       rb_insert_augmented(&leaf->rb_node, &info->msg_tree, &msg_tree_=
callbacks);
> > +       goto common_insert;
> >  insert_msg:
> > +       leaf->msg_count++;
> > +       msg_tree_propagate_subtree_msg_count(&leaf->rb_node, NULL);
> > +common_insert:
> >         info->attr.mq_curmsgs++;
> >         info->qsize +=3D msg->m_ts;
> >         list_add_tail(&msg->m_list, &leaf->msg_list);
> > @@ -236,8 +284,7 @@ static inline void msg_tree_erase(struct posix_msg_=
tree_node *leaf,
> >
> >         if (info->msg_tree_rightmost =3D=3D node)
> >                 info->msg_tree_rightmost =3D rb_prev(node);
> > -
> > -       rb_erase(node, &info->msg_tree);
> > +       rb_erase_augmented(node, &info->msg_tree, &msg_tree_callbacks);
> >         if (info->node_cache)
> >                 kfree(leaf);
> >         else
> > @@ -277,8 +324,11 @@ static inline struct msg_msg *msg_get(struct mqueu=
e_inode_info *info)
> >                 msg =3D list_first_entry(&leaf->msg_list,
> >                                        struct msg_msg, m_list);
> >                 list_del(&msg->m_list);
> > +               leaf->msg_count--;
> >                 if (list_empty(&leaf->msg_list)) {
> >                         msg_tree_erase(leaf, info);
> > +               } else {
> > +                       msg_tree_propagate_subtree_msg_count(&leaf->rb_=
node, NULL);
> >                 }
> >         }
> >         info->attr.mq_curmsgs--;
> > @@ -765,7 +815,6 @@ static struct ext_wait_queue *wq_get_first_waiter(
> >         return list_entry(ptr, struct ext_wait_queue, list);
> >  }
> >
> > -
> >  static inline void set_cookie(struct sk_buff *skb, char code)
> >  {
> >         ((char *)skb->data)[NOTIFY_COOKIE_LEN-1] =3D code;
> > @@ -1034,28 +1083,22 @@ static inline void pipelined_receive(struct wak=
e_q_head *wake_q,
> >         __pipelined_op(wake_q, info, sender);
> >  }
> >
> > -static int do_mq_timedsend(mqd_t mqdes, const char __user *u_msg_ptr,
> > -               size_t msg_len, unsigned int msg_prio,
> > -               struct timespec64 *ts)
> > +static ssize_t do_mq_sendmsg(mqd_t mqdes, const char __user *u_msg_ptr=
,
> > +                                               size_t msg_len, unsigne=
d int msg_prio,
> > +                                               const struct timespec64=
 *ts, ktime_t *timeout)
> >  {
> >         struct inode *inode;
> >         struct ext_wait_queue wait;
> >         struct ext_wait_queue *receiver;
> >         struct msg_msg *msg_ptr;
> >         struct mqueue_inode_info *info;
> > -       ktime_t expires, *timeout =3D NULL;
> >         struct posix_msg_tree_node *new_leaf =3D NULL;
> > -       int ret =3D 0;
> > +       ssize_t ret =3D 0;
> >         DEFINE_WAKE_Q(wake_q);
> >
> >         if (unlikely(msg_prio >=3D (unsigned long) MQ_PRIO_MAX))
> >                 return -EINVAL;
> >
> > -       if (ts) {
> > -               expires =3D timespec64_to_ktime(*ts);
> > -               timeout =3D &expires;
> > -       }
> > -
> >         audit_mq_sendrecv(mqdes, msg_len, msg_prio, ts);
> >
> >         CLASS(fd, f)(mqdes);
> > @@ -1139,23 +1182,31 @@ static int do_mq_timedsend(mqd_t mqdes, const c=
har __user *u_msg_ptr,
> >         return ret;
> >  }
> >
> > -static int do_mq_timedreceive(mqd_t mqdes, char __user *u_msg_ptr,
> > -               size_t msg_len, unsigned int __user *u_msg_prio,
> > -               struct timespec64 *ts)
> > +static ssize_t do_mq_timedsend(mqd_t mqdes, const char __user *u_msg_p=
tr,
> > +                                                 size_t msg_len, unsig=
ned int msg_prio,
> > +                                                 struct timespec64 *ts=
)
> >  {
> > -       ssize_t ret;
> > -       struct msg_msg *msg_ptr;
> > -       struct inode *inode;
> > -       struct mqueue_inode_info *info;
> > -       struct ext_wait_queue wait;
> >         ktime_t expires, *timeout =3D NULL;
> > -       struct posix_msg_tree_node *new_leaf =3D NULL;
> >
> >         if (ts) {
> >                 expires =3D timespec64_to_ktime(*ts);
> >                 timeout =3D &expires;
> >         }
> >
> > +       return do_mq_sendmsg(mqdes, u_msg_ptr, msg_len, msg_prio, ts, t=
imeout);
> > +}
> > +
> > +static ssize_t do_mq_recvmsg(mqd_t mqdes, char __user *u_msg_ptr, size=
_t msg_len,
> > +                                               unsigned int __user *u_=
msg_prio, const struct timespec64 *ts,
> > +                                               ktime_t *timeout)
> > +{
> > +       ssize_t ret;
> > +       struct msg_msg *msg_ptr;
> > +       struct inode *inode;
> > +       struct mqueue_inode_info *info;
> > +       struct ext_wait_queue wait;
> > +       struct posix_msg_tree_node *new_leaf =3D NULL;
> > +
> >         audit_mq_sendrecv(mqdes, msg_len, 0, ts);
> >
> >         CLASS(fd, f)(mqdes);
> > @@ -1230,13 +1281,364 @@ static int do_mq_timedreceive(mqd_t mqdes, cha=
r __user *u_msg_ptr,
> >         return ret;
> >  }
> >
> > +static ssize_t do_mq_timedreceive(mqd_t mqdes, char __user *u_msg_ptr,=
 size_t msg_len,
> > +                                                        unsigned int _=
_user *u_msg_prio, struct timespec64 *ts)
> > +{
> > +       ktime_t expires, *timeout =3D NULL;
> > +
> > +       if (ts) {
> > +               expires =3D timespec64_to_ktime(*ts);
> > +               timeout =3D &expires;
> > +       }
> > +
> > +       return do_mq_recvmsg(mqdes, u_msg_ptr, msg_len, u_msg_prio, ts,=
 timeout);
> > +}
> > +
> > +static struct msg_msg *mq_peek_index(struct mqueue_inode_info *info, u=
nsigned long index)
> > +{
> > +       struct rb_node *node;
> > +       struct posix_msg_tree_node *leaf;
> > +       struct msg_msg *msg;
> > +       unsigned int right_count;
> > +       unsigned int offset;
> > +       unsigned int i =3D 0;
> > +
> > +       node =3D info->msg_tree.rb_node;
> > +       while (node) {
> > +               leaf =3D rb_entry(node, struct posix_msg_tree_node, rb_=
node);
> > +               right_count =3D get_subtree_count(node->rb_right);
> > +
> > +               if (index < right_count) {
> > +                       node =3D node->rb_right;
> > +               } else if (index < (right_count + leaf->msg_count)) {
> > +                       /* Target is at this priority level */
> > +                       offset =3D index - right_count;
> > +                       list_for_each_entry(msg, &leaf->msg_list, m_lis=
t) {
> > +                               if (i =3D=3D offset)
> > +                                       return msg;
> > +                               i++;
> > +                       }
> > +                       break;
> > +               } else {
> > +                       index -=3D (right_count + leaf->msg_count);
> > +                       node =3D node->rb_left;
> > +               }
> > +       }
> > +
> > +       return NULL;
> > +}
> > +
> > +static ssize_t do_mq_recvmsg2(mqd_t mqdes, struct mq_msg_attrs *args, =
unsigned int flags,
> > +                                                unsigned long index, c=
onst struct timespec64 *ts,
> > +                                                ktime_t *timeout)
> > +{
> > +       ssize_t ret;
> > +       struct msg_msg *msg_ptr, *k_msg_buffer;
> > +       long k_m_type;
> > +       size_t k_m_ts;
> > +       struct inode *inode;
> > +       struct mqueue_inode_info *info;
> > +
> > +       if (flags & MQ_PEEK) {
> > +               audit_mq_sendrecv(mqdes, args->msg_len, 0, ts);
> > +
> > +               CLASS(fd, f)(mqdes);
> > +               if (fd_empty(f))
> > +                       return -EBADF;
> > +
> > +               inode =3D file_inode(fd_file(f));
> > +               if (unlikely(fd_file(f)->f_op !=3D &mqueue_file_operati=
ons))
> > +                       return -EBADF;
> > +
> > +               info =3D MQUEUE_I(inode);
> > +               audit_file(fd_file(f));
> > +               if (unlikely(!(fd_file(f)->f_mode & FMODE_READ)))
> > +                       return -EBADF;
> > +
> > +               if (unlikely(args->msg_len < info->attr.mq_msgsize))
> > +                       return -EMSGSIZE;
> > +
> > +               if (index >=3D (unsigned long)info->attr.mq_maxmsg)
> > +                       return -EINVAL;
> > +
> > +               spin_lock(&info->lock);
> > +
> > +               if (info->attr.mq_curmsgs =3D=3D 0) {
> > +                       spin_unlock(&info->lock);
> > +                       return -EAGAIN;
> > +               }
> > +               msg_ptr =3D mq_peek_index(info, index);
> > +               if (!msg_ptr) {
> > +                       spin_unlock(&info->lock);
> > +                       return -ENODATA;
> > +               }
> > +               k_m_type =3D msg_ptr->m_type;
> > +               k_m_ts =3D msg_ptr->m_ts;
> > +
> > +               spin_unlock(&info->lock);
> > +
> > +               k_msg_buffer =3D alloc_msg(k_m_ts);
> > +
> > +               if (!k_msg_buffer)
> > +                       return -ENOMEM;
> > +               ret =3D security_msg_msg_alloc(k_msg_buffer);
> > +               if (ret) {
> > +                       free_msg(k_msg_buffer);
> > +                       return ret;
> > +               }
> > +
> > +       /*
> > +        * Two spin locks are necessary here. We are avoiding atomic me=
mory
> > +        * allocation and premature allocation before confirming
> > +        * a message actually exists to peek and retrieving required bu=
ffer size
> > +        * when first lock was taken.
> > +        */
> > +               spin_lock(&info->lock);
> > +
> > +               msg_ptr =3D mq_peek_index(info, index);
> > +               if (!msg_ptr || msg_ptr->m_type !=3D k_m_type ||
> > +                       msg_ptr->m_ts !=3D k_m_ts) {
> > +                       spin_unlock(&info->lock);
> > +                       free_msg(k_msg_buffer);
> > +                       return -EAGAIN;
> > +               }
> > +               msg_ptr =3D copy_msg(msg_ptr, k_msg_buffer, k_m_ts);
> > +               if (IS_ERR(msg_ptr)) {
> > +                       spin_unlock(&info->lock);
> > +                       free_msg(k_msg_buffer);
> > +                       return PTR_ERR(msg_ptr);
> > +               }
> > +               spin_unlock(&info->lock);
> > +
> > +               ret =3D k_msg_buffer->m_ts;
> > +               if (args->msg_prio && put_user(k_m_type, args->msg_prio=
)) {
> > +                       free_msg(k_msg_buffer);
> > +                       return -EFAULT;
> > +               }
> > +               if (store_msg((char *)args->msg_ptr, k_msg_buffer, k_m_=
ts)) {
> > +                       free_msg(k_msg_buffer);
> > +                       return -EFAULT;
> > +               }
> > +               free_msg(k_msg_buffer);
> > +                       return ret;
> > +       }
> > +       if (flags & MQ_RECV) {
> > +               return do_mq_recvmsg(mqdes, (char *)args->msg_ptr, args=
->msg_len,
> > +                               args->msg_prio, ts, timeout);
> > +       }
> > +
> > +       return -EINVAL;
> > +}
> > +
> > +static int mq_mmsg_copy_attrs_from_user(struct mq_mmsg_attrs *attrs,
> > +                                                                      =
    const struct mq_mmsg_attrs __user *uattrs,
> > +                                                                      =
    unsigned int attrs_len)
> > +{
> > +       if (unlikely(attrs_len < sizeof(*attrs)))
> > +               return -EINVAL;
> > +       if (unlikely(attrs_len > PAGE_SIZE))
> > +               return -E2BIG;
> > +       return copy_struct_from_user(attrs, sizeof(*attrs), uattrs, att=
rs_len);
> > +}
> > +
> > +#ifdef CONFIG_COMPAT
> > +static int mq_mmsg_copy_compat_attrs(struct mq_mmsg_attrs *attrs,
> > +                                                                      =
 const struct compat_mq_mmsg_attrs __user *uattrs,
> > +                                                                      =
 unsigned int attrs_len)
> > +{
> > +       struct compat_mq_mmsg_attrs v =3D {};
> > +       int err;
> > +
> > +       if (unlikely(attrs_len < sizeof(v)))
> > +               return -EINVAL;
> > +       if (unlikely(attrs_len > PAGE_SIZE))
> > +               return -E2BIG;
> > +       err =3D copy_struct_from_user(&v, sizeof(v), uattrs, attrs_len)=
;
> > +
> > +       if (err)
> > +               return err;
> > +       attrs->msg_attrs_vec =3D (struct iovec __user *)compat_ptr((uns=
igned long)v.msg_attrs_vec);
> > +       attrs->ret =3D (int *)compat_ptr(v.ret);
> > +       attrs->vlen =3D v.vlen;
> > +       return 0;
> > +}
> > +
> > +static int mq_mmsg_copy_compat_msg_attr(struct mq_msg_attrs *attr,
> > +                                                                      =
    const struct iovec *desc_iov)
> > +{
> > +               struct compat_msg_attrs v =3D {};
> > +
> > +               if (desc_iov->iov_len !=3D sizeof(v))
> > +                       return -EINVAL;
> > +               if (copy_from_user(&v, desc_iov->iov_base, sizeof(v)))
> > +                       return -EFAULT;
> > +
> > +               attr->msg_len =3D v.msg_len;
> > +               attr->msg_prio =3D (unsigned int *)compat_ptr(v.msg_pri=
o);
> > +               attr->msg_ptr =3D compat_ptr(v.msg_ptr);
> > +               return 0;
> > +       }
> > +
> > +#endif
> > +
> > +static int mq_mmsg_copy_msg_attr(struct mq_msg_attrs *attr,
> > +                                                               const s=
truct iovec *desc_iov, bool compat)
> > +{
> > +       if (compat)
> > +               return mq_mmsg_copy_compat_msg_attr(attr, desc_iov);
> > +       if (desc_iov->iov_len !=3D sizeof(*attr))
> > +               return -EINVAL;
> > +       if (copy_from_user(attr, desc_iov->iov_base, sizeof(*attr)))
> > +               return -EFAULT;
> > +       return 0;
> > +}
> > +
> > +static inline long mq_mmsg_done_or_error(unsigned int done, int ret)
> > +{
> > +       if (ret < 0 && done)
> > +               return done;
> > +       return ret;
> > +}
> > +
> > +static ssize_t do_mq_recvmmsg(mqd_t mqdes, const struct mq_mmsg_attrs =
*attrs,
> > +                                                        unsigned int f=
lags, unsigned long start_idx,
> > +                                                        struct timespe=
c64 *ts, bool compat)
> > +{
> > +       struct iov_iter iter;
> > +       struct iovec outer_iovstack[UIO_FASTIOV], *free_iov =3D outer_i=
ovstack;
> > +       const struct iovec *msg_iov;
> > +       ktime_t batch_deadline, *timeout =3D NULL;
> > +       ssize_t ret =3D 0;
> > +       ssize_t batch_success =3D 0;
> > +       unsigned long index;
> > +       unsigned int i;
> > +
> > +       if (flags & (~MQ_VALID_FLAGS))
> > +               return -EINVAL;
> > +       if ((flags & MQ_RECV) && (flags & MQ_PEEK))
> > +               return -EINVAL;
> > +       if (start_idx > attrs->vlen)
> > +               return -EINVAL;
> > +       if (!attrs->vlen || attrs->vlen > UIO_MAXIOV)
> > +               return -EINVAL;
> > +
> > +       ret =3D __import_iovec(ITER_DEST,
> > +                            attrs->msg_attrs_vec, attrs->vlen,
> > +                            ARRAY_SIZE(outer_iovstack), &free_iov, &it=
er,
> > +                            compat);
> > +       if (ret < 0)
> > +               return ret;
> > +       msg_iov =3D iter_iov(&iter);
> > +
> > +       /* One absolute deadline for the whole batch. */
> > +       if (ts) {
> > +               batch_deadline =3D timespec64_to_ktime(*ts);
> > +               timeout =3D &batch_deadline;
> > +       }
> > +       for (i =3D start_idx; i < attrs->vlen; i++) {
> > +               struct mq_msg_attrs desc =3D {};
> > +
> > +               ret =3D mq_mmsg_copy_msg_attr(&desc, &msg_iov[i], compa=
t);
> > +               if (ret < 0)
> > +                       break;
> > +
> > +               index =3D (flags & MQ_PEEK) ? i : 0;
> > +               ret =3D do_mq_recvmsg2(mqdes, &desc, flags, index, ts, =
timeout);
> > +
> > +               if (ret < 0) {
> > +                       if (attrs->ret && put_user(ret, attrs->ret)) {
> > +                               kfree(free_iov);
> > +                               return -EFAULT;
> > +                       }
> > +                       break;
> > +               }
> > +               batch_success++;
> > +       }
> > +
> > +       if (!(batch_success !=3D attrs->vlen)) {
> > +               if (attrs->ret && put_user(0, attrs->ret)) {
> > +                       kfree(free_iov);
> > +                       return -EFAULT;
> > +                       }
> > +       }
> > +       kfree(free_iov);
> > +       return mq_mmsg_done_or_error(batch_success, ret < 0 ? ret : bat=
ch_success);
> > +}
> > +
> > +static ssize_t do_mq_sendmmsg(mqd_t mqdes, const struct mq_mmsg_attrs =
*attrs,
> > +                                                        unsigned long =
start_idx, struct timespec64 *ts,
> > +                                                        bool compat)
> > +{
> > +       struct iov_iter iter;
> > +       struct iovec outer_iovstack[UIO_FASTIOV], *free_iov =3D outer_i=
ovstack;
> > +       const struct iovec *msg_iov;
> > +       ktime_t batch_deadline, *timeout =3D NULL;
> > +       ssize_t ret =3D 0;
> > +       ssize_t batch_success =3D 0;
> > +       unsigned int i;
> > +
> > +       if (!attrs->vlen || attrs->vlen > UIO_MAXIOV || start_idx > att=
rs->vlen)
> > +               return -EINVAL;
> > +
> > +       ret =3D __import_iovec(ITER_SOURCE,
> > +                            attrs->msg_attrs_vec, attrs->vlen,
> > +                            ARRAY_SIZE(outer_iovstack), &free_iov, &it=
er,
> > +                            compat);
> > +       if (ret < 0)
> > +               return ret;
> > +       msg_iov =3D iter_iov(&iter);
> > +
> > +       if (ts) {
> > +               batch_deadline =3D timespec64_to_ktime(*ts);
> > +               timeout =3D &batch_deadline;
> > +       }
> > +       for (i =3D start_idx; i < attrs->vlen; i++) {
> > +               struct mq_msg_attrs desc =3D {};
> > +               unsigned int msg_prio =3D 0;
> > +
> > +               ret =3D mq_mmsg_copy_msg_attr(&desc, &msg_iov[i], compa=
t);
> > +               if (ret < 0)
> > +                       break;
> > +               if (!desc.msg_prio) {
> > +                       ret =3D -EINVAL;
> > +                       break;
> > +               }
> > +               if (get_user(msg_prio, desc.msg_prio)) {
> > +                       ret =3D -EFAULT;
> > +                       break;
> > +               }
> > +               ret =3D do_mq_sendmsg(mqdes, desc.msg_ptr, desc.msg_len=
,
> > +                                                  msg_prio, ts, timeou=
t);
> > +
> > +               if (ret < 0) {
> > +                       if (attrs->ret && put_user(ret, attrs->ret)) {
> > +                               kfree(free_iov);
> > +                               return -EFAULT;
> > +                       }
> > +               break;
> > +               }
> > +               batch_success++;
> > +       }
> > +
> > +       if (!(batch_success !=3D attrs->vlen)) {
> > +               if (attrs->ret && put_user(0, attrs->ret)) {
> > +                       kfree(free_iov);
> > +                       return -EFAULT;
> > +                       }
> > +       }
> > +       kfree(free_iov);
> > +       return mq_mmsg_done_or_error(batch_success, ret < 0 ? ret : bat=
ch_success);
> > +}
> > +
> >  SYSCALL_DEFINE5(mq_timedsend, mqd_t, mqdes, const char __user *, u_msg=
_ptr,
> > -               size_t, msg_len, unsigned int, msg_prio,
> > -               const struct __kernel_timespec __user *, u_abs_timeout)
> > +                          size_t, msg_len, unsigned int, msg_prio,
> > +                          const struct __kernel_timespec __user *, u_a=
bs_timeout)
> >  {
> >         struct timespec64 ts, *p =3D NULL;
> > +
> >         if (u_abs_timeout) {
> >                 int res =3D prepare_timeout(u_abs_timeout, &ts);
> > +
> >                 if (res)
> >                         return res;
> >                 p =3D &ts;
> > @@ -1244,13 +1646,36 @@ SYSCALL_DEFINE5(mq_timedsend, mqd_t, mqdes, con=
st char __user *, u_msg_ptr,
> >         return do_mq_timedsend(mqdes, u_msg_ptr, msg_len, msg_prio, p);
> >  }
> >
> > +SYSCALL_DEFINE5(mq_sendmmsg, mqd_t, mqdes, struct mq_mmsg_attrs __user=
 *, attrs,
> > +                          unsigned int, attrs_len, unsigned long, star=
t_idx,
> > +                          const struct __kernel_timespec __user *, u_a=
bs_timeout)
> > +{
> > +       struct mq_mmsg_attrs kattrs =3D {};
> > +       struct timespec64 ts, *p =3D NULL;
> > +       int ret;
> > +
> > +       ret =3D mq_mmsg_copy_attrs_from_user(&kattrs, attrs, attrs_len)=
;
> > +       if (ret)
> > +               return ret;
> > +       if (u_abs_timeout) {
> > +               int res =3D prepare_timeout(u_abs_timeout, &ts);
> > +
> > +               if (res)
> > +                       return res;
> > +               p =3D &ts;
> > +       }
> > +       return do_mq_sendmmsg(mqdes, &kattrs, start_idx, p, false);
> > +}
> > +
> >  SYSCALL_DEFINE5(mq_timedreceive, mqd_t, mqdes, char __user *, u_msg_pt=
r,
> > -               size_t, msg_len, unsigned int __user *, u_msg_prio,
> > -               const struct __kernel_timespec __user *, u_abs_timeout)
> > +                          size_t, msg_len, unsigned int __user *, u_ms=
g_prio,
> > +                          const struct __kernel_timespec __user *, u_a=
bs_timeout)
> >  {
> >         struct timespec64 ts, *p =3D NULL;
> > +
> >         if (u_abs_timeout) {
> >                 int res =3D prepare_timeout(u_abs_timeout, &ts);
> > +
> >                 if (res)
> >                         return res;
> >                 p =3D &ts;
> > @@ -1258,6 +1683,26 @@ SYSCALL_DEFINE5(mq_timedreceive, mqd_t, mqdes, c=
har __user *, u_msg_ptr,
> >         return do_mq_timedreceive(mqdes, u_msg_ptr, msg_len, u_msg_prio=
, p);
> >  }
> >
> > +SYSCALL_DEFINE6(mq_recvmmsg, mqd_t, mqdes, struct mq_mmsg_attrs __user=
 *, attrs,
> > +                          unsigned int, attrs_len, unsigned int, flags=
, unsigned long, start_idx,
> > +                          const struct __kernel_timespec __user *, u_a=
bs_timeout)
> > +{
> > +       struct mq_mmsg_attrs kattrs =3D {};
> > +       struct timespec64 ts, *p =3D NULL;
> > +       int ret;
> > +
> > +       ret =3D mq_mmsg_copy_attrs_from_user(&kattrs, attrs, attrs_len)=
;
> > +       if (ret)
> > +               return ret;
> > +       if (u_abs_timeout) {
> > +               int res =3D prepare_timeout(u_abs_timeout, &ts);
> > +
> > +               if (res)
> > +                       return res;
> > +               p =3D &ts;
> > +       }
> > +       return do_mq_recvmmsg(mqdes, &kattrs, flags, start_idx, p, fals=
e);
> > +}
> >  /*
> >   * Notes: the case when user wants us to deregister (with NULL as poin=
ter)
> >   * and he isn't currently owner of notification, will be silently disc=
arded.
> > @@ -1460,7 +1905,7 @@ struct compat_mq_attr {
> >  };
> >
> >  static inline int get_compat_mq_attr(struct mq_attr *attr,
> > -                       const struct compat_mq_attr __user *uattr)
> > +                                                                      =
 const struct compat_mq_attr __user *uattr)
> >  {
> >         struct compat_mq_attr v;
> >
> > @@ -1476,7 +1921,7 @@ static inline int get_compat_mq_attr(struct mq_at=
tr *attr,
> >  }
> >
> >  static inline int put_compat_mq_attr(const struct mq_attr *attr,
> > -                       struct compat_mq_attr __user *uattr)
> > +                                                                      =
 struct compat_mq_attr __user *uattr)
> >  {
> >         struct compat_mq_attr v;
> >
> > @@ -1541,11 +1986,61 @@ COMPAT_SYSCALL_DEFINE3(mq_getsetattr, mqd_t, mq=
des,
> >                 return -EFAULT;
> >         return 0;
> >  }
> > +
> > +COMPAT_SYSCALL_DEFINE5(mq_sendmmsg, mqd_t, mqdes, struct compat_mq_mms=
g_attrs __user *, attrs,
> > +                                         unsigned int, attrs_len, unsi=
gned long, start_idx,
> > +                                         const struct __kernel_timespe=
c __user *, u_abs_timeout)
> > +{
> > +       struct mq_mmsg_attrs kattrs =3D {};
> > +       struct timespec64 ts, *p =3D NULL;
> > +       struct iovec msg_atrrs_vec =3D {};
> > +       int ret;
> > +
> > +       kattrs.msg_attrs_vec =3D &msg_atrrs_vec;
> > +       ret =3D mq_mmsg_copy_compat_attrs(&kattrs, attrs, attrs_len);
> > +       if (ret)
> > +               return ret;
> > +
> > +       if (u_abs_timeout) {
> > +               int res =3D prepare_timeout(u_abs_timeout, &ts);
> > +
> > +               if (res)
> > +                       return res;
> > +               p =3D &ts;
> > +       }
> > +
> > +       return do_mq_sendmmsg(mqdes, &kattrs, start_idx, p, true);
> > +}
> > +
> > +COMPAT_SYSCALL_DEFINE6(mq_recvmmsg, mqd_t, mqdes, struct compat_mq_mms=
g_attrs __user *, attrs,
> > +                                         unsigned int, attrs_len, unsi=
gned int, flags, unsigned long, start_idx,
> > +                                         const struct __kernel_timespe=
c __user *, u_abs_timeout)
> > +{
> > +       struct mq_mmsg_attrs kattrs =3D {};
> > +       struct timespec64 ts, *p =3D NULL;
> > +       struct iovec msg_atrrs_vec =3D {};
> > +       int ret;
> > +
> > +       kattrs.msg_attrs_vec =3D &msg_atrrs_vec;
> > +       ret =3D mq_mmsg_copy_compat_attrs(&kattrs, attrs, attrs_len);
> > +       if (ret)
> > +               return ret;
> > +
> > +       if (u_abs_timeout) {
> > +               int res =3D prepare_timeout(u_abs_timeout, &ts);
> > +
> > +               if (res)
> > +                       return res;
> > +               p =3D &ts;
> > +       }
> > +
> > +       return do_mq_recvmmsg(mqdes, &kattrs, flags, start_idx, p, true=
);
> > +}
> >  #endif
> >
> >  #ifdef CONFIG_COMPAT_32BIT_TIME
> >  static int compat_prepare_timeout(const struct old_timespec32 __user *=
p,
> > -                                  struct timespec64 *ts)
> > +                                                                struct=
 timespec64 *ts)
> >  {
> >         if (get_old_timespec32(ts, p))
> >                 return -EFAULT;
> > @@ -1560,8 +2055,10 @@ SYSCALL_DEFINE5(mq_timedsend_time32, mqd_t, mqde=
s,
> >                 const struct old_timespec32 __user *, u_abs_timeout)
> >  {
> >         struct timespec64 ts, *p =3D NULL;
> > +
> >         if (u_abs_timeout) {
> >                 int res =3D compat_prepare_timeout(u_abs_timeout, &ts);
> > +
> >                 if (res)
> >                         return res;
> >                 p =3D &ts;
> > @@ -1575,14 +2072,17 @@ SYSCALL_DEFINE5(mq_timedreceive_time32, mqd_t, =
mqdes,
> >                 const struct old_timespec32 __user *, u_abs_timeout)
> >  {
> >         struct timespec64 ts, *p =3D NULL;
> > +
> >         if (u_abs_timeout) {
> >                 int res =3D compat_prepare_timeout(u_abs_timeout, &ts);
> > +
> >                 if (res)
> >                         return res;
> >                 p =3D &ts;
> >         }
> >         return do_mq_timedreceive(mqdes, u_msg_ptr, msg_len, u_msg_prio=
, p);
> >  }
> > +
> >  #endif
> >
> >  static const struct inode_operations mqueue_dir_inode_operations =3D {
> > diff --git a/ipc/msg.c b/ipc/msg.c
> > index 62996b97f0ac..6392b11dd7f7 100644
> > --- a/ipc/msg.c
> > +++ b/ipc/msg.c
> > @@ -1156,7 +1156,7 @@ static long do_msgrcv(int msqid, void __user *buf=
, size_t bufsz, long msgtyp, in
> >                          * not update queue parameters.
> >                          */
> >                         if (msgflg & MSG_COPY) {
> > -                               msg =3D copy_msg(msg, copy);
> > +                               msg =3D copy_msg(msg, copy, msg->m_ts);
> >                                 goto out_unlock0;
> >                         }
> >
> > diff --git a/ipc/msgutil.c b/ipc/msgutil.c
> > index e28f0cecb2ec..f2854fd8d7a4 100644
> > --- a/ipc/msgutil.c
> > +++ b/ipc/msgutil.c
> > @@ -51,7 +51,7 @@ static int __init init_msg_buckets(void)
> >  }
> >  subsys_initcall(init_msg_buckets);
> >
> > -static struct msg_msg *alloc_msg(size_t len)
> > +struct msg_msg *alloc_msg(size_t len)
> >  {
> >         struct msg_msg *msg;
> >         struct msg_msgseg **pseg;
> > @@ -122,39 +122,37 @@ struct msg_msg *load_msg(const void __user *src, =
size_t len)
> >         free_msg(msg);
> >         return ERR_PTR(err);
> >  }
> > -#ifdef CONFIG_CHECKPOINT_RESTORE
> > -struct msg_msg *copy_msg(struct msg_msg *src, struct msg_msg *dst)
> > +
> > +struct msg_msg *copy_msg(struct msg_msg *src, struct msg_msg *dst, siz=
e_t len)
> >  {
> > -       struct msg_msgseg *dst_pseg, *src_pseg;
> > -       size_t len =3D src->m_ts;
> > -       size_t alen;
> > +       struct msg_msgseg *src_seg, *dst_seg;
> > +       size_t remaining, chunk;
> >
> > -       if (src->m_ts > dst->m_ts)
> > +       if (len > src->m_ts)
> >                 return ERR_PTR(-EINVAL);
> >
> > -       alen =3D min(len, DATALEN_MSG);
> > -       memcpy(dst + 1, src + 1, alen);
> > +       chunk =3D min(len, DATALEN_MSG);
> >
> > -       for (dst_pseg =3D dst->next, src_pseg =3D src->next;
> > -            src_pseg !=3D NULL;
> > -            dst_pseg =3D dst_pseg->next, src_pseg =3D src_pseg->next) =
{
> > +       memcpy(dst + 1, src + 1, chunk);
> > +       remaining =3D len - chunk;
> > +       src_seg =3D src->next;
> > +       dst_seg =3D dst->next;
> >
> > -               len -=3D alen;
> > -               alen =3D min(len, DATALEN_SEG);
> > -               memcpy(dst_pseg + 1, src_pseg + 1, alen);
> > +       while (remaining > 0 && src_seg && dst_seg) {
> > +               chunk =3D min(remaining, DATALEN_SEG);
> > +               memcpy(dst_seg + 1, src_seg + 1, chunk);
> > +               remaining -=3D chunk;
> > +               src_seg =3D src_seg->next;
> > +               dst_seg =3D dst_seg->next;
> >         }
> > -
> > +       if (remaining !=3D 0)
> > +               return ERR_PTR(-EINVAL);
> >         dst->m_type =3D src->m_type;
> > -       dst->m_ts =3D src->m_ts;
> > -
> > +       dst->m_ts =3D len;
> >         return dst;
> > -}
> > -#else
> > -struct msg_msg *copy_msg(struct msg_msg *src, struct msg_msg *dst)
> > -{
> > -       return ERR_PTR(-ENOSYS);
> > -}
> > -#endif
> > +
> > + }
> > +
> >  int store_msg(void __user *dest, struct msg_msg *msg, size_t len)
> >  {
> >         size_t alen;
> > diff --git a/ipc/util.h b/ipc/util.h
> > index a55d6cebe6d3..374abeee79b3 100644
> > --- a/ipc/util.h
> > +++ b/ipc/util.h
> > @@ -197,8 +197,9 @@ int ipc_parse_version(int *cmd);
> >
> >  extern void free_msg(struct msg_msg *msg);
> >  extern struct msg_msg *load_msg(const void __user *src, size_t len);
> > -extern struct msg_msg *copy_msg(struct msg_msg *src, struct msg_msg *d=
st);
> > +extern struct msg_msg *copy_msg(struct msg_msg *src, struct msg_msg *d=
st, size_t len);
> >  extern int store_msg(void __user *dest, struct msg_msg *msg, size_t le=
n);
> > +extern struct msg_msg *alloc_msg(size_t len);
> >
> >  static inline int ipc_checkid(struct kern_ipc_perm *ipcp, int id)
> >  {
> > diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
> > index add3032da16f..8219d76c72a0 100644
> > --- a/kernel/sys_ni.c
> > +++ b/kernel/sys_ni.c
> > @@ -392,5 +392,11 @@ COND_SYSCALL(setuid16);
> >  COND_SYSCALL(rseq);
> >  COND_SYSCALL(rseq_slice_yield);
> >
> > +/* ipc */
> > +COND_SYSCALL(mq_recvmmsg);
> > +COND_SYSCALL_COMPAT(mq_recvmmsg);
> > +COND_SYSCALL(mq_sendmmsg);
> > +COND_SYSCALL_COMPAT(mq_sendmmsg);
> > +
> >  COND_SYSCALL(uretprobe);
> >  COND_SYSCALL(uprobe);
> > --
> > 2.43.0
> >
> >
