Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1792605023;
	b=BIlJ/wah9iyNUNVyCI4DsWV9qlyUuJuPypFf7YjZM0U/R4p2zizZREpWG73V9zXSvF8Q
	 IyFa7gxFc16AsjmOegnq6pHJVtJMCM9EC3+/tiARg9FdIjehhRuIQMs1lpKWHcNSNrrci
	 hWRn8wajgQdtRVFNGvA1dmnPxZhdJY2oLWtkWzngLUrWHFYH1Lo/l0l4hBbT9234Q5fPU
	 G2529RT0V1O7Z0L145R6ZRzkwqCV+Jblmz8I0Sh2XwLSzHQCJqBzHX556vXcu287E21Hb
	 /P6xxyQn1z3EP9BsKHfdYvk/xTFNet6XoVBSFo6YXzrFN6FQZkxLmJg8B4tI4vOT02g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1792605023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N57awaxA+dkCeAGkVjUy95fS0W5jW2cIwLYJR17RYSU=;
	b=OHKkRil5YfTGnZ+r6iPOcYFkjWjgrq0rxyiyZpCy66xeHtj657MOQTqrDmvYbmn9da4l
	 u42We5McxcS7Y4LQ20vFjTyO1TGTqSAXsv2AW2JPjslqBK3j6HJf4rDGfBit+sZYhSabK
	 67Jv8nFls4fOoMNT+j28jYlO9Vc9qdBpF4H3lvK/X4KOU4l7MhSBAKRuPLecDPISz0aYK
	 +uZqWRge/wuceK87nk/3v/uo9jdMrFMqdKfBlSQokzCRh1wrn8/6e4JyNXN1eNGhOROxa
	 sedNDt2ocDwu2fWd50/bjTemuE6gP/bEKwqPIzdM9Rq1kT+32FQAUd+rqfGUeY84IJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20251104 header.b=hxJWlcvI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61752606A323
	for <criu@lists.linux.dev>; Wed, 21 Oct 2026 17:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61752606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20251104 header.b=hxJWlcvI
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8479f46ecd8so393433a34.0
        for <criu@lists.linux.dev>; Wed, 21 Oct 2026 10:50:23 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1792605022; cv=none;
        d=google.com; s=arc-20260327;
        b=hcwguVh4DToqIWsOSRunh9xY+Xwomwc5SKfgFR+9TjrrKakkAZD6uu1xVNTTanO9yh
         Iu7EwVsCjxraLN29oBLHx//IIgYppYmCt1dPP08JsS4bsGDVPuhS44pSdU5WKsJqcXPd
         Eqj3MNvWeSoaAhjaTbg2qkbpPio3XSCuW9nVubDJi5arVHCO2sWlTu2ATObgYpe07Mjf
         izhUyOwD3531owhdLENiNK2qHiv4uM+Jbqse/U5kbWsaE7Esvc5kaeuKVJ72MYSaIj2i
         Yv6GhIUwTwsyw1P21C6tMEjz5rjWZXWq2pf32x1dg5L9GeTokQJi4jpzXdyVJT+v8lH+
         WkVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N57awaxA+dkCeAGkVjUy95fS0W5jW2cIwLYJR17RYSU=;
        fh=+03WclLk5aJzLhvMN+h/dhOU2yriZJLC8SbsMcVPREE=;
        b=eneUzPU+rRp4TEmdilbZ65ztF0zlpAP1TVfJcnoV0RjSm4z1sscr/UwIpObPX+HQL6
         gvFBmiFadOlvZrZ8wRIW5gflBYS4HZkjg3T0awxq3vf+lLdIiRDrFaWBRe1297t40kOt
         DKR2+/J/01p3AMU9IjzRVBHXnYSRgcgL4JVNhEHYocnVVu70uBW0u1wAPDghlJftJTNA
         fGv0e9098QQxYmV97DlBe69L0fDiaUZosEPfz0KjTd1jawXeZIPpn8qChmht3HWygAKN
         PJNAsd5efTPMXqs++egO3PQZ+KYDXw9Ozyy+8geXqT45tsRDTNge8xzibEVd0fpVOqCM
         A2qw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1792605022; x=1793209822; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N57awaxA+dkCeAGkVjUy95fS0W5jW2cIwLYJR17RYSU=;
        b=hxJWlcvIXR9Ac2e2zCSm0oFJfVwwDVp5z0LeO6+ES76+fjWhJrehW2n2ROFIIAyXj0
         +DWyvQBLxeIWeS8ceH79VF9XPEWIoYxBHk5ZKVFtMeFkExQwzW9S/aOtZP0hi9ydw9Xz
         WXBE1B0zUP6ZZoVq+lLqT7s/WLw24WpFtsGD9oGjKL1E1W4Jg89NxcbN5LXsYxU/fXiy
         lsh7Z2A7jqiEM4AbEldA1o5R9rlOf6Dnyg2cyA9Az2acKV2YtpXd0tN4ziXuyltQJvzt
         U2H1zZ2R+gnBnubYeQ2N1URXWHAKKl+Q0gv6YNYMzS9Ev7mp+V2rcmRRWLvLLpeoCbjj
         f8fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1792605022; x=1793209822;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N57awaxA+dkCeAGkVjUy95fS0W5jW2cIwLYJR17RYSU=;
        b=zPApdIguR27O7J0HUmRUY0QFiq8iLTofDNorM+GmXMGhv4OyhtQVq5mMqbjXLlgNmo
         z4GM0BUFGRUNqOhmoKy5d/p9/A4pZvRaqjL6OodGwZbsX8viMuKag8Z/0oPslLYUTAYK
         cHLeV2ObugSy8noEnK10koZZk6pPLkI8vL7Dh3EwiCfbzE8rskTvu9YQVbwmoeOrUG7s
         H4c91o21cjHBmmhmWKO/UKJqrINq2Ya2sBQyJR8nJlvIVYkZ6I3P5kdMzzBVK1VtoNOi
         h//cBL/4co9HkrE4gTZprdEVdz8A9iDTRMlV5uWa2+AgANwZQcUFw/GuEJOCoHnwDof2
         DWIA==
X-Forwarded-Encrypted: i=1; AKwUvBzWlsami5CXyaBLa1DmwJblhRZQAfwswWvVqLUk4LdQznM3+I9XOX+5gU/hxcICqL4+GoIP@lists.linux.dev
X-Gm-Message-State: AFq9FYI/N3yHFlvu9uwYDVCzj1VhN030OOSPPJhFxk6dBgwkFXbZYJIw
	JkpE+efTkU6zFWKI8+FLUAxEHCOMGsvSiaUh0i81jvjADMAqZdxjVtnv8EEXawtlD6YME1ITRfS
	JS4sTBL+1Fq1YOFKW/BI8XQw7TskrNcM=
X-Gm-Gg: AYBFou0HHn0iq7hMjiw0DE3n668qjX+FryP0z2spMaP3P4a3CPiZ30wOJ0/hOxn+vuD
	qRpI2wC8ZL/ZjpXec76hZOZHbAsY4IVuo+9Asx26BkDx7yh27ve59IGHOmGkIJETWtlLrYHc4bq
	hx4bZ5GDJgllVbvCBC4AdDdspA+hfSdgoCv5rmBYAkD3/1dGxNsRKqv708FeJ+qYiTc8T/c4MvZ
	KpRTelMn1hafnmDh/ET45b2bjsSZnXLKBUD10fvY0vy/Hoq3a3E2IufIscg/gaDOEwqR0AD4c/G
	Jhj0mCksvj/0Q4q+DwPVtmdrPVAQuHMgGReWvgYl1Vc0ll+SkWPrg8qGGsOdNNcrDGcRs/jvNek
	qOv5ibtHr5texntkBx8lWYihEklqoVjQ/gC6wpy6xLuc64TpU7Tzdm5UX
X-Received: by 2002:a05:6830:6d2a:b0:843:ed9d:1535 with SMTP id
 46e09a7af769-84d08e11d78mr2095087a34.19.1792605022209; Wed, 21 Oct 2026
 10:50:22 -0700 (PDT)
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Post: <mailto:criu@lists.linux.dev>
List-Help: <mailto:criu+help@lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:criu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com>
In-Reply-To: <20260929232621.3745312-1-avagin@google.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 21 Oct 2026 10:50:10 -0700
X-Gm-Features: AclHuK9866WT9FqtkwpPHjFKwbyXZFYzk2m6LRY-owq9pWpIpLbdTCQ4WDRj-oc
Message-ID: <CANaxB-we88mTkgX90LEvFdBsLD+XbHChODJJKmjPp_M2_KJtSg@mail.gmail.com>
Subject: Re: [PATCH 0/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andrei Vagin <avagin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Sep 29, 2026 at 4:26=E2=80=AFPM Andrei Vagin <avagin@google.com> wr=
ote:
>
> When a process is checkpointed on one machine and restored on another
> (e.g., via CRIU during container/process migration), any signal frame on
> its stack carries the xstate layout of the source CPU.
>
> Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> buffer") enabled restoring signal frames created on CPUs with a smaller
> xstate_size than the destination host's default. However,
> check_xstate_in_sigframe() still enforces that a signal frame's
> xstate_size must not exceed the current task's fpstate->user_size.
>
> This restriction prevents migrating a process from a CPU with more
> enabled xstate features to a CPU with fewer features, even when the
> process has not actively used any of the unsupported features. Because
> the actual set of active features is recorded in the XSAVE header
> (XSTATE_BV) and validated during restoration, a larger xstate_size is
> safe to restore as long as all active features are present in the
> intersection of frame and task features and the buffer is large enough
> for them.
>
> Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: "Chang S. Bae" <chang.seok.bae@intel.com>

Chang,

Could you please review this series? I remember we discussed adding two
arch_prctl commands to get/set which FPU features are actually enabled
for the current process. I have these patches ready and will send them
soon.

Thanks,
Andrei
