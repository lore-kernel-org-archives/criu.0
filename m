Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D5C233936
	for <criu@lists.linux.dev>; Sat, 20 Jun 2026 20:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.42
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781987396; cv=pass; b=m5BrT2GqFPKNGh9IzgY+SoCQ5jSiVuvq5G2c1br/cgesdrVmucIO7uwDEWfTEUhGSVBkpUnxEAZXByatQ7UCGoXlU+eide6x21kvEqK6LIbZOInpuToDykqXg5bi3sajfYxE3NRxqxsdLAt0db3CfvJmcKoaTnmwpSt3jZKLtcE=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781987396; c=relaxed/simple;
	bh=v1RCp7F13ZW9oSMyhamy7395PPRSzGBllrsq10icQQo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=n30WG92niIial5zDnspp55LmLRcpUEmjYnQ85DVhE6HjEmsQS6piwhg2oRMQmLqMWfW+Ojr6GZixkrPGEiZ4qgsnNdNnCXSRtQj9p3Z3SKXX61s2TmkMJn94iDNS0ng3sjZ0q1d+pMsMFElGUzdR8iqhroe8adEJWoSwIrGkL1g=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=j8s0yE5a; arc=pass smtp.client-ip=209.85.210.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="j8s0yE5a"
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-7e6d37b7098so3434825a34.0
        for <criu@lists.linux.dev>; Sat, 20 Jun 2026 13:29:55 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1781987394; cv=none;
        d=google.com; s=arc-20240605;
        b=Q8aJRR3Tltwtpy5Pf7YFOyFLc+5+jE3DJcC9B8haRwCFwqgYuiSVrSC+gfy3EE4Evs
         rmaj5dl586gOX5lX7fCvFzSXQkjX1rxIpF5bDTc2pW7xopEMxYHCQshNAwMyLXyIsbwr
         4wgVxkqZUTRM0x4IS7+nxfguuqekhDqzL/7DbClnjSmurgy127TWeyjBbAERpO6tWzPt
         oc4OPgOm0up3iJadtm++gwiU1v4QjMX/4apPVniDdvOEicXbekyvswLREmAG6CkxmBDL
         ITHstTYskQMIBP6btkqqwQc5f3+3kHxx4WZRf+8qpJwYGK8In4XOA1bZi5bYDNzdVLEz
         pyZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=opMRIIDeZDea+t4k5gDElCiddlkT4hzGDt8p8+w3voo=;
        fh=TDuMLnToycI03iowRtYhdET2SDmDwZPpQXVFOobEM6A=;
        b=BhHqQbYQlYMA+DsZr5wLBEovbWtPqibhSpae5Pe1TpXvluOwmEN81ybJgCWxuWB1P2
         bvQyUMvfkRHBxtwB7U9ZSUtI+BWlDVOLZummZ1zURZwWIqE6rWhppqdm+CegPRxGwpEa
         +XPw7IHsPAklzDjBSAvVFl5t5+6pE3L+JE7we28U6tP2lzyCaYXLRF58ESa9/+z3uM2y
         kmrxyNRphyZ2rd3vggms3cIn+hkX2qJBPTsR23w4p8ROCW0/aqO4RXikuYwkhxGJR1py
         zgVQoU8ySPyKkZ9/5UkmAAxmdB26NC6qoASTiFqdQmIb/bKxx2aDJilSxFrX1NInk2kz
         Dxug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781987394; x=1782592194; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=opMRIIDeZDea+t4k5gDElCiddlkT4hzGDt8p8+w3voo=;
        b=j8s0yE5aMg551PA2/irAaBJk2BdKH35ZJhPHOcE7CMyV9ug+3JFweIRFOHQ4nxFS7K
         QemVJ0IWS5bMfj7+XIdxUTE8ATlBMqPHmrcOfc+62FamkV++oeX1KnCz997qvwhWDVZJ
         AV2iFEhy6aYdWzDiI0GCGITMw26CJukeZj3ByVLTe+smHDqJII28kp3gRYaE3/rSmewS
         sQJXw9vqc5YeJ+sdesUShi4hai0v904Rb6SmBtqNBr/Dio7bJ/TvBQlaDeiTupClc/lO
         eI5lbZ3C4RqkKmpRbqOD+d/mcneqsvt13cvNTeXJq8kLl0Z4SBR7+n8oWV321/BwHSH+
         /GlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781987394; x=1782592194;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=opMRIIDeZDea+t4k5gDElCiddlkT4hzGDt8p8+w3voo=;
        b=Gz7r/IvqdVY2h7sy6OPLtoZvKDCQ3KazdDLYqkjnpB5rGk4nvnBx89rNI4bau6fRTP
         YyFjnNNZ5dhyaXiLd5dncw7gNZXGgHOCoPHRKRaSmVlgRv66n9mE0CjpPCOBVP+HbYDd
         Q6JTs0oBkDS1BhQmFAxf/o9mhoRNFyWYdJiw8YRI9cv9Wh+cBbqv/nMGP2n6LJNYdXpf
         8Uh9C+gzdEZEnX7BvmWuSQ0zoVuKgSVRciCYLRzlH8naHKkqzDpqHKKMkjinkG6hGE+f
         FfzTm/hMKUNBiZ1dbZgyKdOpqNztNa9pMb/N+E9vd9gpbY2n51NkRjYBJO/TiFMSVkrR
         4ptQ==
X-Gm-Message-State: AOJu0Yz82A9jlrpCS+FtUA5W82zf+f76zP2KjTjdF0vEd97iS/ZA6MNL
	sSvXhbRKYBjpfXid9SmEt9g/CdGj9EM05Gqg9K5jDWTIoWJvrEENjoyRAQQs2hLrmOgdDILJAaD
	o8KcSEJhpOIU4EaF1AeYKkKl3izCRRU13iLSr
X-Gm-Gg: AfdE7ck9cBkWW1BxSEo9hZfKxIKFIn05dyUowSN77z2WL/7u6OahZkxFC6UIsaTn6x+
	Tw/9B9klIBIdluMTlTs/tFtp2kM6NY+LU8oUVtmXqnIb0LQdcKjtR/4jVoQCsCV3dcMBO5w+zWs
	lkHoXE9SGvGf/LKZg4M1EtJIgB4pdQnNE0AlQ+jwGuAbbxhuMgZFJFdixBfOPZVhuUZR2TZfFwD
	zRDfZQVXShaziTI2NrF52IGPB2AgC+rkioN4LU1KAktMjFHz+O82/ufbrRmtCAvAbeWeVE=
X-Received: by 2002:a05:6830:905:b0:7e7:571:114e with SMTP id
 46e09a7af769-7e92d8b187emr7431701a34.20.1781987394120; Sat, 20 Jun 2026
 13:29:54 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260620112403.21792-1-academic1mathura@gmail.com> <20260620112403.21792-2-academic1mathura@gmail.com>
In-Reply-To: <20260620112403.21792-2-academic1mathura@gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 20 Jun 2026 13:29:42 -0700
X-Gm-Features: AVVi8CfRilfDCIe8Vl53yCw04FMNLh5qhDFc-uRbhyq8T9XDm97Vm8zYS8kqIvA
Message-ID: <CANaxB-w8Bwvm-XYM3A5CJQSrY5_zgOAGgEg+0ajzZhW_RrsGEw@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] IPC: Added two new system call mq_recvmmsg() and mq_sendmmsg()
To: Mathura_Kumar <academic1mathura@gmail.com>
Cc: criu@lists.linux.dev, ptikhomirov@virtuozzo.com
Content-Type: text/plain; charset="UTF-8"

Hi Mathura_Kumar,

I haven't had a chance to look closely at the patches yet. Here is the
sashiko-like report.
Please review these comments for relevance.

> diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
> index 02c88cbb4582..188ac8547e5a 100644
> --- a/include/linux/syscalls.h
> +++ b/include/linux/syscalls.h
> @@ -739,7 +743,13 @@ asmlinkage long sys_sysinfo(struct sysinfo __user *info);
>  asmlinkage long sys_mq_open(const char __user *name, int oflag, umode_t mode, struct mq_attr __user *attr);
>  asmlinkage long sys_mq_unlink(const char __user *name);
>  asmlinkage long sys_mq_timedsend(mqd_t mqdes, const char __user *msg_ptr, size_t msg_len, unsigned int msg_prio, const struct __kernel_timespec __user *abs_timeout);
> +asmlinkage long sys_mq_sendmmsg(mqd_t mqdes, struct mq_mmsg_attrs __user *attrs,
> +    unsigned int attrs_len, unsigned int flags, unsigned long start_index,
> +    const struct __kernel_timespec __user *abs_timeout);
>  asmlinkage long sys_mq_timedreceive(mqd_t mqdes, char __user *msg_ptr, size_t msg_len, unsigned int __user *msg_prio, const struct __kernel_timespec __user *abs_timeout);

There seems to be a mismatch between this declaration and the actual
implementation of sys_mq_sendmmsg in ipc/mqueue.c.

The declaration above includes an extra "flags" argument (6 arguments total),
but the implementation uses SYSCALL_DEFINE5 (5 arguments total, without flags):

SYSCALL_DEFINE5(mq_sendmmsg, mqd_t, mqdes, struct mq_mmsg_attrs __user *, attrs,
               unsigned int, attrs_len, unsigned long, start_idx,
               const struct __kernel_timespec __user *, u_abs_timeout)

This mismatch will cause argument shifting when the syscall is invoked,
leading to incorrect parameter interpretation (e.g. start_index being treated
as the timeout pointer) and likely crashes or EFAULT.

Should the declaration be updated to match the 5-argument implementation?
The compat declaration in include/linux/compat.h also seems to have the same
issue.

[ ... ]

> diff --git a/ipc/mqueue.c b/ipc/mqueue.c
> index 4798b375972b..99c0aa3d9c9d 100644
> --- a/ipc/mqueue.c
> +++ b/ipc/mqueue.c
> @@ -1380,6 +1380,12 @@ static ssize_t do_mq_recvmsg2(mqd_t mqdes, struct mq_msg_attrs *args, unsigned i
> k_msg_buffer = alloc_msg(k_m_ts);
>
> if (!k_msg_buffer)
> return -ENOMEM;
> ret = security_msg_msg_alloc(k_msg_buffer);
> if (ret)
> return ret;

If security_msg_msg_alloc() fails, it returns an error code, but it doesn't
seem to free the recently allocated k_msg_buffer.

Does this leak the k_msg_buffer? Should it call free_msg(k_msg_buffer) before
returning?

[ ... ]

> diff --git a/ipc/msgutil.c b/ipc/msgutil.c
> index e28f0cecb2ec..f137fb2046a7 100644
> --- a/ipc/msgutil.c
> +++ b/ipc/msgutil.c
> @@ -122,39 +122,37 @@ struct msg_msg *load_msg(const void __user *src, size_t len)
>
> +struct msg_msg *copy_msg(struct msg_msg *src, struct msg_msg *dst, size_t len)
>  {
> - struct msg_msgseg *dst_pseg, *src_pseg;
> - size_t len = src->m_ts;
> - size_t alen;
> + struct msg_msgseg *src_seg, *dst_seg;
> + size_t remaining, chunk;
>
> - if (src->m_ts > dst->m_ts)
> + if (len > src->m_ts)
>  return ERR_PTR(-EINVAL);
>
> - alen = min(len, DATALEN_MSG);
> - memcpy(dst + 1, src + 1, alen);
> + chunk = min(len, DATALEN_MSG);
>
> - for (dst_pseg = dst->next, src_pseg = src->next;
> -      src_pseg != NULL;
> -      dst_pseg = dst_pseg->next, src_pseg = src_pseg->next) {
> + memcpy(dst + 1, src + 1, chunk);
> + remaining = len - chunk;
> + src_seg = src->next;
> + dst_seg = dst->next;
>
> - len -= alen;
> - alen = min(len, DATALEN_SEG);
> - memcpy(dst_pseg + 1, src_pseg + 1, alen);
> + while (remaining > 0 && src_seg && dst_seg) {
> + chunk = min(remaining, DATALEN_SEG);
> + memcpy(dst_seg + 1, src_seg + 1, chunk);
> + remaining -= chunk;
> + src_seg = src_seg->next;
> + dst_seg = dst_seg->next;
>  }
> -
> + if (remaining != 0)
> + return ERR_PTR(-EINVAL);
>  dst->m_type = src->m_type;
> - dst->m_ts = src->m_ts;
> -
> + dst->m_ts = src->m_ts;
>  return dst;
>  }

In the updated copy_msg() helper, the "len" parameter specifies how many
bytes to copy, and it is validated to be less than or equal to src->m_ts.

If copy_msg() is called with "len" less than src->m_ts, it will copy only
"len" bytes, but the destination message size (dst->m_ts) is still set to
src->m_ts.

If the destination buffer was allocated based on "len" (which is smaller
than src->m_ts), setting dst->m_ts to a larger value might lead to out-of-bounds
reads when dst->m_ts is used later to copy the message to user space.

Should dst->m_ts be set to "len" instead of "src->m_ts"?
