Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B569A25392C
	for <criu@lists.linux.dev>; Sun, 14 Jun 2026 14:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.128.176
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781447882; cv=pass; b=qMO+iHqzy6U+2U2qlkkOdUMEMUq5ssZRwippgqtbvYFY4MUmxJOc5+g5w+iJPDME+m7ICz5nd5B6fZIqifbtfAisTN2uq+RTfQsmICEiajQlBxvZ/AiwYAc4DRLLIUiynX0GXpdsXIUromA1ZZnAHml6LMK32gG5AKZhPgvFo+4=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781447882; c=relaxed/simple;
	bh=VEJUnz+VI6rtWIGq+0JUTMe2VPP++Q1pLs0JSOsK0Rw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=D+bI00WOguDQI9hMCYQKJooOoL9ny8iG9vHvgAS9PZ5ovF5VF/I1M7o6hU2z9Gdjg/0Xj5Bu05MxtCs+UXozbnCDzo7wHYORhgt4MzDKtxYl7kfFP4FLJNYzbxt8ipcOOWFZygcZkKp8Xm4mXPMZaogr2ieYKcTHzAPLmCBGxCE=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=kCIeDtRc; arc=pass smtp.client-ip=209.85.128.176
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="kCIeDtRc"
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-7e2fd65f968so23701817b3.3
        for <criu@lists.linux.dev>; Sun, 14 Jun 2026 07:38:00 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1781447880; cv=none;
        d=google.com; s=arc-20240605;
        b=Y32RkjbdRGNNHyJXyYf3uEjRWCS+P4kCa6IPlmyhZkx1V50y7N8H4sDmTsHdVbJPRC
         NhmlDILCr2bGcwyqQJ8RafGRgMpK2OX1rS9t4+1j0YAWsPeWGloz/fOYQkCMNRJBxVfT
         YcyBDHHwRnBCmGsFXFFoGoauO7eBdJ2E4bnavD4R52Rvp4VzZ8+w7hVTa58rv2MWU6Dx
         WnopkIosW+F9j4Jo0pdLfYKjx8H5ZdvQk0takJTFdziGSQ48vEenr+7bK8LtV27YlcSJ
         2JrQMzvwRI2cZ7pQN8GVQxqmn/rz2JeqpxKX1x6dQgcAn2yz7TbxzUKuh9DWmqBfwy51
         PR7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VEJUnz+VI6rtWIGq+0JUTMe2VPP++Q1pLs0JSOsK0Rw=;
        fh=ZEWtpX722zKnnxZ+VTV8fnALB7HxSOIU7J/uG8TWeJk=;
        b=PDzQTZQGNSxo+ugUuRLKXeSuUOE4tpOGIq6iTGhUhC7PbkG22jwI77WJ2ebkISpjvF
         8P+sQYEphdasUo2LbT6FplN9PP0x7ywpDT5EUgqu2JiUJ+2lRtdWy1ckykOMLK8BW078
         XXEzCytp5NPHRBj4iyeOaxGw6kQubzPK6ZeYVbzEl/7VIxXHIGlBimsZE0cwSNT6M3lo
         gsD8QQJ4+gQPZmeusYELrN1J6dnyhyvIQv3vjErZeWftqfrFZYDBFuvXp7xEoVLB10GS
         Ttz582Ya9fVUaVwOZvgEO5yxF00LEqRV8g9FKHTtaYiOxtMcRW6QhM1bodCUTciTepvG
         ysvA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781447880; x=1782052680; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=VEJUnz+VI6rtWIGq+0JUTMe2VPP++Q1pLs0JSOsK0Rw=;
        b=kCIeDtRcGSYlq9wY2hoBisA2Jq5pD9kZPyUhtttJaNcvYHjKshLff3iQG8G8fNel9k
         oTfzG59+xaB+Vqio9caOjJ/B8lYw0qdAmRAjlTE/3k4nBbl5u3tCa4sFU7uKQPe979MV
         g7rDACjDwjDeiDrlvTX78zc/uznsLwi6VAVTcoWWDERyTxAtGtL81JUt0d5v84AImXa+
         5rTyUU0GZpScYIWkxeSKlmpc8XUAR2P4siF9I0A5XD1iwFfW3wbDC1LVfrSnOV+EKhVt
         iA03NDcjFkkobZQG4lbtMw2ocny91e9MTDGwyvCOA5ndds3um++KD0gcIsryxwpwd8GY
         el2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781447880; x=1782052680;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=VEJUnz+VI6rtWIGq+0JUTMe2VPP++Q1pLs0JSOsK0Rw=;
        b=P0p8GDUAPpcRx8ts/VdlLND/C7vQ6r5kIjBJHQrBfwWdKx+2uRTtb6aKeQZPjMoP5N
         IjwoXU/mTW3czcIfJKzXbj+Eis26qyytzbQXGTwpbuLrsqPNZWUKM9w9C505vGYn7DhH
         kvaBCsgBJsBBL/d5bhCuNAgHiasXMMJTJ7V7feKekuwAwNuirElXLpWaJCRbZEsmDYSm
         K9MAPVw1FJYSgHW4EiYo/LmDNZJKlkXKrIZZZNm6jkCbvkAPCUiRIHR8agTD0TRU8xGU
         wkItpbLQOE9yAr8icHuqFZYJCo/YZE+D+hT2f8canWav+i0MlKG+NO+doI9nlxaRC1Ph
         PGDQ==
X-Gm-Message-State: AOJu0YzwBVpVzphSQLUZPBPCY8HCu8ns5oeKYHE/EIwipEfAvH4NRRG1
	soHuJuk7ZOXQqIsZmlSDkJaA+VM2dHgLpWIYbzdlAAW9NTdkHxwM73xkGCjHtYbgGcLfJBj1WZH
	eCrvbwmFZ/mAPOPAt70dy9WUkrgj3gZM=
X-Gm-Gg: Acq92OFwkZULxH/qY0hW0V6l2yq0rWrvFuPg/OIqevjFZg9vldeCy8hAsz3rKGwqHI7
	g4n9nL2fgBsqPB5kzT8MkUEl0BUmBYRcVFLSaCchDNpN7F1+G93Lzxe3QOJTaoKmK/Clg6uJhix
	xsOFjbbGSG7wSegkBQXkI8//hGCTU1NlOzIe0AuPfjxrKTjMBDIwBe0mougs/R9RHNexFZI+rGU
	WWlrj9fXOWzvC2leKyEDXBVhRVJ0ZyTr8bMp2JNPgcZgnFCJLYeSAzdJnZExUiXZcpOA/yUpud7
	Cc6nVoc=
X-Received: by 2002:a05:690c:338c:b0:7bf:107b:f85b with SMTP id
 00721157ae682-7f7b5f4a71fmr102637607b3.13.1781447879696; Sun, 14 Jun 2026
 07:37:59 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260612052044.8856-1-academic1mathura@gmail.com>
 <20260612052044.8856-2-academic1mathura@gmail.com> <d86a4657-2742-4a8f-9984-ac4bd2d79e42@virtuozzo.com>
 <CA+QNo20DfeHOVYq4XgyCaUU4-3AYxh+tDyymjCD1DLkw7zytrA@mail.gmail.com>
 <CA+QNo227VE0j0eNxDwxYQz1GReq3fXmOxgM_PJ7rX7LBDQTCow@mail.gmail.com> <c6bcebf4-670f-48c0-ae20-686bfd6e087f@virtuozzo.com>
In-Reply-To: <c6bcebf4-670f-48c0-ae20-686bfd6e087f@virtuozzo.com>
From: Mathura <academic1mathura@gmail.com>
Date: Sun, 14 Jun 2026 20:07:47 +0530
X-Gm-Features: AVVi8CfSEwpi6VC3Puj8W9CDZUGYrzlt_Tk9s2nPNIkxNnQTFy4rOJR71FqGOZw
Message-ID: <CA+QNo22ua5_nrZ7REx7fq58huAd2bbw0_d7Fg5tbh2FgRU2H4g@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] IPC: Added two new system call mq_recvmmsg() and mq_sendmmsg()
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: criu@lists.linux.dev, avagin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi, Pavel
so yeah I have some thought over optimization approach,
By saving last visited node to avoid complete traversal, we can not
hold lock till finish entire batch to save eviction of our stored node
so i thought why not version tree and monotonically increase during
any operation that modify tree like insert and deletion, and use
version to invalidate stale saved last visited node node but this
seems it not give us any fruitful benefits as it may cause lot of
invalidation that again fallback to complete traversal.
So the only long run average optimal way seems to be to augment tree
and achieve logarithmic complexity on tree traversal and linear for
list in the same multiple priorities by some extra memory cost per
node probably 4-8 byte with utilizing current padded struct node
layout.
overall augmentation seems great efficiency with slight memory cost
which is tiny in high throughput message exchange.
So, What do you think of it ??

Thanks,
Mathura

On Fri, 12 Jun 2026 at 19:22, Pavel Tikhomirov
<ptikhomirov@virtuozzo.com> wrote:
>
>
>
> On 6/12/26 14:35, Mathura wrote:
> > Hi,
> >
> > I am resending this due to a mail server error.
>
> Sorry, I accidentally replied with html and broke the formating.
>
> >
> > I never tested in compat mode. I will do and look at all the points
> > mentioned above.
> > I will insist you to please do a complete review and kindly tell me if
> > any more such or any architecture specific issue exists.
> >
> > Regarding optimization on target retrieval from tree, can you provide
> > any suggestion how we can minimize complete traversal required for
> > each time. if we maintain state how we know the current cache or
> > stored efficient node belongs to which system calls from userspace if
> > we assume many concurrent processes calling it.
>
> My idea was to basically just have `struct rb_node **last = NULL;`
> in do_mq_recvmmsg() and pass it down to mq_peek_index(), so that we can
> start the walk from last instead of rb_last, just doing `node = rb_prev(last)`
> instead of full tree walk. You should set node back to last after that.
> Only thing we should be careful about is that info->msg_tree
> should be sufficiently locked to avoid removal of last from the tree.
>
> >
> > Thanks,
> > Mathura
>
> --
> Best regards, Pavel Tikhomirov
> Senior Software Developer, Virtuozzo.
>
