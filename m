Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD25E573
	for <criu@lists.linux.dev>; Thu, 30 Apr 2026 00:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.43
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1777508929; cv=pass; b=CP/p+t/IPfBzhdzjYWbQcjzHgWzJl3hzplbJSeLVZ+FwPSj7VqEE3Awqsy5OCyq4dtcmd8Z15NtQ4V9VHaGUxWy5oKNbaV4SNLdR9X77t/M7AKAkd/W5yzIQaWOflE9p1cO+NaCWTYMPpSR0z24flRwwXKEX5t+S2aoqnVkb6kk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1777508929; c=relaxed/simple;
	bh=2ftKwyQUTO10w0p4XlLTgNdZkLtUGTvLoPBlLI1YUsM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=MCyRH6JTXUZXnYiVKOq4n/8AaG0gzqHTBXrFLPWoiTl5HsahIDPYwe+2aOJSj1x1tqN6Av6GjUTgXvcyMEIiyglRoh03STkYhmN8y6jlePdYrhA1jjUZGjs1Xl9sXvP0Uo0FDKokriRDsrTRvbNY2C2vp/8uRybbpCIDtjzxf/s=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=d1zS3qgZ; arc=pass smtp.client-ip=209.85.160.43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="d1zS3qgZ"
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-40f1a1f77a6so306880fac.2
        for <criu@lists.linux.dev>; Wed, 29 Apr 2026 17:28:47 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1777508927; cv=none;
        d=google.com; s=arc-20240605;
        b=KK/3U8tl0tkNTfnK82E0Fu+HXdwXEClKy1yh7wAQk0v9hQRxZ7izpX6GBwgKC6EVTS
         H2d5QzM1ZMWGSP7Y4eaBsKSlAxexmP5YXiq9XKPpswezzrP91UIs24bDEdOGoh2fXuqT
         eRtbsw/rk5Vs8mc/1X1+55xkdrt+38Ov6EH8JyoPyJU2gg+7Di/7KSAGE4xd88PAcRWb
         RAz9SbF03PKOJEJwWIo0wII7f99mp4BG8JE7BgCfsTdmeW//iQpSyFASJ3OoDWGpO5Sb
         JLKTow4e2o6LDSHmU19Sh/GmVqmHiitUZRQq0qpYlUgMy6U7qMLCwO/CgaV9nlXoS9UK
         fwug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JH3hr11S4P5ZvOMMt7/qOE1BZfjmtAau6k7ZWMhb4fA=;
        fh=EoaaSzjuorMOXwmzPb1+ks5XTY/2y01piU6394qYgdE=;
        b=QeLe59p36RNOm7s3YbH7stqb9RxZMDY36GQ8oymoZ4932Q/TOrdtj0BzKiZuEE5+tX
         hinyoCN5NJy0yiFC6WFmCo2YtRgq74WmIWG63RXvpmuVR6SxLaw6F6RR2gWwZvH61aKH
         C0xxGWKQgb+oIUJwgxS4UfpaQzqKGhVU38h4IsP4oER0ejX97rpnYEc8M3FDQmprlFor
         puorskAxREZGSBLHZoVdrNcqhroKuEhzYYV4nAM6NH9SgYUa/rTLJ/uAYZ5sByNz7VCQ
         CwHRZQU4WSZp0SpLn1hxCtanQkVfbzKuw3j3vUqeMOf7RGs6n3LoVKGnARbLCXInR5DX
         aN1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1777508927; x=1778113727; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JH3hr11S4P5ZvOMMt7/qOE1BZfjmtAau6k7ZWMhb4fA=;
        b=d1zS3qgZ4ZT9HCUK4bKvEe/KeZo7hXyALIsoBXu/8tjW7Lf0GeYclJy1PukxJHqzOx
         oWvBEzvJr/LHuGD0rl7hJ3PJsKqXpzDZFogZUHwIsI9wKBkCFG3wy7fGfmaH8sa0K7/V
         y/WbARyRefj9K0wt4Qs0DWKFwTz6Z4dvS3bWc798GOzd9njaq5OOkx3V1IKJUpszLAh6
         bI8U8wo9wpd8u6XNX148aZELYHbX8atdz2snVN6zj2sIRivhuolstvUNS/PiHWLMlBNi
         oVu/AON3ln2tMy8DRKygHKO/UVnt5woMgCP2jm+zIvNkKuItmf0TwwfMEapGW1/cw5fO
         rDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1777508927; x=1778113727;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=JH3hr11S4P5ZvOMMt7/qOE1BZfjmtAau6k7ZWMhb4fA=;
        b=hm2G+Mjvz7XR7/cR9C7Kga7nMprBfauBV22k+bBGBiK9hMIj1Jmsz1a0PJydkbTQU8
         WyeSRJyMfQD+ayDMaSMYCxdAvnFuAjsgBqqKhfk93xAGrjW4ZYG1KAKZTPwWXyDQOVPl
         37RvnARQRxdOsjV53lEFlLsiqcURt+9Kr1TkCBI+OXbx9LQ0Xq8sZvFJGTw5bNKhSOML
         +g+2E58bFJz3FnLgmDyyuf5nrZCAer3qFNAZDzkCx7jkzLW21BLWS/WOPLY0eQF5x+Mn
         aib1V9MwtgBe0xnCWBHPzlWhs2HKbDsVU9JJMQCENtmp1/FRClWiypFIuPndWg/8TQR/
         tYQw==
X-Forwarded-Encrypted: i=1; AFNElJ9vQJVWT/4LrLi0gjfReQdzU+G/0SAgb+rG0cQ8vXrVhPDEelVPd7T8irRiTtrgqVWyk0J2@lists.linux.dev
X-Gm-Message-State: AOJu0YwhX4PfYxoIwvLs+sKwWlmjeet42E4IUWfy+UthkauX42I+e8nr
	4Sr/D/k8q8NwwE2jEny+Nz6ivqDto9izu1UHQyQvfsr3CrkVhBwSYpW6S/4PxhWibw3UC14Otk5
	TyDxkWVNo5frsf/wiFzRerkdXWfv/YEo=
X-Gm-Gg: AeBDievIAZLQjuwF+TFlkp5m+2nkUb8rok9Oq+nIcODPHGRxCf0xcrGnV2H22o5Qv6J
	eDJjsI8JltEC73h0s7XVbw4bsiM+sLdAt1aR7WuoAftFiO6wjZIn/aHpnXPryzDIJqceq/LamNN
	yTyPEELg1hKTEyMFLVFYyjNmplFRG3tbcKBYUuOF5sgF58do9HRI1eHdR/kKTwDTmxWUTA2wEkm
	S1YDtwcny+4RhD47bvRZi6T9tPgEs80FwZE4hmptVN3IMUl33HllOaIuwJTDnGXSGeJ4zctoRrF
	M0/yaFBhf0mW2b+KLw==
X-Received: by 2002:a05:6870:3182:b0:42f:cdab:1a71 with SMTP id
 586e51a60fabf-43437e12c29mr245278fac.15.1777508926773; Wed, 29 Apr 2026
 17:28:46 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
 <CANaxB-xvGc1A3Ga_ASh-RZbh0+abxp4e4qbiPKcMJ5-5Wtzr6Q@mail.gmail.com>
 <3ef742fe-9761-4714-84d9-e72fabc5def1@intel.com> <CANaxB-y4wh3JYUctDMWVuuOz9ZhVH9RAwopPZQ39JfmxkjN56g@mail.gmail.com>
 <a1614b76-192f-41b3-a4e9-a4ce6816d745@intel.com>
In-Reply-To: <a1614b76-192f-41b3-a4e9-a4ce6816d745@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 29 Apr 2026 17:28:35 -0700
X-Gm-Features: AVHnY4LFNLnNTRp-9JNIjCeO2LcOT82LxI878kawXd-pRTDtl8nGbrVMJdKdNAM
Message-ID: <CANaxB-zRCvdEQ1K1dMbC0MpqQ=16kpnD-ds9jStV-OGUpnb_og@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 29, 2026 at 2:44=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 4/29/2026 1:44 PM, Andrei Vagin wrote:
> >
> > Enforcing validation against 'fpstate->user_size' instead of the frame'=
s
> > own 'fx_sw->xstate_size' changes the kernel ABI, it isn't strengthen th=
e
> > sanity check logic. When user-space supplies a valid, self-consistent
> > frame with an explicit size that older kernels accepted, and the update=
d
> > logic rejects it, which triggers a userspace regression.
> Sorry, I don't get your version of ABI.
>
> Eventually, XRSTOR will execute to restore the state. The kernel tracks
> each task's requested feature bitmap (RFBM), which determines the size.
> As describe SDM Vol.1, Section 13.13:
>
>     An execution of an instruction in the XSAVE feature set may access
>     any byte of any state component on which that execution operates even
>     when saving a state component is omitted ...
>
> Given this, the kernel must ensure the backing memory is valid and
> sufficient. So this consistency does matter.


We need to add one more paragraph to have the full context:

    Each instruction in the XSAVE feature set operates on a set of
    XSAVE-managed state components. The specific set of components on
    which an instruction operates is determined by the values of XCR0,
    the IA32_XSS MSR, EDX:EAX, and (for XRSTOR and XRSTORS) the XSAVE
    header.

    Section 13.4 provides the details necessary to determine the
    location of each state component for any execution of an
    instruction in the XSAVE feature set.  An execution of an
    instruction in the XSAVE feature set may access any byte of any
    state component on which that execution operates even when saving
    a state component is omitted because it is in its initial
    configuration; when restoring a state component to its initial
    configuration; or when XFD is enabled for the state components
    (see Section 13.14).

I interpret this to mean that XRSTOR will not access memory for a component
if its corresponding bit is clear in the XSAVE header.

However, my point was not about the CPU specification, but about the
kernel ABI. The reverted change broke existing user-space applications
without justifying an ABI regression. Even if xrstor were to trigger a
fault, the kernel handles it properly, so there is no real issue there.

It feels like we are trying to justify the change after the fact. The
rule is: "we don't break user-space". As usual, there are no rules
without exceptions, but any exception should be explicitly analyzed
considering all side effects.  According to the commit message of the
reverted commit, that wasn't such case.

Thanks,
Andrei
