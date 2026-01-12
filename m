Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD962749C1
	for <criu@lists.linux.dev>; Mon, 12 Jan 2026 22:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.176
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1768256312; cv=pass; b=Z8v0XoaekWvut5xv4bwSbXh1h4r3v3LMSGW+N2C4jZaTi+3pds5TOk2Z8ohfLHkHWLCXnN6fk/cRGgekMD9t9g99j4RY1Z/5AwLR16rm30+EdqfWeOA6r/iib1krS6CRqjcry12ganJUiI7pxg00JG/GtopSBdHKeOb53vHZzjI=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1768256312; c=relaxed/simple;
	bh=s2faJVeXwOJzRSusfeu8mBj4+CZbPROWwKb0cmB2nuc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Jddq7tsPW589+VYQtoN23TIBuSDyiKf6A30flt5I2O7MgTHEC5vT6Tp6rhBj14WUlTlwegvm0laQ6EgUnl5OEl9xOFqBMpNFuxiKWeXP1TQJlLtfMSmysquSX2KSxG48GNEZ+v2bwOb/FgH9XsELY18m5XCkfODM/s6YUKoIKSQ=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=IJCJ55b3; arc=pass smtp.client-ip=209.85.160.176
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="IJCJ55b3"
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-4ee243b98caso59261cf.1
        for <criu@lists.linux.dev>; Mon, 12 Jan 2026 14:18:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1768256310; cv=none;
        d=google.com; s=arc-20240605;
        b=itYT1d9lYyynZH/3tXFDe8BydYtZdUicltyY8CfyDbOXKRLdVZVyrC6uMQenX+y/fN
         Pzg1HdFSB+7ltBCW3LNPQSTYaCwXNqMv8jrGp71zfWrMnp7eMFZ/KaLvQ/pKVrjxWVio
         K1e04AWkc5w6CmRxxa2GPWQLsjzXev0bCr1VroW0ey7wqizcorSBvEdyv7yuXNeg8WLK
         ufkGyJKRqWy53736wtLwYDuykkOMBt8ayZQVK/pqcMX9NrlBHrRInmVhZQ+GtIs3ekuu
         mthFsjmNzxqVybSfIMDrAmQqIjWIwft/shUszVy1TV4WK1WQpA/3kBqd1+x8Igg7v8N4
         Lq7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pqx6ovJNZlQMxRNZ6xtrUrvyplQ/Aq0eWptvKJzLwh4=;
        fh=4nFvZG0FfnOqyvoDcwmPCeVuw12cCM0MTRuYtfFuaLQ=;
        b=Kw4Z1ZPzTs/Jd79dBoOP8064qMoUX9sUUoxdSQaVpTpqEXVZy/i3yxBDbC1fAwJC60
         x2jQVee1qlvkuWL5c83Zqapf2V4AE5PI5ZDeQYKu48Oylc+PMrCnqvx2F2G1h3WPN+Kr
         t4O2+UUhbVAz2ILTp2J/WTOMlDEpUAAjmQeITb5/Qz0W5XWCAG2F+410LS7DSqLrb6aq
         BKHfa5JsiMCQDWbt7ejLbUK8GtcF4mb/lAucu4j8EluaSuX3AsnT+5W2RMetKmMeRF/n
         Qo67v9BPDx1TRuJCbCxu3RH95TZtnyGMx4vzsBAprGWonNlZ4h3/LupNxx63/tv6nndG
         bB8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1768256310; x=1768861110; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=pqx6ovJNZlQMxRNZ6xtrUrvyplQ/Aq0eWptvKJzLwh4=;
        b=IJCJ55b39LCTTXFPlK3o+D1GKtrp84e+DLQRy1q6yrLQVXeZ4xEX6POJySYAll8pQm
         /X1RnXA+ayYWwUo8Z2u97C3X3oqnVCDZIlQdPBZsQ7mjkuXrqOfOYJk6Inmx8rhcpX/k
         +vCZgnmVz11hbG1E8YPWFDrfFad42MxxZfim0zxLG9hr3MM0IWHmx4gAggUCAwMeuHRS
         Y3ZIpd2nlQCzng27Tdz9yh1vzt4AOECGi4e1nbJdjVloUs//worTP/gPznRCc8GdU6Bq
         LCQSPAvvJwJTlfy5PJVQKt4aUTE97Tfl3/Zoko49rRFrQxROUoUOfaEfvgFAhL+GdeKw
         KC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1768256310; x=1768861110;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=pqx6ovJNZlQMxRNZ6xtrUrvyplQ/Aq0eWptvKJzLwh4=;
        b=P8MgYStF59/pACS729KMjvTzwAzzmLfHiOy06uMQ6SqDgTHNNFq2VJJB5RQknfJutZ
         xaJY/r1KBskoN4tla5e7hm183umdILs8PhLYeBCBSy1mef/STCYPhh1eNsOxl/0dkZGK
         yA9saxi/J+aHJpZLDbh0Oh9QmnBotXZ1tbKgb5TmBFtcVIfsY6TbMCPe7wJ74VK9QDnm
         ZZHB6uty4sAHtFhEvWf3V/iRZEVAAiW8F1+WJx5zyf33r8aMen5fgSNQipWe1r818QoA
         +JES+Z5Vw3Q1aBfcPlCxonazMLt2CgzCVfD/x1AcCL49J0SPbrmEj9lb5TneK/FMFgrb
         ioKA==
X-Forwarded-Encrypted: i=1; AJvYcCUcvw6Za5o3vzO5JGZqcw6pRrwti9spdvnE0M4DRBLsgIYsbA6rdW4izez8CHFnbmGQKfLN@lists.linux.dev
X-Gm-Message-State: AOJu0YzWFpEAqr174n7hYQvTDUGByAvJN2SI48Q1EGTNF0ueswLySJa3
	syQFc7n7FnPLtLsiTq7u90oe7K3XTyLvdo2J5DxsZHs28vd1IlptUYTVP/bOuPawPXFYBx7MxST
	Zw0pa7V8aE1JrJwHwaT6brkXkgsdnQfe9wSmBvUfy
X-Gm-Gg: AY/fxX4wb08oU/u+/JrxhxzKYK+KdOdCMQ2IpzBursjDBXCXI6SIXyWA6a/My2v2DUB
	Rjyju7bqtIqLoEiYR1K6vhAe7TIPM7B8TcadHEnPSyZG8NgM6CFQC0qxwSAHIwE0oETqTS8fu6Q
	xluIDX8xhbh4UF2Kcce7htOlCLhSMIubNSYowNxIbMgrhtJ86hnG93YL0M1abQ8r/j8cYsyj8cU
	dY1//MmKLePy2thTgodOcnM+ZAS8SWzzsxZ4E1hQwA5QFWBaFro8Uz1ur7W45Pga1irW1Ce
X-Received: by 2002:a05:622a:1b88:b0:4f4:bb86:504f with SMTP id
 d75a77b69052e-5013a3984bfmr3348061cf.16.1768256310151; Mon, 12 Jan 2026
 14:18:30 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260108050748.520792-1-avagin@google.com> <20260108050748.520792-3-avagin@google.com>
 <wfl47fj3l4xhffrwuqfn5pgtrrn3s64lxxodnz5forx7d4x443@spsi3sx33lnf>
In-Reply-To: <wfl47fj3l4xhffrwuqfn5pgtrrn3s64lxxodnz5forx7d4x443@spsi3sx33lnf>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 12 Jan 2026 14:18:18 -0800
X-Gm-Features: AZwV_QgFDLRZ2CO39u42hYQfjphtOd--py_KaLDidq3C2V9cruvBn8uqBMP31xw
Message-ID: <CAEWA0a4s+Uhm405CnvNsE61ed5_xJ8PUZqL74zfeZnivw1BChA@mail.gmail.com>
Subject: Re: [PATCH 2/3] exec: inherit HWCAPs from the parent process
To: =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Jan 12, 2026 at 4:46=E2=80=AFAM Michal Koutn=C3=BD <mkoutny@suse.co=
m> wrote:
>
> On Thu, Jan 08, 2026 at 05:07:47AM +0000, Andrei Vagin <avagin@google.com=
> wrote:
> > @@ -1780,6 +1791,50 @@ static int bprm_execve(struct linux_binprm *bprm=
)
> >       return retval;
> >  }
> >
> > +static void inherit_hwcap(struct linux_binprm *bprm)
> > +{
> > +     int i, n;
> > +
> > +#ifdef ELF_HWCAP4
> > +     n =3D 4;
> > +#elif defined(ELF_HWCAP3)
> > +     n =3D 3;
> > +#elif defined(ELF_HWCAP2)
> > +     n =3D 2;
> > +#else
> > +     n =3D 1;
> > +#endif
>
> Is it guaranteed that HWCAP n+1 exists only when n does?
> (To make this work.)
>

It is true for all existing arch-es. I can't imagine why we would want to
define ELF_HWCAP{n+1} without having ELF_HWCAP{n}. If you think we need
to handle this case, I can address it in the next version.

It is just a small optimization to stop iterating after handling all
entries. The code will work correctly even when HWCAP n+1 exists but n
doesn't.

>
> > +
> > +     for (i =3D 0; n && i < AT_VECTOR_SIZE; i +=3D 2) {
> > +             long val =3D current->mm->saved_auxv[i + 1];
> > +
> > +             switch (current->mm->saved_auxv[i]) {
> > +             case AT_HWCAP:
> > +                     bprm->hwcap =3D val & ELF_HWCAP;
> > +                     break;
> > +#ifdef ELF_HWCAP2
> > +             case AT_HWCAP2:
> > +                     bprm->hwcap2 =3D val & ELF_HWCAP2;
> > +                     break;
> > +#endif
> > +#ifdef ELF_HWCAP3
> > +             case AT_HWCAP3:
> > +                     bprm->hwcap3 =3D val & ELF_HWCAP3;
> > +                     break;
> > +#endif
> > +#ifdef ELF_HWCAP4
> > +             case AT_HWCAP4:
> > +                     bprm->hwcap4 =3D val & ELF_HWCAP4;
> > +                     break;
> > +#endif
> > +             default:
> > +                     continue;
> > +             }
> > +             n--;
> > +     }
> > +     mm_flags_set(MMF_USER_HWCAP, bprm->mm);
>
> Will this work when mm->saved_auxv isn't set by the prctl (it is
> zeroes?)?

The inherit_hwcap function is only called if MMF_USER_HWCAP is set (auxv wa=
s
modified via prctl). However, even if mm->saved_auxv hasn't been
modified, it still
contains valid values.

Thanks,
Andrei

ps: Please ignore the html version I mistakenly sent.
