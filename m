Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BF8443AAC
	for <criu@lists.linux.dev>; Fri, 31 Jul 2026 15:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.47
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1785512060; cv=pass; b=XroKLUE68XCJx6jno6YWa7q9E0itdHGJcIUOmKncSQtPZip4F2cVpSP3NuE6jy5rtFbzJGqGbu1MZEp3V0mT+DgAQrikRToTM0kKhwMBXwLf2+9W3+xhacIp41YgR6EDFGkf8+coeP5/dpPVz4Jo3JDiN+crZWFLiWWG0bno0oY=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1785512060; c=relaxed/simple;
	bh=BFfcs4KEII/l9DMt0liYIjZ4bjL3fXyRiwBb8Ia0Evk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=KV5oy5QPbFsM/tW1zd6f7hyL7KaIjnLEcGpKCKe5kg2jqPbwgIPc5MioNK2yX8IDAUYtueWu41rhCSoEk875F5Hy4/FALzadQZX2r4c2XjXD3/ipnd+wM1H+x2tDki6w2zHgMuzD80Ieyi8Z13P23sxf44U1EJ6RrKENFCASTas=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=pYFGeRB9; arc=pass smtp.client-ip=209.85.210.47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="pYFGeRB9"
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-7e9eaf04bfaso453285a34.1
        for <criu@lists.linux.dev>; Fri, 31 Jul 2026 08:34:18 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1785512057; cv=none;
        d=google.com; s=arc-20260327;
        b=cwC4+RDMhezUI7GNmo/zvox2TVL0te4quNfuK26R2yDR0A9u9Ahz/1SCKVfyqV+Y6M
         2hZUHoA3Z3oupKC1YEeIgPtZBj17b1Roz2y6CROs+BtVzlSW0sXE0fzEKppfp9zmih+h
         a5sTT7XJRGkwW0ht4mqP6APg9zVtySMs/qnXGN4cwLQB8GhjP90lE0KJbhZHbHvU8FFq
         M1tyAUTdMr2mF1+AGhG0UzJOVMbb5w1mSIaqPNN1BC3bBfc3hQXTjt78GaN3xO50A4Ja
         2AyKsB/O4lxaG3MMsmhoRCxXiPvh0BhgQjfCAdzxLlDxfx4oE0+U99c837JgaCaUC+lA
         M2Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BFfcs4KEII/l9DMt0liYIjZ4bjL3fXyRiwBb8Ia0Evk=;
        fh=LRbIuA+Zfxv+Fub7iVrW+ZYOndDnPnWI/HdhqXlU6gQ=;
        b=BUtWyIPQcVLnGABxsjeCgpsd78RCftyxTpKJ+YRZdXTRrp4MFZ3rTBdis6j2CqCAtk
         tTTETWd9D9zghIJ4IBmw3K/A4egSTVN+Or7Prz+3lupdCQroMOj0VSi+a65Fdr4wN16e
         vOX4o/mByG5MIIJylWooDSJbXDLgWnl8/WkP6EyfdU4Efypy9Cx6pPlFyz8SGZrLiguY
         MEl4zPhsXau4rxrGzB26V+IQ1sTsQOsRVZSgnp8pHrauo9ZLSnKIhyTcMAnt18Dqre0p
         rM8gbl7rMqBDveGj7lycVQ1eT6tR04TErvuaw3ItoqMWvJIgNaKie9yZYngS9LLdg8wB
         joZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1785512057; x=1786116857; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BFfcs4KEII/l9DMt0liYIjZ4bjL3fXyRiwBb8Ia0Evk=;
        b=pYFGeRB9RnqjRzUUskmZAxkOvLw2G4W2DEdJignGULmGS/QEkMiDDoke4tk6O01SDX
         o+pSxtNAQleHPwFagqby7QhVE708AKPg+jVLwRqk4mbjG7xJHndg8btJzuN0n5/GSpoK
         icIJqXie7D0/hRjaVud8bXVhYNOpFPbxQzDx7IyoPnCNNg409U9/1KTUbxpEl44Y9ATD
         bNmKaNeRhbRaXgM6Gu+bdEYsXLeK1CJfoIVa0d93rSrX8pweifxGOlFgP9QH+aBRKHZt
         Beacbap7K6/wGDrM/oiWiFybKU9Z+wGLkyb6xFdga3144xHKV9JKM/ohGF7+HufP+E0B
         FDUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1785512057; x=1786116857;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFfcs4KEII/l9DMt0liYIjZ4bjL3fXyRiwBb8Ia0Evk=;
        b=sCLEAPWmZ3twjP6IMOfHxT9IoPIBtdZDb946X04XS3nW2ZQ+O/dl/SJo2Pp6Ro0acu
         jqEDpEC2L/bLM+2k5/Cw3R76CdzezEdP08SK7W9aO+QGOfe+GP72Xp12etivzCbzXsXS
         4Zr8tl3B/Xjhca9hZQo9UNFap6/+bBkI9Rn1n0qgHijaPA7CVoB1IyJ8Eek/pL1CI8Lm
         0tBbi3lCvhBJlcoGxB5eOqa+3AjFZoI6fZ0qWJCA05lVEPLaUipDS0x8KguFrCq3Z2DZ
         TbTyDBXhdao+a6fsrGwzoktAmeJWka3KqO6Y0FgEsCnYjzmKreQy+Z9OW4nBEAwafYMW
         gJTw==
X-Forwarded-Encrypted: i=1; AHgh+RpODnHwpKeaVENNUauJSNViQA5+yUKe38ZSJvYF0IDaAlpsNr1DOLRLhUE6y9PHINx04f7J@lists.linux.dev
X-Gm-Message-State: AOJu0Yw90m6uv6Nt8y7MH4I+XmquKli8tvq+epgVhGRBxKuFMbM3SwvL
	uA3LnJwjQA0MpAj9M4gS3ngV2vAYGXjlmYGteUIu4r8jd4E+KPI2VFy7UhIJfiSfIu3H7kh5ZPV
	XF6L1YF+SKde2B2TMPEVP/BblwXJG6KM=
X-Gm-Gg: AR+sD125g4xQ56GnAtWP0isE5Xzmkh3eLpQYx5qiHXGZadHpIrptfrW+ZtXMm567hX5
	T1jO046zj4m/CuSMWI/yZ/iJQGIR795rOMML16G/tcs7ytHwiCUvsgsbNeAf5CGzAoEmaS5BTYU
	wve22AV1uKa/5jGLrgqr9K0AIKsBKV/PA3+DFFRdlyncQ6kczxjvfHozFHL0L6znRSa6aIzRuDh
	FhSp4+gb5dMt2ozRTauf9qab+JqLnIM3+M8Is9HNL9DHF6hXPJfgNPU3NOGMfxvpvpdI1dkv2y/
	MdVm66xmZGWxIgQKT9rhIY1l2fP3LhKHsN7pTCw4t0o=
X-Received: by 2002:a05:6830:6690:b0:7dc:e336:c828 with SMTP id
 46e09a7af769-7f196d2337bmr498830a34.10.1785512057291; Fri, 31 Jul 2026
 08:34:17 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-5-avagin@google.com>
 <cc65271d-f582-420e-b8cc-86776d206cd7@intel.com>
In-Reply-To: <cc65271d-f582-420e-b8cc-86776d206cd7@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Fri, 31 Jul 2026 08:34:05 -0700
X-Gm-Features: AUfX_mwB1GNPC5TBHRT-m_o-M5Tbs_2PttCs8ESmxu24TPVSiBk5LVmSOOuorQY
Message-ID: <CANaxB-zyCQruM1y=PXpTP0uRNWUdUUBUH5xvjvkoDR2ZVqGYGA@mail.gmail.com>
Subject: Re: [PATCH 04/10] x86/fpu: Document reasoning of FX-only fallback
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jun 30, 2026 at 12:23=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel=
.com> wrote:
>
> On 6/15/2026 12:37 PM, Andrei Vagin wrote:
> >
> > This fallback is dangerous as it can trigger silent corruptions of
> > user-space state by resetting extended registers if the process was
> > using them but the frame metadata was malformed.
> >
> > XSAVE was introduced 15 years ago, we may need to consider removing thi=
s
> > fallback entirely or introducing a sysctl to enable/disable it.
>
> This reads more like a separate problem statement. I don't see any
> follow-up implementing either option here.
>
> Without additional context, it isn't entirely clear to me why this
> should be in this changelog at least.

Fair point, Chang. I included it as a note on the risks of the legacy
fallback, based on my experience debugging various issues where this
fallback masked bugs. We may leave this context for anyone else
who might be working on this code in the future. If you think it should not
be here, I will remote it.

Thanks,
Andrei
