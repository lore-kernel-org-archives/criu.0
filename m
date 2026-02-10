Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A31832A3FF
	for <criu@lists.linux.dev>; Tue, 10 Feb 2026 20:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.167.48
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770755818; cv=pass; b=Xqy7OaALJNK2whadBi5GD/Ws1KQ/qzMIwuoiLEZjrcYqtOS14y/+WyS4o7FCP7LTPIgkkJ5/5JJAtj0M9gNhXhd+3/goKAZCPgOZ1TTY5pklAsYqXhykdS0EFXwJJaW+l9kx9tM2WnfSy6S5HlARqkdQX5z1trP0vWL0fbXVIhc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770755818; c=relaxed/simple;
	bh=ey7h6BYYQrtrrr8rCF85a8/FuLjvnQ7u8djxXUs8qgY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=lmKbx8ZxorfpKty/7fdwRhsUffzjnuG7IedwUNzn3RiLRuhYrs0VnIwb5ygeqF/rlh/wm4eZGJ1P2ZLJrLZZ6VcTOYEHAfNlQwu7Wml6ptH9/9Gf2fWV+ixahcGuyTmln4D+Xm03PGNYRcS6VMp7bEibp3sevZtmuO3MMi+idCo=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=NviNSNV8; arc=pass smtp.client-ip=209.85.167.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="NviNSNV8"
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-59dd54b1073so4611088e87.0
        for <criu@lists.linux.dev>; Tue, 10 Feb 2026 12:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1770755814; cv=none;
        d=google.com; s=arc-20240605;
        b=BFpsOH2m/4fwx/yEYH5OpvaxkTwnouRS/Cuc9TN0FSE5+U9JTSXqxeiqRW2cc8DCnh
         FRL/xn6gmSXQvr2oRSVK9vOxsBUOF/uIqTEYXMV0eLi9GZo2+DiSexoRUv4a4yRdoERo
         US1aitpK0UzhVzJclbMzYGVpi7zN15TqU2qyl/l3xkj9tDP5Px9uDzxLYd06DoCfIgaH
         /g1LHHKgCqMmniyu5hl4s6Z3hUlDIkSHHwrWT337pnS3+RrIGhGlfS3FbELw4SdPilCN
         dgP0EI/7j06mCOAFJjwG+3ZTfB1W/FwtrGMv329RMt+bjG+JgITLrIrR7l3PW2UY31v/
         mcGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/RVEjU7kEYe1QZq8m5Yk/boKMRnRFHVBS46XFdmJlx8=;
        fh=0etAbkPcFrA+2YzUw4ljVVNhyOM6CEr9qh/Y8a763qA=;
        b=eEqdTA9TPEDOJMXXVaquW9+kpP+XAAOUAqTRL/0lJLNQmGE1nYPUxtqZKydC/dtoeh
         TUmLe/rqa5HtIRXeaWTdgB/z1h5okm8USv4JVSFNI6MaEXLT4raRkTRItQG+Xarc/3pB
         L9sExCDaB/pZQpM4kYQ9W4RWu4Fp8Vz9Yd10bgdG2fIwbZX4pgm7l6814kuh7lJxugSB
         7wgXUYnwbwOdRHMwB8crjVfW/CdwWKYECudbURhLyFuPlpdoXbpkfFo0HYjGoz2LIBQv
         UD7/eIv2r6tKjAQu9nNNoH9Cplwk/HS56FqSqKxY+UPdxOGKL90IlkM2mjZtgdNS5NUU
         BpTg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1770755814; x=1771360614; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=/RVEjU7kEYe1QZq8m5Yk/boKMRnRFHVBS46XFdmJlx8=;
        b=NviNSNV8+OpvsgwOQpTAsWTWHzuR1IFsZNjcdVBt70MjhL8YNj8xR5oDl44venkbOT
         f//8q1WURq51rZaV5KFdct6LJl3WZaauhwQVA/VQCtGqGG2qQg68aGJsDFiKL+9oFoE8
         4SrnZHkqufrFEdYC4KQElNjvAC0R8IdTRgFqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770755814; x=1771360614;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=/RVEjU7kEYe1QZq8m5Yk/boKMRnRFHVBS46XFdmJlx8=;
        b=tDW0l0QeBgiVHI0KIxy/mpeY6CdUa1EO16BL6rWeqrnVZFXsy5WuiOcZO3wY7aDZ23
         PP1fAhYhMfSVZyGBg7QpaVceovEJurWt1yhmxoAgpB/y7AVY8XMXQL1rwOi7fFt5gXlK
         vT+KI/EcOBtz5ceCo78i2f12lls+kUW5HbqBsSfqiWYUCgbk5ZjbW/2unlPYTAzQldIN
         2uPrxJF6ibygsAdlNNL+N2//clNQpkKP1KE9VJynlDLv+bQqn916cIGsVYh0x9wutkHH
         FDRU6rBvgd5PrPMfbdXn+/DTio4X52FK0VHWFBZ+1Uz+PllhLL8kF+z8zopThXBkuS95
         JXlw==
X-Forwarded-Encrypted: i=1; AJvYcCXy/Bm7zRvY0hCqYoy+2/64zG+FJNo/uMNLvJafWwbsmX2Kv+DEI0YES2Rb6OQ1vXPN/yiI@lists.linux.dev
X-Gm-Message-State: AOJu0Yx/6TYETkZ9lcQeAm0VvfeliBsCVCnF+IHT6W4sWPESTF0Phz8G
	gN49j9q47rBMIfj3jJLHg83na6JBN44zWbTLalWVNWj1dXZUToUJ5U4GsD7FIC06k2iWjdeaK6V
	RHP34sjKhpRIOcB3C/hz/TydwRUkSJp7YSZS3rdwaEQ==
X-Gm-Gg: AZuq6aKS7AgeW8bqiWn2s8ZPMxRwkJYFpDcAD9/9ba2xxtpKKCtY/1XldyIvwiXDApV
	CGLQOMStbuxmGzGl0Gzp+k0PhabLz5kS1ojGbrJLDjAatq3DKUs7hM9kik6jlHBMiUv2krZr5bh
	m3roKR2nHDCsE45bajEqYCTrPYrM3euMOKmcLHncZbPZTLx/QPBpYR/J0KpqPnX6t+3azfwtJef
	ojjKbxxkFLylUfmnKbMlUm6j59zapKh46CTFQlAAEu34b1cX1cMfnrYKT5HG0M56PkdfYyJ5X+C
	XgyMIUPfdTC6LTY38d9OlGIMdcO7BHKHOoIfShk=
X-Received: by 2002:a05:6512:1301:b0:59e:1a8:5e86 with SMTP id
 2adb3069b0e04-59e5c3f991amr134928e87.41.1770755808592; Tue, 10 Feb 2026
 12:36:48 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260209190605.1564597-1-avagin@google.com> <20260209190605.1564597-4-avagin@google.com>
In-Reply-To: <20260209190605.1564597-4-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Tue, 10 Feb 2026 21:36:36 +0100
X-Gm-Features: AZwV_QgjfoRdQrlUqWSC4XnkqPkyYSWTA1P5z4cr4cHfm0maV7oMuAR0P9Khr8M
Message-ID: <CAJqdLrqFJm5s4qgczWUi50muoMbUm7tbDZ4vTp=3ktEDYoi7wA@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm: synchronize saved_auxv access with arg_lock
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 9. Feb. 2026 um 20:06 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> The mm->saved_auxv array stores the auxiliary vector, which can be
> modified via prctl(PR_SET_MM_AUXV) or prctl(PR_SET_MM_MAP). Previously,
> accesses to saved_auxv were not synchronized. This was a intentional
> trade-off, as the vector was only used to provide information to
> userspace via /proc/PID/auxv or prctl(PR_GET_AUXV), and consistency
> between the auxv values left to userspace.
>
> With the introduction of hardware capability (HWCAP) inheritance during
> execve, the kernel now relies on the contents of saved_auxv to configure
> the execution environment of new processes.  An unsynchronized read
> during execve could result in a new process inheriting an inconsistent
> set of capabilities if the parent process updates its auxiliary vector
> concurrently.
>
> While it is still not strictly required to guarantee the consistency of
> auxv values on the kernel side, doing so is relatively straightforward.
> This change implements synchronization using arg_lock.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  fs/exec.c      |  8 ++++++--
>  fs/proc/base.c | 12 +++++++++---
>  kernel/fork.c  |  7 ++++++-
>  kernel/sys.c   | 29 ++++++++++++++---------------
>  4 files changed, 35 insertions(+), 21 deletions(-)
>
> diff --git a/fs/exec.c b/fs/exec.c
> index 7401efbe4ba0..d7e3ad8c8051 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c
> @@ -1793,6 +1793,7 @@ static int bprm_execve(struct linux_binprm *bprm)
>
>  static void inherit_hwcap(struct linux_binprm *bprm)
>  {
> +       struct mm_struct *mm = current->mm;
>         int i, n;
>
>  #ifdef ELF_HWCAP4
> @@ -1805,10 +1806,12 @@ static void inherit_hwcap(struct linux_binprm *bprm)
>         n = 1;
>  #endif
>
> +       spin_lock(&mm->arg_lock);
>         for (i = 0; n && i < AT_VECTOR_SIZE; i += 2) {
> -               long val = current->mm->saved_auxv[i + 1];
> +               unsigned long type = mm->saved_auxv[i];
> +               unsigned long val = mm->saved_auxv[i + 1];
>
> -               switch (current->mm->saved_auxv[i]) {
> +               switch (type) {
>                 case AT_NULL:
>                         goto done;
>                 case AT_HWCAP:
> @@ -1835,6 +1838,7 @@ static void inherit_hwcap(struct linux_binprm *bprm)
>                 n--;
>         }
>  done:
> +       spin_unlock(&mm->arg_lock);
>         mm_flags_set(MMF_USER_HWCAP, bprm->mm);
>  }
>
> diff --git a/fs/proc/base.c b/fs/proc/base.c
> index 4eec684baca9..09d887741268 100644
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -1083,14 +1083,20 @@ static ssize_t auxv_read(struct file *file, char __user *buf,
>  {
>         struct mm_struct *mm = file->private_data;
>         unsigned int nwords = 0;
> +       unsigned long saved_auxv[AT_VECTOR_SIZE];
>
>         if (!mm)
>                 return 0;
> +
> +       spin_lock(&mm->arg_lock);
> +       memcpy(saved_auxv, mm->saved_auxv, sizeof(saved_auxv));
> +       spin_unlock(&mm->arg_lock);
> +
>         do {
>                 nwords += 2;
> -       } while (mm->saved_auxv[nwords - 2] != 0); /* AT_NULL */
> -       return simple_read_from_buffer(buf, count, ppos, mm->saved_auxv,
> -                                      nwords * sizeof(mm->saved_auxv[0]));
> +       } while (saved_auxv[nwords - 2] != 0); /* AT_NULL */
> +       return simple_read_from_buffer(buf, count, ppos, saved_auxv,
> +                                      nwords * sizeof(saved_auxv[0]));
>  }
>
>  static const struct file_operations proc_auxv_operations = {
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 0091315643de..c0a3dd94df22 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1104,8 +1104,13 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p,
>                 __mm_flags_overwrite_word(mm, mmf_init_legacy_flags(flags));
>                 mm->def_flags = current->mm->def_flags & VM_INIT_DEF_MASK;
>
> -               if (mm_flags_test(MMF_USER_HWCAP, current->mm))
> +               if (mm_flags_test(MMF_USER_HWCAP, current->mm)) {
> +                       spin_lock(&current->mm->arg_lock);
>                         mm_flags_set(MMF_USER_HWCAP, mm);
> +                       memcpy(mm->saved_auxv, current->mm->saved_auxv,
> +                              sizeof(mm->saved_auxv));

nit: I was looking for this memcpy(mm->saved_auxv,
current->mm->saved_auxv, sizeof(mm->saved_auxv)) while reviewing
a previous patch. Shouldn't it be there?

LGTM.

> +                       spin_unlock(&current->mm->arg_lock);
> +               }
>         } else {
>                 __mm_flags_overwrite_word(mm, default_dump_filter);
>                 mm->def_flags = 0;
> diff --git a/kernel/sys.c b/kernel/sys.c
> index 6fbd7be21a5f..eafb5f75cb5c 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c
> @@ -2147,20 +2147,11 @@ static int prctl_set_mm_map(int opt, const void __user *addr, unsigned long data
>         mm->arg_end     = prctl_map.arg_end;
>         mm->env_start   = prctl_map.env_start;
>         mm->env_end     = prctl_map.env_end;
> -       spin_unlock(&mm->arg_lock);
> -
> -       /*
> -        * Note this update of @saved_auxv is lockless thus
> -        * if someone reads this member in procfs while we're
> -        * updating -- it may get partly updated results. It's
> -        * known and acceptable trade off: we leave it as is to
> -        * not introduce additional locks here making the kernel
> -        * more complex.
> -        */
>         if (prctl_map.auxv_size) {
> -               memcpy(mm->saved_auxv, user_auxv, sizeof(user_auxv));
>                 mm_flags_set(MMF_USER_HWCAP, current->mm);
> +               memcpy(mm->saved_auxv, user_auxv, sizeof(user_auxv));
>         }
> +       spin_unlock(&mm->arg_lock);
>
>         mmap_read_unlock(mm);
>         return 0;
> @@ -2190,10 +2181,10 @@ static int prctl_set_auxv(struct mm_struct *mm, unsigned long addr,
>
>         BUILD_BUG_ON(sizeof(user_auxv) != sizeof(mm->saved_auxv));
>
> -       task_lock(current);
> -       memcpy(mm->saved_auxv, user_auxv, len);
> +       spin_lock(&mm->arg_lock);
>         mm_flags_set(MMF_USER_HWCAP, current->mm);
> -       task_unlock(current);
> +       memcpy(mm->saved_auxv, user_auxv, len);
> +       spin_unlock(&mm->arg_lock);
>
>         return 0;
>  }
> @@ -2466,9 +2457,17 @@ static inline int prctl_get_mdwe(unsigned long arg2, unsigned long arg3,
>  static int prctl_get_auxv(void __user *addr, unsigned long len)
>  {
>         struct mm_struct *mm = current->mm;
> +       unsigned long auxv[AT_VECTOR_SIZE];
>         unsigned long size = min_t(unsigned long, sizeof(mm->saved_auxv), len);
>
> -       if (size && copy_to_user(addr, mm->saved_auxv, size))
> +       if (!size)
> +               return sizeof(mm->saved_auxv);
> +
> +       spin_lock(&mm->arg_lock);
> +       memcpy(auxv, mm->saved_auxv, size);
> +       spin_unlock(&mm->arg_lock);
> +
> +       if (copy_to_user(addr, auxv, size))
>                 return -EFAULT;
>         return sizeof(mm->saved_auxv);
>  }
> --
> 2.53.0.239.g8d8fc8a987-goog
>
