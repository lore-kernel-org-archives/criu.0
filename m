Received: from mail-oo2-f37.google.com (mail-oo2-f37.google.com [74.125.231.165])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E2E3B19AF
	for <criu@lists.linux.dev>; Fri, 25 Sep 2026 16:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.231.165
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790355084; cv=pass; b=JCHvvMVJ9OGrDmF19A1Vho6uhCoY2G69Be3kXmLcrQco9TIz9mrLNq32eu2uviDEPscIXgWKB3rI7tI3FX/W5awYOab5r3831YsIaXTPlKF9h83qE5nd8kOUAHz+dts3LGDXWHF+gz+0ojlh08t6zEsB2Vay1Jh2OlraWFzXM9o=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790355084; c=relaxed/simple;
	bh=23wAQ5ZWAzix9d03eE68AP/f5zvLg5ULDLy11oTgET8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=n7th4mJKgF0LYj4pyhdoRmI9Jp3/plEJluUIxD4IQH1IZTPP7jK+x5j2ykHljY46gjcCY4kh8YuNLX3Aep3ru7yMXsQKLRFVbJUPWnWgOPzyMEMRo8cOaEil52FoH4CY9Jo/Mr3iFY/SeSho8GGYq0jo98mJQoD4T9JTcuXN1UA=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=RdaAeesU; arc=pass smtp.client-ip=74.125.231.165
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="RdaAeesU"
Received: by mail-oo2-f37.google.com with SMTP id 46e09a7af769-8175f76732eso680742a34.3
        for <criu@lists.linux.dev>; Fri, 25 Sep 2026 09:51:17 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790355075; cv=none;
        d=google.com; s=arc-20260327;
        b=XO8g7stvTcYD0L1sP2qKZpLAQQ/+NjBO5le+4lTQY5XniLxZpI1iNYkSI6PdffsbW9
         y84U+rt0Gjefan0vyEwWN9zqeJrcymPVUAXLjOATQkWEgPfOpk8xhSHLrheMgNITF7ZW
         TtWKscjH4gLVy0mpJi8S1i0bE5yvMXeL1hxTicu1PaP1XR7KgdqI2SbSTdk/dt9nacvV
         ARBzYuZBkH55R9zKks0coTGYzBACFzAyuhtZCYbWsVX3EF1balcxfxHLUcRVjNwAldZG
         Pzg35rl2UuZgYmQjFfVNR/XbFbJeapr9DIRtkPLxc//Fo9PJHvf7/B7kMH8Hk1vytc6x
         rV+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9uKAp4yPEgYO485eCZ0g5hxhWjiMqUr198N8wk2031E=;
        fh=hXgVDI8kNZcs8ZRqh6MFNXaTfxmtbe6hcDqPSnllnGg=;
        b=YG4WQsLnv96JSud+ROrZcMzAu7aVfhyDP2iO8IrwydkXwyufE6msjJXmIxHv45Sfm/
         XIMWcVqgDqRhc1vbEKnJnYHTSFT4ksqZ5w8HG2uw+IfMKOv0A7t4j5axTamIyIoFyFiA
         7ubvLNuojwDMzi6VTgF+srgDNkMnCvWRXZKgDtA80AQg1lRU13xFIXXIlL5g9Y8Zu8rm
         w45iL2WSdbG1V2oWqIw+o8X77nSpEqE2TQ7lpW5zv+BPPeDbJNo7n/QK4S7zAIi7+ZQk
         aSK3KzyclONxH/FSANypmlFQ5w8u76rCeQaQ1ZAvJrt+z+AUKflPrC0qoWUaDBieKkbm
         qF3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1790355075; x=1790959875; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9uKAp4yPEgYO485eCZ0g5hxhWjiMqUr198N8wk2031E=;
        b=RdaAeesUpjENA28LLZiHNh1RY8tk7Nwm5qu2sjMt/DtVX3o18S80o/JCvsVctpDGDa
         1FTR/VGmPfH0FCOm1YELie+yfOBUD762LymhwuG7MC2OdnoLxvyq2rcemkkV6E7Zp8TA
         DmvOjQio/mdqGZhndO3B5RflH5kdn7BM6FFzuZfPfqGPN17c5MKW5TznCY9jGSjb3QTG
         QQFrL5E9peTUKg1wm5b7aroh70TKAEFoDCS3v0nTx3wPNzZr0zRRefoGwbFQMOW+Y4s+
         DxzF7drRR0g932/FbyW6zM6KhcUtF6VYOZXF2Zu3rG0hVrFCJ3Grv9qpsNn7zDxW6g7E
         +ypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790355075; x=1790959875;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9uKAp4yPEgYO485eCZ0g5hxhWjiMqUr198N8wk2031E=;
        b=P12ByIEBDNvfdgDt+gopbbDCbqUfcCRM6yu6BqnCMHR221efKY52tnzDadHh3PlTmK
         T/SSqMLQN3Q4u1PU1RaAO7Boq3wngd+0/ATsNZNqF6gXUOk88oKDz0/wMPylFCY09tFf
         SgMa6N/uWCtNcWteUwkVPgmTNQ+Pm0TtaNYpco3dWtHjHHn6MkOH/uLvOayHq7qecQHL
         AusuPM2W7m+3rX27qbPB/N3kDFRnXrDdewlKwh9cyfeJjtGSUogPL8W3VwmWRtOFOZBr
         5QiB7/XIH3VMhx3P1+t8y1WjS2AYk3EZHU6mdlmZVv+UGaIkH+nk7LYz+Z/4bJTLMPwN
         82ZA==
X-Forwarded-Encrypted: i=1; AKwUvByp5k89p/FHgLqPKOyrtUHqiC6IkCq8fh2MGA1XS0LT+BlaJzC4jaNGwsukh290t285R9M5@lists.linux.dev
X-Gm-Message-State: AFuF++n2tjJgOABlpsdsoz1l3WBXOLcjmhj5lPevkJQWVsGzoQN8YwZF
	C4crY9CXVboet7VgSIvmWS2YbLadIfdukqyb2Xz/Se7x5z96H/yoaF3tCy2WwWDXVvpb4eq3IVU
	ZCuUjEjyq6FX9deTy6E5h0VsSigBYsUM=
X-Gm-Gg: AYBFou1NrDZk12ITXMsTG4Jhjym7i66sjlc4EPMpfzLngsW1CMPwV9jbkPFzs2eCIqY
	RtOC+pTxPq7Lv8d37cTRlbN3gYO6uH1XSiGtuzjWRzOB0CyWrfNlrVcir9G+HTlipV9Q1H2QPjX
	oEN5/e2+nqOuh003/sXmpfEoN+T/y9Mc5qHSbxUlWJmQpv1O+BL+bXRPD+MixAwD9Y7eXJhcWWm
	BPtKcc62/dH5utua4Vx3gxjSOeNCU9LQ5xbr31RQriaUhvNM0CrqkG+5do3rvlOeJVDb3YnxLVt
	tqzRC1Y6V0BT567r50evhK1z/7rPpke8na/kLZTtY4kdGnI67P8z4l3NBYYMq2oy8w==
X-Received: by 2002:a05:6820:f025:b0:6c7:7668:a2a9 with SMTP id
 006d021491bc7-6d43f2c6ce7mr6782198eaf.26.1790355075127; Fri, 25 Sep 2026
 09:51:15 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260924210121.87032-1-avagin@google.com> <20260924210121.87032-7-avagin@google.com>
 <20260925040215.GAarXyR6cUzn9OH4ZD@fat_crate.local>
In-Reply-To: <20260925040215.GAarXyR6cUzn9OH4ZD@fat_crate.local>
From: Andrei Vagin <avagin@gmail.com>
Date: Fri, 25 Sep 2026 09:51:03 -0700
X-Gm-Features: AclHuK-sn1-sqTjJxX0ASMST64hvgy9ihrDudc6Me32wqncqjDg-lggnEp2N5Ag
Message-ID: <CANaxB-yxzmDr3K4qQ+f-pVyUOjn8jKJeEydR7adi5N+_TiFHZg@mail.gmail.com>
Subject: Re: [PATCH 6/7] x86/fpu: Pre-fault only required size of xstate buffer
To: Borislav Petkov <bp@alien8.de>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 24, 2026 at 9:02=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Thu, Sep 24, 2026 at 09:01:20PM +0000, Andrei Vagin wrote:
> > diff --git a/arch/x86/kernel/fpu/xstate.h b/arch/x86/kernel/fpu/xstate.=
h
> > index 38a2862f09d3..c73cf2444de6 100644
> > --- a/arch/x86/kernel/fpu/xstate.h
> > +++ b/arch/x86/kernel/fpu/xstate.h
> > @@ -55,6 +55,8 @@ extern int copy_sigframe_from_user_to_xstate(struct t=
ask_struct *tsk, const void
> >  extern void fpu__init_cpu_xstate(void);
> >  extern void fpu__init_system_xstate(unsigned int legacy_size);
> >
> > +extern unsigned int xstate_calculate_size(u64 xfeatures, bool compacte=
d);
> > +
> >  extern void __user *get_xsave_addr_user(struct xregs_state __user *xsa=
ve, int xfeature_nr);
> >
> >  static inline u64 xfeatures_mask_supervisor(void)
> > --
>
> Hmm, so which tree are you basing your stuff ontop?

It is based on tip/master:
commit 2edcfb3bc04385e287ebc2408be2882842bf6111
Merge: 3a7bb97db232 c9fc85f1e44e
Author: Ingo Molnar
Date:   Wed Sep 23 13:28:15 2026 +0200

    Merge branch into tip/master: 'x86/tdx'


>
> Because in patch 5, xstate_calculate_size() is not static so you must be
> basing it ontop of some tip/master branch from sometime because tip/perf/=
core
> has
>
> b84c96283684 ("perf/x86: Enable XMM register sampling for non-PEBS events=
")
>
> which drops the static qualifier of that function.
>
> But then you're declaring a prototype above in the header while that same
> patch is declaring the same prototype too. So if you were applying ontop =
of
> some tip/master state which has tip/perf/core, then you wouldn't need the
> extern.
>
> Weird.

I started this series before b84c96283684 landed. I put the prototype in
arch/x86/kernel/fpu/xstate.h because I didn't need it outside of x86.
Then the rebase went through cleanly, so I ended up with the duplicate
prototypes without realizing it.

I've sent v8.1, which is based on tip/fpu. In this version, I moved the
xstate_calculate_size prototype to arch/x86/include/asm/fpu/xstate.h.
This matches b84c96283684 to avoid the same problem when tip/x86/fpu and
tip/perf/core will be merged.

Thanks,
Andrei
