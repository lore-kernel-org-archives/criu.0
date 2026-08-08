Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D182D9EE7
	for <criu@lists.linux.dev>; Sat,  8 Aug 2026 18:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.161.49
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786215069; cv=pass; b=CYnbyRt/8Q5U2XRH07hwbUSxsk0v2aoivC8UI5jRIHpJtAiO/AFCLX2xf6ZeVvKzkbbjFSDox+2qxO+wT2ISdKImlOWR2zDHbxfpI3c0m0aPttiivZQHGLTLNp+i4rXz2hwD9aqf4O62Kgcwv9eN3CMZrIHRJ4pBkzfv4o34wcc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786215069; c=relaxed/simple;
	bh=7ZCmc8lEOtcELINGXh3CEQarIN1Mp3+aOfgjDtEFdXU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LZLBoBUXj03gudIO/S4WD2Hk76vnHi0CZvWrWuzZypNeZs/BHtHleVvsLLbYtLblWj61mgC4okaBdrXeebBaOalCbuojG3d1g0VU3mg5GfTG7bhd9urdRn0RyXVQ2LK50kGpEuVbO6/nFpGiYbkyD+kvJl578nvhto1mdBpDyFc=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Uu8nZLg7; arc=pass smtp.client-ip=209.85.161.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Uu8nZLg7"
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6acbf97e9a1so320594eaf.1
        for <criu@lists.linux.dev>; Sat, 08 Aug 2026 11:51:07 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1786215066; cv=none;
        d=google.com; s=arc-20260327;
        b=lYI2lFO1jyW1KRkrvmmvBM60CEbjgYgqOf+7iieJFd71wEGpuJt7To4Xxatw5T9vZ9
         odDTyzLjkbkfzd4JU7PFL8VPfhQap+lpdnYOKU1+twuESi/cj22GC0HdQQmyaTNVW6JU
         XOoFDwGuu3Tq+II9xpuhamwSLnuzOTnaQp6xO5XOAliAiDkCFoQMn5v7XUla90D0bw3r
         9c9o36wk9CEAQegcMDbzilWRsmN/5chTmbXblwFv7exjtMRRE0hqptu7UV2jIKi3Ezd3
         WZCGJL5E6i6OouZQImv0WJRcKDIuJtBzCYjjNBYNhXGumuuhlPQQ2UIU2oA1E26GKp/r
         sLxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zTrXs9RQPDGfVRycIS2uaEKI2lUumdgo8YtKhZvMaUM=;
        fh=yiQGORnXr07twY67pvaICmc7A8WrUj0dxZohxsdz+RE=;
        b=kHAvNX5Xud9PJ8yaWxnzNSusIrKBbka6CPEqpepmi9c6qLmzBsu2so5xSWLTfBb/jb
         +ZF+/Z2YJ4bQS8YmP9sQDycFAh3jfPjaLLNhSpnrIeX+W+b4Aff/eukxHbHWS/hRiEKJ
         W0srr6UHpP8B0vV5bmkv/oL5D2+GQX+YhvnHCa0a1IhwV8JA9uxH5/l4HrqE2SAjLZFK
         A9OizUstzESJbyn/g6RQysucncing8pxVYQ2xo0Ir9rLPYET+EDDD2lneM/KacXm0hhG
         n5vSAfmk/7CxHk2IkafZI17kOSWeUqig5KLPQkeb5z9M/BCcagZH/Rh0VGysNBK05AcB
         Hjow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1786215066; x=1786819866; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zTrXs9RQPDGfVRycIS2uaEKI2lUumdgo8YtKhZvMaUM=;
        b=Uu8nZLg793R0adU5DRXAdJFiffFxZZQiMbjClDdA+HlBVLIk7egS2eXUsA2fqDVh8n
         g0TJhRdx+Q3GEHZ0WB30QVqCm0n1uGD9e+awCkyUy35iyymmF0plu3pjECLYDuWgijOU
         cSlH4LVZeRlaAPpCg3BUMJPV5+JfnqQ+1/tbhPB8X9vZK4tXk+HSlLNBwR/E0D9h8YHJ
         pzJ2pvPql+Me/IQSscevertqWbZAUgzWfS/A/G2WXPvdTNjcS7DPN6bS1/Lt/qF8U6pY
         dTXaqyM05831PJ/V5HlFbwd+SkgsUAxG8PjezLj/DeSKaxugn2Ig56xgX1yRC67cdCxH
         refA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1786215066; x=1786819866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zTrXs9RQPDGfVRycIS2uaEKI2lUumdgo8YtKhZvMaUM=;
        b=BW8Iut2yyYY2NhRRdC6pookCc4srHK16bWEMEln5rRKWLPPdOKGE/Y6hi2ZPscX0G5
         kwF7DqKz3K5kRnIjFpspFaz97CPTJztaICDN1FcyDWxiL0oOIcPoALNyhE3rjVOC9yiZ
         9WnNgwooFf5IkVHu1UoJsI24HL3qYcAqg8c4ViC5Jv2HTJBKu5VX/t44U0Z6PG4tdN6k
         Cg4r4jwUQwp1Rt/UI77/8EgLuxOsSMpOiZ6GPyL3WOWuqpVfW1/Q8j/9rSIxqm8B41ek
         1d7MxC61ElskwUg7VcoVcYTJSVUkCzHiiArTg2gsM2wDVr+v6jzg/5fiV1iYA95vinLm
         wj0Q==
X-Forwarded-Encrypted: i=1; AHgh+RpeHHoh3dTSv7xkVkirw+576WBVLHxQv128+d9ENXB9LTCkW4thxvMmGMiZ/U2ZX+xVnCI2@lists.linux.dev
X-Gm-Message-State: AOJu0YxqZgsNMMNAj8Hm2Qi04I47/Lsbvm3XdZ0vSfXhm3fD3mMx/QOL
	jG2HMeNGMkhp/ujI76wM/P8berg4+71zMVarvivaM2UfCZhaXzT95wGZK7Ywq/n1ITdS8UZIkr3
	XS5tM8GZqPHjrD/xyVXdrRghdMTIVgs4=
X-Gm-Gg: AR+sD11EKGRX53dt6osTwb191WhrGG5eus7TL9EAOrovLZmXgrNuC23s5qgActzyx2I
	xlQ8sYt3d0gJttWD48kwLlP1gK6WaorY3iMw1vds0w+gqkZlFnH+jRW1ICcLGGZq8+ky8FqMfog
	tgqfHen9gLSgfOePnPiPZjYeVrXLTgik844F6iatWbbx/0WXMltsDaWLpY8qkPd/Ob0WM/4wuFJ
	uHOYMDooAJJnPqdScMyExSHoxKhJivd5ipPC4aO/73AslhSJRfcP0HXgyNa2d9a4RUaQIUIG/wu
	44kzj6fgpLfAx4NHTj67O2IoHHFXWGytgmyN5b537G7ymaGE6yYBBFU=
X-Received: by 2002:a05:6820:c3d5:b0:6ae:9b39:68ce with SMTP id
 006d021491bc7-6ae9b396aa6mr11321469eaf.24.1786215065054; Sat, 08 Aug 2026
 11:51:05 -0700 (PDT)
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
 <50bcc6cc-39c7-4207-aa0c-0b1007d97b30@intel.com>
In-Reply-To: <50bcc6cc-39c7-4207-aa0c-0b1007d97b30@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 8 Aug 2026 11:50:53 -0700
X-Gm-Features: AUfX_mwSCXwsHvvWL6-_xm3GsFNjIiVMT8OePkEiuwvvHEZ7QVIV-ZRW9iODFSg
Message-ID: <CANaxB-wEO47Yhv-QBuzOohTWMjkofRg2O_iV-7sF3rcvpO9QEw@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Aug 7, 2026 at 8:05=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.c=
om> wrote:
>
> On 8/7/2026 4:12 PM, Andrei Vagin wrote:
> >
> > We definitely can trigger enablement of dynamic features from
> > user-space, but the issue is that userspace currently has no way to
> > query what features are actually enabled for a task (the kernel only
> > exposes fpstate->user_xfeatures through signal frames, which is not
> > viable for C/R).
>
> https://docs.kernel.org/arch/x86/xstate.html
>
> -ARCH_GET_XCOMP_SUPP
> arch_prctl(ARCH_GET_XCOMP_SUPP, &features);
>
> ARCH_GET_XCOMP_SUPP stores the supported features in userspace storage
> of type uint64_t. The second argument is a pointer to that storage.
>
> -ARCH_GET_XCOMP_PERM
> arch_prctl(ARCH_GET_XCOMP_PERM, &features);
>
> ARCH_GET_XCOMP_PERM stores the features for which the userspace process
> has permission in userspace storage of type uint64_t. The second
> argument is a pointer to that storage.
>
> Do you need something else than these?

If we decide not to enable dynamic features when restoring state from a
signal frame:

diff --git a/arch/x86/kernel/fpu/signal.c b/arch/x86/kernel/fpu/signal.c
index 083f03d2d002..e2eeb85cc0cd 100644
--- a/arch/x86/kernel/fpu/signal.c
+++ b/arch/x86/kernel/fpu/signal.c
@@ -64,6 +64,9 @@ static inline bool check_xstate_in_sigframe(struct
fxregs_state __user *buf_fx,
        if (unlikely(magic2 !=3D FP_XSTATE_MAGIC2))
                goto err_setfx;

+       if ((fx_sw->xfeatures & XFEATURE_MASK_USER_DYNAMIC) &
~fpstate->user_xfeatures)
+               return false;
+
        if (fx_sw->xstate_size !=3D fpstate->user_size ||
            fx_sw->xfeatures !=3D fpstate->user_xfeatures) {
                unsigned int xsize;


Then when a process is restored, we need to re-enable all dynamic
features that were enabled at the time of dump (restoring
fpstate->user_xfeatures per thread).

However, ARCH_GET_XCOMP_PERM only gives us the mask of permitted
features for the process, not what is actually enabled for each thread.
We could blindly enable all permitted features on all threads, but that
is not ideal.

Thanks,
Andrei
