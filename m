Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B825F2877D2
	for <criu@lists.linux.dev>; Sat, 26 Jul 2025 17:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.43
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753549968; cv=none; b=gm5DfMCP2D5lFuuG9hfdOkMG4wWS9/Ku1Iag9OdoGNAZqPeIgLc7IhPvMGa+oPlLoIlpgn37jnAxRny0wTOfpRiY6RTz4mg5yk2btQGj/MRfM6klcHRF0cuD7FvFUvoP9xekgf+iCruXAJ26c/8eDnfOQfdK7R4FUTluYsjy7uA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753549968; c=relaxed/simple;
	bh=vUPvBTBvCOcvFHnkL1DyIZFj/QCKhHpnbFMILB/cZtU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=nHbILmrmagRvbOuRC7OTpXsmia5t8SgFQfieIR8ZRLJP3Ouo2l+PUf4hVNn1Rmn10IfHib6vkP/pDZbgy9SHVgvJit67YoZLWHp3je9tRPopDxwdEY902hTfWyXmtTHYGPZMuoPl0yLMyQlOVl9YLUOQdYqQWKAr2sNS553N/Kg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=lpO9Q1/f; arc=none smtp.client-ip=209.85.160.43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="lpO9Q1/f"
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-30194d82366so1706116fac.3
        for <criu@lists.linux.dev>; Sat, 26 Jul 2025 10:12:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1753549966; x=1754154766; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=vUPvBTBvCOcvFHnkL1DyIZFj/QCKhHpnbFMILB/cZtU=;
        b=lpO9Q1/fOKsFbuy8Nn3n6sJk2neIZx+cRuTvbTeHXtszW1i5JjeWSHw3LsyRsXq2Rz
         KwHUexZ40VbomlpyICPP6t4OEH4RbWTOCFc3mb1hc05ydbmdVOI9+57jCOKhfJ9fhibo
         3w5GU80RrjwLW65iucmquroVyUpb/KpP0Yw0c3hkJSv31l2hwYwC4mu53rzTRGvhFac1
         Yoix12rUVPGpirDrWgmRCu6YU7i3/nnyqciuXrEtZ2wn8WvR9p59maMxP3plPaj7+cum
         gbbd1Bvf0gBOic3z+HcuFGpkwYdY4q1lFbEBQsFVjFW/fahdv8/SX1H5ryCWUsJ1luIU
         DDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753549966; x=1754154766;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=vUPvBTBvCOcvFHnkL1DyIZFj/QCKhHpnbFMILB/cZtU=;
        b=GJbFAfD4t5ddMrjji3lGffqBj63cxbTDuLrB4oV/2navKuvGUVQLNkkm4wBapkZsJj
         eXNZVoR9Fhk34at9mk5kl0IviSmIdAY3gw+/zamfHa+efHAAqpdkE+XQQmq1riPotflY
         asIeV0BqtEtpx94S/vjPD784ZIwqd8H7pDwJI/Sa3iX/XrsF8kkllglWSNp0NnIRhAPi
         1mluc4wqrw6PbnKNWLJIcvPaB9XdlwuNSWUHInU38Mzayy487i1Ox/JesjQjinaeqcoF
         hmoNSdxrb1A4WBcRPZuSd6I0aAsyxowU6KFtXCddeLI28D0I0eNLzEyxF88v/NPemExl
         bF8Q==
X-Forwarded-Encrypted: i=1; AJvYcCXCWVcAqudSCt/eVu0wG/wTV2F9FOX0PffAdLtsDv87zl3ic5BnBhLcMqjuKItwpjocXGOc@lists.linux.dev
X-Gm-Message-State: AOJu0Yw5qzXVjI4NFiyjIZxE/hp6kX4r2ddKkU8INcWltG1ZRj38TA3n
	t+nFJwH26+6fLhGql+DviU8KrZkI194smVEwUeGbuVCUAmk3kcHFPv0bIFUZLLi0Gic5h7nL5ff
	ksK+TPCwvrm55pRtDTQXZKMZYYC2FUfE=
X-Gm-Gg: ASbGncsWR/RAhiPLghXWF/YGhQW1bo2r+xNmi0v+y3l20dtacfV9yhrTLrjSkhJEOK8
	Zi6WsXMz7k1AQ3znnUqgZn9bKT19+Z3A6jk5mQG112XHdZzFrd/5vvmB59dsc8BrVVjfHIlhyKW
	+xulfop5rflbRFg6Kld2y+u2gZOBc+CNZV9f8FcsqJPcFACmWf/ikNcYaCVhWJBPhdnmKqMM356
	2U0azxUtyDNxHxWlc4=
X-Google-Smtp-Source: AGHT+IEHe3I87VoENsAmINVPG4Xg6ymZb3G1FkkvBLGuKgXBu6uqEsfIPFFhzbYIPFMhxNeGdiHQQeTbADKs01jAk4I=
X-Received: by 2002:a05:6871:bb0f:b0:2d5:ba2d:80e4 with SMTP id
 586e51a60fabf-307021d75aemr4090571fac.24.1753549965643; Sat, 26 Jul 2025
 10:12:45 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV>
In-Reply-To: <20250724230052.GW2580412@ZenIV>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 26 Jul 2025 10:12:34 -0700
X-Gm-Features: Ac12FXzwEJEUha36n2XPTKyGUflSEYv-O8_CoFpgDNEYuoG7-LzlXSJbmYvVg3s
Message-ID: <CANaxB-xbsOMkKqfaOJ0Za7-yP2N8axO=E1XS1KufnP78H1YzsA@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel <linux-fsdevel@vger.kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, criu@lists.linux.dev, 
	Linux API <linux-api@vger.kernel.org>, stable <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jul 24, 2025 at 4:00=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Thu, Jul 24, 2025 at 01:02:48PM -0700, Andrei Vagin wrote:
> > Hi Al and Christian,
> >
> > The commit 12f147ddd6de ("do_change_type(): refuse to operate on
> > unmounted/not ours mounts") introduced an ABI backward compatibility
> > break. CRIU depends on the previous behavior, and users are now
> > reporting criu restore failures following the kernel update. This chang=
e
> > has been propagated to stable kernels. Is this check strictly required?
>
> Yes.
>
> > Would it be possible to check only if the current process has
> > CAP_SYS_ADMIN within the mount user namespace?
>
> Not enough, both in terms of permissions *and* in terms of "thou
> shalt not bugger the kernel data structures - nobody's priveleged
> enough for that".

Al,

I am still thinking in terms of "Thou shalt not break userspace"...

Seriously though, this original behavior has been in the kernel for 20
years, and it hasn't triggered any corruptions in all that time. I
understand this change might be necessary in its current form, and
that some collateral damage could be unavoidable. But if that's the
case, I'd expect a detailed explanation of why it had to be so and why
userspace breakage is unavoidable.

The original change was merged two decades ago. We need to
consider that some applications might rely on that behavior. I'm not
questioning the security aspect - that must be addressed. But for
anything else, we need to minimize the impact on user applications that
don't violate security.

We can consider a cleaner fix for the upstream kernel, but when we are
talking about stable kernels, the user-space backward compatibility
aspect should be even more critical.

Thanks,
Andrei
