Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D293352F95
	for <criu@lists.linux.dev>; Fri,  1 May 2026 21:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.172
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1777671764; cv=pass; b=sFp5vA73Pl7uJuuC1BGiNZu9IEgwmok9+JVqn/5F5PDqKDWXUpp+kWVK0pKfHRrZRNUcPZ9tfswrpix9Ewfxd3PjqEfVtFZRw/k/abaRzeOJCOqhJiNmXT5RgUptxF99QTsLIkBDprj4deb3Gxl4KN6AmLFcTS1lUrJGZSIsjqE=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1777671764; c=relaxed/simple;
	bh=WgieTmvbToRKceLnsndAJ7wIQelP+larHzbxN3yfFXs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Pmvfw5ZZ/nQGD5yFgAvPNh8Iano0cYfd41yo1XoLLNDj25iLSM1JXrx8uvrrrmHNTOGign/N+KbNGOhTi7ThKJnSECGEXD+CizU1JK6Yk8MFloM1ERF0mErrSYTfqcqm65KjyqB+LHAcN/Y0EMWkK3GVJ+65A54oqAZ+HyghCug=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=XsUP7Ski; arc=pass smtp.client-ip=209.85.160.172
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="XsUP7Ski"
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-50e61648f10so26011cf.1
        for <criu@lists.linux.dev>; Fri, 01 May 2026 14:42:43 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1777671762; cv=none;
        d=google.com; s=arc-20240605;
        b=QLLq8cEHkySCogk7ua/aqngBO02QiBK0GkzmhsoEVpU5PKCVgV+9sWsjxXHwz3V3yk
         uHBSHtpUI6XM4kejqr2Yfm/PnEDfarZaev5mgHoI0UJwJ/9BgZ6AAv8FLFEjV3xA9L/G
         uDQPBH9nl2iRaMGE9b6o4+rD2Z9wbo/2S+ZDLJTk+JJKw7Hhq7yLOXY/RwhtusJlprlc
         UTaMdr4hvQu1LDvJhzznpvJTRcHRyUaoiU1nWKOgfuGW9qH1OlAhfJHKT/lGU9SpLV1g
         UUUaWg6TazsMa+cvC9L8bzRO77Gvkbd4aRh3nGmlceJmxHEGYtZ2MTs62Tn+V5zz06ZK
         vDNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WgieTmvbToRKceLnsndAJ7wIQelP+larHzbxN3yfFXs=;
        fh=9kcGIzCZwIsMkBIBD1lT5JGVxHpDCAebUPf1GrH5nVQ=;
        b=QPuQeNvwcFEyV0n9eWosCmEJMT/pwHsPnzHn2YnyOB1+iPGVhq6bR0BzK8ihBvtUuU
         aHft9m4pJPvxTxpXjdf2nkwW0FoWUxwXDspin3YXbHh1gdi0nPDrIsH0gJvs3Be1maz5
         s6/YJUWy6YxcgbTFPhJ3/qe8WDKGaPU8iq0ZCm/rCbvUMw8j79cHMWlKtDkBkF91ezlL
         0r5lRlCzZxS9bk/ekaU4RvO4qAcr6XHOVIy4iAwm6ZQNBaBW8xmsvTCzFRaENWSRT4gA
         Qxhfl9XezY6I03cLcY4RTo8Ven82Zlc0j/Jk3hb/lOh1sRl3BJbQFXRCUnwvy85LPTyc
         Su2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1777671762; x=1778276562; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=WgieTmvbToRKceLnsndAJ7wIQelP+larHzbxN3yfFXs=;
        b=XsUP7SkiCbR+7Q1Bu78b2/Hug1bwvx1tlFQ5cT+H7FCDm9vPE5t/lEOQNCbhrIYJqF
         xtsPmiIZ7S/ZEaLNnkUAkuKAekeiEhRFRaRVV2X562YTcmmtuzTlRFxf3Czm6AVKX3Y4
         kjKzgFbv13M1wVDK/X6wP1IDTGUEyoPikb9o2lMXvU9kLa0i62nhFI/cB69gD0fRy4EB
         8VYM2L99wi52kWzHOs3Vd3mINqA5+L9rflSfMljNtwPbG+wjr/v6E4HZmi+G5ik3PhIF
         ksz73Z0W85T66w+cXztBhByywOzDrYAzGccsqFnh2UdCHJXfIJ9689QkkTcY0tGLJZwz
         i1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1777671762; x=1778276562;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=WgieTmvbToRKceLnsndAJ7wIQelP+larHzbxN3yfFXs=;
        b=IsL46jEjbWZUHFWHtRK9PPvYYCeLChHrYmQa4tH6nOen5QKOJfgLqQK8m5WA+fgAMJ
         Sh7yYdHwMkepDR9TAxUFVB5UMk6YyXgcP75jaaYuDEuyxUOxhE5exKP+iICl8PdgW8Qp
         J5LR1FuB4+xmmY4tdkYuafcUz0UaeK/DHG8bcUR71MbLl43Rurnb8JGDwFEKdrZuXgyf
         Js/MJNu1B12SGJiF6HjoXe/VyfYRPDt+JG6D01xEecSBRlrR7u7vPiNp4MFw/ENYvJvO
         qBKWnPtrVfNntfnREU2UdvtlOAds250s+FvMAqfYuglqQ6v2TJWYb4FnV5DNyY+JIB5w
         /Udw==
X-Forwarded-Encrypted: i=1; AFNElJ9EwHuyK+Nv626OI+73aFkYVdPHI/PXuVgZrcVUeN/1LVWRTUV2Cn652guqtMEHe9LZY2mz@lists.linux.dev
X-Gm-Message-State: AOJu0YyQeyX9ZjzRqJFZimlZfCj2KTusuXoznJCV135UFGNAinSOkB/y
	PFeiWloNU4yogKpsZhJFAMP/jTYtaEOYZ2k5X5XnJABWEmq5J8iRKqIETlQObSc08Jwycfy/32E
	RtkGDey5N+UxYlWtqLf9ulSjpTgygOJ8TW6C8160v
X-Gm-Gg: AeBDietgPLilNAs3Ex5ErXfbICdCeyMkF2BZauEscUF1+mDPaYnbClbcBvNvhOTbal4
	YM3T8+WamN1i/5YBzS9oeeEfpnRU1zWudmFuYwYMd3VnuKjZduUIau8G53ME1F7xzRNeiZtz341
	+JkMmxdxe8toUOhkdMpxLZO1MDLED9SiQ7bRxfJvANOGd8+bRtfiXuIqo5aSC3d1on/dGmMEK4L
	awHJGLkHTyQqZGm5WhETxCASlh1a1CYqV6uHoeyhJ6JsJ8Nm3HnCUjojKyQuLUwhmMRf+cKB275
	x6ZzOpyn8xeiB3E9+xyURzKYP+uW
X-Received: by 2002:a05:622a:588a:b0:50e:595d:164 with SMTP id
 d75a77b69052e-5104c0212e9mr4331911cf.8.1777671762037; Fri, 01 May 2026
 14:42:42 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
 <CAEWA0a5zwHKP51V90A3J960e3o3pdVkSUMYwRJaxiD-fkP-JcQ@mail.gmail.com>
 <02a4adb3-8829-4681-b170-e3a2f44bf11c@intel.com> <CAEWA0a5=S+C2pdViHPWykvG0Dj4hbuKFVhSnEzpPWoyOh4oAnQ@mail.gmail.com>
 <c4fab3dc-1627-4775-986e-6b3ea52e7c36@intel.com>
In-Reply-To: <c4fab3dc-1627-4775-986e-6b3ea52e7c36@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 1 May 2026 14:42:30 -0700
X-Gm-Features: AVHnY4LBP_Czb472Au1AODOL7utJzfO0AmVPjXewZaYTSg5I8ZleemJycTHN0kg
Message-ID: <CAEWA0a6nhZ1nXCLeiCdnKi5SjUHiP9w0jO5wuTwVoPO_JYd9hg@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, May 1, 2026 at 2:04=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.c=
om> wrote:
>
> On 5/1/2026 1:50 PM, Andrei Vagin wrote:
> >
> > This is a different; here, we have two different CPU vendors where XSAV=
E
> > layouts differ. The XSAVE layout itself is not the only reason why migr=
ation
> > between Intel and AMD cannot work reliably.
> When saying CPU A and B, I didn't intend the same vendor but x86 in gener=
al.

My point is that the reverted change broke a significant, real-life use
case that the hardware was explicitly designed to support.

It is the responsibility of C/R tooling to ensure the migration target
is compatible with the source. Enforcing a magic check based on a fixed
offset does not provide additional security. The kernel must be prepared
to handle "trash" data in the userspace xsave area and manage any
exceptions triggered by the xrstor instruction.

Thanks,
Andrei
