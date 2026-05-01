Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAC83F1658
	for <criu@lists.linux.dev>; Fri,  1 May 2026 18:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.82.42
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1777661105; cv=pass; b=uzZFqsyNey1AC2GXUukhgKmvIuYcsiZfBd8qLgpjJD6NlV33Or7W39xSBZDY9ksTBE4+/pfK8yRxu2MOdeoxJ/k94aWsG3586nx48Z5QULR7oEbQG3Z15VjizaXbmKazRrKZ5y6DOlDhkUwHRTYroGkc2qaNonj5HIcRdMcXcvk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1777661105; c=relaxed/simple;
	bh=y8JApZbbblyyxqwWAbL2Lm0l+Wn6ap7FN9cMqj6rFno=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=roJMP8M0ZPhL4IjHbxyxGGKM5Xe9M63mjvo4bckTK1T388ny6RvcS0lz4stswQYhpAunpDMqMZjIOdRDCYDhZxkdsYIJPY6+m54H+IWkDBOuOEChQgYVpiO1dkmFnSzyt+SRX8Ee1d2QFiqHZCxgTn4WZHGTxbpxYE++4ncTmzM=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=golLfWNp; arc=pass smtp.client-ip=74.125.82.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="golLfWNp"
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-126ea4e9697so1758c88.1
        for <criu@lists.linux.dev>; Fri, 01 May 2026 11:45:04 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1777661103; cv=none;
        d=google.com; s=arc-20240605;
        b=XC+vaB7X2bfnkM66dsmZLtyWSBnWRmGHhj8OImMXnu21ekEbkwfU1qxmuPJCWgdG7d
         0nQhaVO4fAf1mjJ+/v7etQdZBRqyghUVwXrbsbgkWdWsltXKpqitjJbAqZF000HY8KSp
         Wz/PFeCn+VEw67wov7a3YnF3P/oxMfAvcXl9/GsQ0djDtIc3nU/6EXZ+4AYa4LIqC6dZ
         32NsafozNOFRtU/NmjxuCVJq+MPP0Zk+mceirh359YlM0gIf8HkVN6EvyzLK7ySPIzMz
         p8Holcc6tiUo6vl50hWpECVqWlC39k1DiEBo6CEFRA8uw88h6nRfUXdpFABeRF3rgofP
         hySg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y8JApZbbblyyxqwWAbL2Lm0l+Wn6ap7FN9cMqj6rFno=;
        fh=kZSOIZdYpTuRGWIDloPkOgZPMn4FL0yzVWCV5eSPrV0=;
        b=brB43wOH3X3JGERQSWQ1Zh1WUzYrexoDAb80uA0IMMZ+pJSHR0E7XRtMggH3XtjAmx
         AIvqgdG9C6mXkA8kAKxM8uFC7jpCEvp9iYMdJr1/SKIzJxKk6MoIe6n5zKBXy1esUjCQ
         C4Yk38xjBdkA4wETQC/Mb1uA1NmmFC2/7O+S1SJAV0iOehkI/WRZhE5xNuoeKfGjA7g8
         ew7QtkuWDjV22Erdrpb8W9a+36P0VHbC14w8ByvXkFjdKuCpCGSwvAefy9D5MYWfzu4n
         zi+mH/n7STLRLv8cQU0eqCGP3XVOswcNFfku299v3WBzTMCMI6ZCodA/TKF8c+YDNFTj
         Xuyg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1777661103; x=1778265903; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=y8JApZbbblyyxqwWAbL2Lm0l+Wn6ap7FN9cMqj6rFno=;
        b=golLfWNpt99cw7XgbImsFswUVzi5ce+ge0dAGJyqXuEwbZ6dBCkszE3bTJItcyNb1f
         9j+1V4QRDDMF4zKVFiKtC1NPRf8A9HVJtN54Aai3af7YjFDVDWiEmzQ3S+Y8jCD/OLHu
         +V9iCD59B0xFhadnve8FNiB6tG+hX20wf2guV2tlUnBjLHkSDe98UQFf9boeMvnksqJ5
         vRxoRs79aISLjoAXfTM44CLLITTZM0LyUMpO6wTJgSQhWKEru/OAgBl/zmJSmoZxJtcJ
         5I+n1koqOsWoeWTz+3/TGRDYU78YPylUbeX3WrL8Kt0Zxzne7wCDnGqfeTrWwcsPlYTb
         xIhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1777661103; x=1778265903;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=y8JApZbbblyyxqwWAbL2Lm0l+Wn6ap7FN9cMqj6rFno=;
        b=YLo8Nhn7XsT12qKeR+LLrtD2urjMzuEkXzahMNPL7WPyUQLXkckWBoKe106kx4f/xc
         iDExa2DXZ6Z2CKbN2vImIR+gnGjSteqdgYn29JtFHbOk46KNyP4rWu7mrrMJWdmVdZEL
         Sw93/NL40jb9ygPYbC8VuZ331REhR71IYMhuF3RIyiRfjvBN0gb9/X2wfd4am2+T+ZEq
         RPBNe6gaKKGco2AxpMko16ZvEZQXt3agaZamZJxvCDQlzUtku/sdya12CQtYQ5Yy+rka
         COHqTpo/sfn8ZCBlISGSSJ0XM56lUK51INaTicQsYqZ7cHcB7BaF+JPlTHVW9fBxRWLu
         3oiA==
X-Forwarded-Encrypted: i=1; AFNElJ/YcIby/3dXrZ4hocN1i1e8jifKpKEuS5DEbobjRaxmNOHPxuB67lUOou215WI95IZgPug3@lists.linux.dev
X-Gm-Message-State: AOJu0YykId0zSm1qgpUpCkgpeWCeN+zaQhnnB5Oe5i2BtPd0g4mpQLDZ
	LiAP4xzJ86j1ORALInLnjAbXIQa1A21swDOFSRJVOhiPk7zhP34rqkRisZS7peoBYxe8g+5+aPp
	szV80bTz23v6d0QexMgV1/qUEM8XFFK7t0NXpYaIo
X-Gm-Gg: AeBDiev0cO5cd42JQnNwZ+hlWV08RKPMNsRfnqm5O9U64ViEUxhKFuiN+9LA7xPYhjX
	Bpt2jx+QbNOytbobmUUo4VjZwEibmvTi7dGsaKBrW6l21vz4TQjhBek48Uhj5GntYnz7CumsDiF
	qmcLM723fEbed4si/U1mwuZlBVaAmzLtTsr+6LmXK//gkWBQ5nCxvry1lsZcqp6yF2MENhUHDfW
	cXZA5AVfg6aAZcNUEFZ47bImiArqiYTGoERwWXdGuMwbdry0V7NIZZ8vn8n3F1xJpOVOHpgL1mQ
	sVNgt9Otvu/MCSMqqDjnnIb1c9Rn
X-Received: by 2002:a05:7022:1b0a:b0:128:e4d0:c641 with SMTP id
 a92af1059eb24-12dfda8d22fmr16489c88.19.1777661102744; Fri, 01 May 2026
 11:45:02 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
In-Reply-To: <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 1 May 2026 11:44:51 -0700
X-Gm-Features: AVHnY4K0jflN9sHgtdZPpJ1my8yZ3lva3UfcNzS_XcohnR6f1jM2kLF2_2cqSIU
Message-ID: <CAEWA0a5zwHKP51V90A3J960e3o3pdVkSUMYwRJaxiD-fkP-JcQ@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 29, 2026 at 12:26=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel=
.com> wrote:
>
> On 4/28/2026 5:06 PM, Andrei Vagin wrote:
> >
> > The reverted commit broke applications that construct signal frames in
> > userspace (such as CRIU and gVisor) if the frame's xstate size is
> > smaller than the kernel's fpstate->user_size.
>
> In the extended state area, the sigframe embeds the hardware-defined
> XSAVE format. If CPU A and CPU B support different XSTATE features, the
> layout (size and offsets) differ across systems. However, within a
> system, the layout is invariant. Userspace can query CPUID to obtain the
> exact offset and sizes, which effectively defines the ABI.

I've been thinking about this more, and I believe the claim that XSAVE
offsets can differ across CPUs for the same feature is inaccurate. The
XSAVE standard format uses fixed offsets specifically to allow migration
between different CPU generations. If a feature exists on both the
source and destination CPUs, its data resides at the exact same byte
offset.

This design is what makes virtual machine migration possible.
Hypervisors cannot "translate" XSTATE data hidden in guest memory, so it
relies on these invariant offsets. The CRIU case is very similar: when a
process is in a signal handler, its state is saved on the stack as an
opaque block of memory.

If a future CPU uses different offsets for existing features, it would brea=
k
VM migration. Backward compatibility in this area should be a requirement
even for hardware. If we look at existing CPUs, they follow this principle.

Thanks,
Andrei
