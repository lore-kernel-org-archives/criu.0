Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D813769E0
	for <criu@lists.linux.dev>; Fri, 14 Aug 2026 21:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.208.53
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786741264; cv=pass; b=AOUG2Eywd0GulCJsHGoaYXe7oKzNYGPYhAbD+p/PuysVyPQEhbq2PKU8sr0VyzOkfd1lmOntjfcPQObpfyB8CKFmRykZc2kB5E9gPAjcqt36xZ5qhXXaQPoP8zjbDtT3Ptkfr+8gZyTqI3XGQ3gsf5k/bwnBMrxf2NV7Aejsju8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786741264; c=relaxed/simple;
	bh=zbux0tRep8ftoaPMR14RmKxo7xN/Dm51fl9Be13ALXs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=CFRJC/gJwLReItms7CP3s/C3kYm6JEynbLjKS2cAhVVVjsRwApMK39+mn2WxzgK5Ngrh62hEkO1gG1V8qRzyzrgeq/hgx5heEm05vGaxrZ1LfkP8/YzGFPY6I40Qth43NM/ryMF98UUZJ5MnPNviqiKA0hvU1SSa60v5YURroaA=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=MAFEGiXR; arc=pass smtp.client-ip=209.85.208.53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="MAFEGiXR"
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-698b78c05b0so15234a12.1
        for <criu@lists.linux.dev>; Fri, 14 Aug 2026 14:00:57 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1786741254; cv=none;
        d=google.com; s=arc-20260327;
        b=MzLL/NBoWn4jZ2LfwIekbqws6LEYpbpuTgYOAqZC+b858+FHtJvWjq1GQ9uzZMxvce
         P8l0W4ZzFc5XgW6j/Sg2uVWMVrogq3GD4DVPzWTwpRdxc8eNJR1YWEX3A4+fuFPD2xK8
         hXUX5hdDvAW7xFj3j1D5ktg5f6232ZeEG30bEHMPSV8izHwTQwNCNz0nuUEcCVK42UCO
         wVgqdQdJdk8FAmd4syAKJgkqNCwq0mAWNDEwZo6mQ0KTjrl3gcQ68ymNO/nI6jYzOGBq
         FJAhcKs8zAiyVeUEa0rznkiRkjvOYIkGa1IQIq+ob0CKvfuuGCHxJFNNXFb9B2IPHv+l
         ijJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kQnLA/7zw7IfB1i0SFJC1D2QvwfPaIMdFCUDEGIuAT8=;
        fh=DzJ9DxlGoySYe6fCuSkz5SvUbdkM2j8uMYhD1juAGnY=;
        b=OsE6vzo+R+2P1YG4edK6hndmtbkXX5bM0yETl1X+EEp/XlkEWjZz1aYu0uWTFOM5or
         YBbCPOKQ+d2XL8TtMU4JRjCLRYKB2W9tF3UjOUt17U9ied6MoFWjP8GfnhrIyEGzuUn0
         5HdNTa3j5rjZ7Jr9OFGpKrVDtUj8lreFyaaT/7OXHWLk4sj5gKIy+YvxDJN2yAy6RBSC
         QrzFlTMjcFiYkmiF5k8K0cN5l9LA4mGiAjm8j8GO3ROI9D5PG9M0CSu6yleLqSZ73BDA
         UuJKWhzBmVEogBW2Ar9YQ2A2qJw7q1zxxemE2yM4GQenUJkuYXcZeI/VQZwwwf+faZ7e
         liWw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1786741254; x=1787346054; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQnLA/7zw7IfB1i0SFJC1D2QvwfPaIMdFCUDEGIuAT8=;
        b=MAFEGiXRMyjp+9qzTuF5yjpe8150DIGkJD2FYVs7zrD//srG5NmTD5ytCLKpK5BaMZ
         5x8i01d4TXnSqYGfuPaPdrVNaps8RGTtzIMzCEGEQMZF/KxmLEGz1GoYOiO3CO07OvoD
         vGe9TzPbOL/tfkspZMslJ4ZWz2/EQUfhL3XRlfGFI8kMcDtxMPOcr10lCJtiugCUSPby
         bUh0V6Ym93B3mmKJ1v8lwYvv9+9t6V5Yg2sso9p2GpK4GqmddiJfHEm2EcMnyxWxLkPl
         ESSlQVHv3ucGQu6ClcFe4s7gfntusQYeCeqd46ASsl4fxM2fNSqURPv1Jts5U/1ZPxun
         bhdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1786741254; x=1787346054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQnLA/7zw7IfB1i0SFJC1D2QvwfPaIMdFCUDEGIuAT8=;
        b=bKZSP2JRPbsFvJ0s+BJO4U5ytVSporQQWB3zM9a2SuyykHlbIDKZiPNZ2ke9d1vOps
         oNTM2/ppqZ/TuUvj2QNzQeevukz7k0wO7s0pB4MrGgIHfelDXXqdXeM+I343yq/J2Qgw
         OhgWu5isU7QSVVor+uQ3kE1z8UouErGmkSFKwl+D7YWghy9UlngVgZZ8oyfap/M80rOy
         VQrq9q1xtXszbgqwWAqf6s3wT1Ag3rYAD7AwxXfIGrXlv1+yYPpugFL/T9ydm3A5/OTL
         zD7w+srD8WuUZ7WZ8JROqvmMCBbE4Xkr9AU8kQLiUpElEIiVYk5VgMfhrxGik1/r1e8p
         1K8w==
X-Forwarded-Encrypted: i=1; AHgh+RpG47ImBN9dfNTO3MHr+ncVxQZ13sVDRAc1fzvS01bMGluE8/k1i+c8UsE41KyIS9wJlwfE@lists.linux.dev
X-Gm-Message-State: AOJu0YwQRcHy2WDcFU6mTGtr9FwSogzXlyhVQhj5of+OfRVbU0XCTf3z
	owrGY306zRCbWcG/Rg5miuaZAxY8nNBTxt8WCGUHuJXocqIliJSv9WYL1kxgnYCqt3uExXn6q2R
	bnJwP5rYctofV0rtxwTTPG3bQeuuK0IAn9Tje/CBf
X-Gm-Gg: AR+sD13pG/0vxknF3eFnKEjVw4j5te4lhqKzSMrPjHmeD1ibcK/F0766xOJEYgKRDCp
	IWZVMNVVGDUbUTCvYJIpHvvFLMvtI/pobrBpHiXqh3c/8oPPoCyhfC2lWBHiaJZWw36ZLLlDr1P
	GKHYCaaGdb/5CixbyQ7dyt5wEXkdYUzc2zuBlxNr5WvzPbRj8u0FXf7oDuzoy29NEs8/UG+wmez
	o0usemnnc3LdIsX2xnbFXKruc/bOhIkOL6OoRIcdwyjRCNcn2t1OTzFbINPL9Kv4zOnKR61as52
	0X2fXKQxRCKq2wz8cuMZmDTOUVpclBRU8hWlYqxXhupBHEZRMEHxyQ==
X-Received: by 2002:a05:6402:a6c1:20b0:69e:98c8:e958 with SMTP id
 4fb4d7f45d1cf-6a38c9bd2b3mr12936a12.7.1786741253960; Fri, 14 Aug 2026
 14:00:53 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com> <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com> <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
 <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com> <CANaxB-xp9wfpmueemd4vz13h0E7yWHNCzYtNG5=W00oycbuGVw@mail.gmail.com>
 <CANaxB-w3m4jps=SWH8Nw19nFRSnvAhuiN=FtpebYJcULB7NXUg@mail.gmail.com>
 <1bc74033-ba54-49e1-b548-6742deedf1bf@intel.com> <CANaxB-yGA+vy5TiKqAOfN82EeXEcgMWrKrYGx-A6Tw-hJ_GEpg@mail.gmail.com>
 <0be62adf-a225-4c35-b526-6b216355797d@intel.com> <CAEWA0a414V4=y4Ks7TjNUGV1R7vQCo82vRcb9_iQbGaS+C6ArA@mail.gmail.com>
 <50bcc6cc-39c7-4207-aa0c-0b1007d97b30@intel.com> <CANaxB-wEO47Yhv-QBuzOohTWMjkofRg2O_iV-7sF3rcvpO9QEw@mail.gmail.com>
 <c551319e-6c79-4659-a5fd-55561b1ae0eb@intel.com>
In-Reply-To: <c551319e-6c79-4659-a5fd-55561b1ae0eb@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 14 Aug 2026 14:00:38 -0700
X-Gm-Features: AcwNN1Wxojrdgb6q-JU-g-CoRNckdXEah5pJ16fX5iIW_ugw2R6h7XiFSAcUw5w
Message-ID: <CAEWA0a7ZPk4anW+rk-UXMGRc6QwF_E8D4v-B8Ud5Y0q1W8f4tQ@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@gmail.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Aug 10, 2026 at 11:06=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel=
.com> wrote:
>
> On 8/8/2026 11:50 AM, Andrei Vagin wrote:
> >
> > If we decide not to enable dynamic features when restoring state from a
> > signal frame:
> >
> > diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.=
c
> > index 083f03d2d002..e2eeb85cc0cd 100644
> > --- a/arch/x86/kernel/fpu/signal.c
> > +++ b/arch/x86/kernel/fpu/signal.c
> > @@ -64,6 +64,9 @@ static inline bool check_xstate_in_sigframe(struct
> > fxregs_state __user *buf_fx,
> >          if (unlikely(magic2 !=3D FP_XSTATE_MAGIC2))
> >                  goto err_setfx;
> >
> > +       if ((fx_sw->xfeatures & XFEATURE_MASK_USER_DYNAMIC) &
> > ~fpstate->user_xfeatures)
> > +               return false;
> > +
> >          if (fx_sw->xstate_size !=3D fpstate->user_size ||
> >              fx_sw->xfeatures !=3D fpstate->user_xfeatures) {
> >                  unsigned int xsize;
> >
> >
> > Then when a process is restored, we need to re-enable all dynamic
> > features that were enabled at the time of dump (restoring
> > fpstate->user_xfeatures per thread).
> >
> > However, ARCH_GET_XCOMP_PERM only gives us the mask of permitted
> > features for the process, not what is actually enabled for each thread.
> > We could blindly enable all permitted features on all threads, but that
> > is not ideal.
> Couldn't be staged for the review?
>
>   (1) First, the above change with this patch
>       * This can establish the semantic - reject from restoring a signal
>         frame with dynamic state if not enabled (not first-touched).
>       * A checkpoint program would need to make the required dynamic
>         features available for every thread. While suboptimal, migration
>         would be possible then.
>   (2) Then, follow on with further optimizations, potentially including
>       the new arch_prctl proposal
>
> This would make the two approaches distinguishable and give a chance to
> compare the implementation complexity and costs.

I agree. I think that is similar to what I suggested previously,
so it looks like we are on the same page.

>
> Then, since these last two patches grow more, it could be an option to
> split the series: the patches before this could be relatively
> straightforward, while the more debatable changes could follow on later.

That sounds reasonable. I will send this series earlier next week.

Thanks,
Andrei
