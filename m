Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A2D3DEAD7
	for <criu@lists.linux.dev>; Fri, 12 Jun 2026 12:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.224.45
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781267772; cv=pass; b=k/dMR+bg8OV5RmeYp8JdMUpnW2JtJ9NwhiJv9KmLoL+GU+tVlNnMWJLgSmG87W8iAb0FLyTmBExoqBt+M0Oi9aCDEn+6dC1XOKn7w7EOO/JCIjVFOs1B6YopreLxawBy0R8ISpgEsumk0hLBYhijpJY45/4u+AOvYa3oggWXtxY=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781267772; c=relaxed/simple;
	bh=em1tu8nJBI1JZvxCQv1MwGCRTqD9+I36iM3nNTd5jio=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fBjqFdeCI5NwvX3Q1cP07E4TZfIM63bB21czre1aaMDwXnkx/4ifXhAJC2AS8HHFkBixTwHdZlMNAblmp7u31qGle+o8KJzaf2ctGWg17Xwbzsd3qd1Jq8v47I072u6qVzycqbzmIGKnlh2S7Uxu7jID+5zUDoCxD8qX0Sr1haw=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=miZBqAMA; arc=pass smtp.client-ip=74.125.224.45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="miZBqAMA"
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-660e9ea26b9so960400d50.3
        for <criu@lists.linux.dev>; Fri, 12 Jun 2026 05:36:10 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1781267770; cv=none;
        d=google.com; s=arc-20240605;
        b=Mqu6V/+ZLBzr+1RLZ5u9NqoRmyxmFJti3TaXcDvocRzFLVVJlBq1VS+DV+riOSoAJ+
         lWbv9gh/cpYU0ngc+bsA5QlIghVhiYTTHp1CD3LuC+eEKKJ1WOgjS95rtDHG4ey7lA4R
         KcTy/B9IQ/vA/zLWf/J6z2m3jv1Rmss8SyjeGwaAoluUN0BFXWRkce7vhjgW3Fx8s4Xz
         xKPscqyjMNn3Gv2PnJpfv8F2szRfeJbg8rg3btNrmjkJ1r7gQdGmHypSSKEXfZJNcNjW
         o0Zg3rKjnJaYr0NlfXhxXu8q+1ETZXWHtVGfS8pSQatFM3Kfa7cS10C6AbW9V+64MhhK
         hB6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=em1tu8nJBI1JZvxCQv1MwGCRTqD9+I36iM3nNTd5jio=;
        fh=ZEWtpX722zKnnxZ+VTV8fnALB7HxSOIU7J/uG8TWeJk=;
        b=H1WXdGh/Qf+dF5omMMThl/f88q4B1KgNq1SEV+9Un0AOtEt3yfXucGyplnm9fGqfDp
         I/VCV12WSuram6PgEsaeNA7QAeSKikHuTG2vuSDBY4ONTREDsOU/kr03wu4gZPvhE+5N
         Qcbc13sFhKYcXsmlRk8XAncVdMddPY4MCyRHpOVOYaDZZkMP8DAtL8+uk5jaNvD2SJnW
         Tavh0tZevjkRu53EsasNKW9/wVnEjnkxN9YI5NF1bTLZHgsg5NcmXYefHtvC31vM8rFJ
         wdm45bAJffGeb+zBmGwYgrrF907I+XCCW0AXYllxDl4oG7gl0aE+DKsfUnSoCa+qU7yp
         tsag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781267770; x=1781872570; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=em1tu8nJBI1JZvxCQv1MwGCRTqD9+I36iM3nNTd5jio=;
        b=miZBqAMASVlLVH4xcPIEmp+ZHsUi5K+gh30+Ki35NiyVz0L8vRkDFH++X028elUxxZ
         VywfGDGIf8GEUWcpem01msVyxvwGUZ67V3xK10/z6KKu2HOaUNaCLTY0MwvyvEB94VRh
         88oCyIKTKZzzy6vXpc5E1fNKzvt3jpM+bNqK4Qe3adsB0dWbvMK+zUHKqqkqXKpb5RBz
         WY52VKKqrZ1/D9AO2O0gFT8+ou0+KKqg8UxZK5kE1AfYHoyI2vVmj1+zHbiaMbx+LEsN
         W8wAF672oPQWholLCEoKpEGqpN2z3kLUGbjkIVMVaZCM27gGc4PUY5oMDdeiMfCeIkth
         LmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781267770; x=1781872570;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=em1tu8nJBI1JZvxCQv1MwGCRTqD9+I36iM3nNTd5jio=;
        b=Z4GbauZd6tVx3Gp4SFIfXt9Mmlr1RhVHLA4ZqZ0t3IXBNWe/c9hNgCz5fjh3FpQBux
         ahyjY39s4hcO3JVT+yJkDQbstNiA+2PoLmiwf/b5iIeAuWyzkggkNmN+1WJf6dVVcGcp
         851jf3C9TbjsGbsbVpNBeYBvFgOgSwjZ5kkbv6GWaFiY2Rfm5tTh1huB0R0Iuiu90tAp
         vjmo10zOgn8fGKCOCkQa1XgyOLpCBKWpmQDEE5ypnONdIQu4f90nlG65LyHw9TAbcjMj
         NxMCbiwiaUL0OzJuOeg2dVaytye8H9ucbWDuEu91Zppv4UeF/YGHJwEQaPmtdKr7NKYr
         ZF5g==
X-Gm-Message-State: AOJu0Yx67avVqMyVLCBAkVMQ0dQm+EtMleTW1fWBKowdDQIxJXxPy+SR
	SxwSSGODa7TtGM2lqSKC/dQ3uBG5yL+AxQrUJ6OslM4lLQdq+tZu2MIXya24fcQJkmnZzWEjIhe
	M8nll8Ksu7iHr/v6rQ41yQxElvLt+iNA=
X-Gm-Gg: Acq92OEcuvV4JAICd30Qu//ZZKt6/Sh46D4d/ui+6dM1U7lUlvzvxuT/O0XehvuPB1y
	sr+rXyVlrROl3oLxBVkv+BE0fY2BIXnPKByMMVb/r+e5N3oFd/BUAofmP0Zg/dXeAArfeywr0bv
	rS7PdtT0KvJ10EKNaEeCEcRTtT8bGNJ5e3WyakwqDzqcPsbKnU+MeohS9kR2xLBYvmsH4WoWeIR
	Ujl/oZ+fsG3KPOOdfEU5lLFmYsrRk/wYEozU2/XA2rQC9jcHiUzuisgfl2IEd02JQq1v+cy8ZR4
	V1FSph7vMbYJYRDVVyoKYyfanp3XzygRwMlbQxo0Hg==
X-Received: by 2002:a05:690e:1514:b0:65e:440f:552f with SMTP id
 956f58d0204a3-66278467c44mr2052586d50.54.1781267769755; Fri, 12 Jun 2026
 05:36:09 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260612052044.8856-1-academic1mathura@gmail.com>
 <20260612052044.8856-2-academic1mathura@gmail.com> <d86a4657-2742-4a8f-9984-ac4bd2d79e42@virtuozzo.com>
 <CA+QNo20DfeHOVYq4XgyCaUU4-3AYxh+tDyymjCD1DLkw7zytrA@mail.gmail.com>
In-Reply-To: <CA+QNo20DfeHOVYq4XgyCaUU4-3AYxh+tDyymjCD1DLkw7zytrA@mail.gmail.com>
From: Mathura <academic1mathura@gmail.com>
Date: Fri, 12 Jun 2026 18:05:58 +0530
X-Gm-Features: AVVi8CckxAGNtsVLuoPCWangJvdWseNuICLH3tyFsLcMZ0ni3zSSYQxmEhiE-2M
Message-ID: <CA+QNo227VE0j0eNxDwxYQz1GReq3fXmOxgM_PJ7rX7LBDQTCow@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] IPC: Added two new system call mq_recvmmsg() and mq_sendmmsg()
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: criu@lists.linux.dev, avagin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi,

I am resending this due to a mail server error.

I never tested in compat mode. I will do and look at all the points
mentioned above.
I will insist you to please do a complete review and kindly tell me if
any more such or any architecture specific issue exists.

Regarding optimization on target retrieval from tree, can you provide
any suggestion how we can minimize complete traversal required for
each time. if we maintain state how we know the current cache or
stored efficient node belongs to which system calls from userspace if
we assume many concurrent processes calling it.

Thanks,
Mathura
