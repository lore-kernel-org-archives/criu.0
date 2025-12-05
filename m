Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA252BEC55
	for <criu@lists.linux.dev>; Fri,  5 Dec 2025 06:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.46
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1764916787; cv=none; b=llTqx9e6Ar6yYqwRG2CSrlVzYgbGG19ywtPA3BGEpk8SSAQQV3TjOG2C1IdwZITwbd5mK527CgpMfC3OYo07nikP50JrCSHeg/1gRmHNLOHsbcnkHf4aLLbyPJciBX+TteunqXVm1wfcd6CHfeAXjHECzQoTRmmJ58DDQ1KgBts=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1764916787; c=relaxed/simple;
	bh=3WBGjchHIhqGl3f6UUJQZOvG9cnxXcS8EToPfFW66Wc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Tf2PCYKOKkxNI/X8oiVsXocL/AkCGeSjfe8qrNjzCxd/xRRc9XMvbECLYv+w0TaXr2WB06Fe/rS/jmqZ/YH4yCMQlK/k9RB2VTEmKxtnaoLjssRlHCmiAN0HAeCHpLDXtIAPyCTIRjcMpYbPp7g6GSltWOjP8Kbzv8TdetzpcCI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=QdNFbgff; arc=none smtp.client-ip=209.85.210.46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="QdNFbgff"
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-7c7bfba3996so1223977a34.0
        for <criu@lists.linux.dev>; Thu, 04 Dec 2025 22:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1764916785; x=1765521585; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=xos3/gKqsqARg566cAUpDT+mdSxuLsIU5NrhIm44L6M=;
        b=QdNFbgffVSOYjrBOeXqeurnGxC03f1GsLMbTw7XjDg2xKpTMcF6dve2P0DJH8hFgZy
         FQjEXlfu69oGTlasyV9uxPYVhBEPKPWMBY7waUjbZBzPZCqCbI4/fSTMs9xj4tlTOsdM
         PT1j0kS0GUUu9+g1QBxW2Jn8hRZRj2qvZal5akmS2H0TwDVs8BTBxRALh0TEKboBs4Lk
         +0kjGllc0pKNo/vurp3Ub7i9KKCs0LRvUAMvTnazobIquH9k2K/kvnuqYZzt1LQUg+BB
         3HIeLWBXi5uZgrOwGqEo2ln6vigE6B7jGIbxLXfBytyOUhciKO9hCufwZQ2DO/Aut33V
         +44Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1764916785; x=1765521585;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=xos3/gKqsqARg566cAUpDT+mdSxuLsIU5NrhIm44L6M=;
        b=KpDthafYHtgCSL7j9v3xo5CF2YSr/w50y/0CoATwsmF7F0mF3F3k4Of6i2/TghdTWH
         hX+b7d0ispvH3azV56rBO90e1tWOaT5rIcCXYaVk7OGo3n+bkoTLNYKFbxGTs60PI3jF
         tfR+6lj9Da5uqMv5MLx+8rn/D5/bI3NlL4eP/8GOHdcNR05UXOlOwPzn4B2RLtGNsgxZ
         y/+diKvYzB8mpwtETaPMwy9uPV5zxYV2IIQpOcAGx7siJGBTkkFJdHemc83SBaVpEl4X
         corUGHtEeTEgE8i+Rhkgoq4DWDQzkbIvpkE7nbq/7aHv/OGMXkNJlqpKPg6VExRTr+0H
         j6lQ==
X-Forwarded-Encrypted: i=1; AJvYcCXhqQAgDT6gntn2KaPsqyv1DqlovNrYrqqGKMojx/gS3kwgYHJd+GMbWKHJ294TI8L3EQ4D@lists.linux.dev
X-Gm-Message-State: AOJu0YzTgQ6Rh9rPjTQNi32Py1u8P/f996iU6Inu1qhQ6xpUwk7Roft4
	dU3btn5NUvgBp0oJFSht572fjShaqXHrw23QEWKMdrsqH2siosRIr6OLVpXW8fNZ4orQTqyOT3e
	M1uXIdfo9Oj6D8ZV1f0rK80Wx9MyA/JU=
X-Gm-Gg: ASbGncspCESL3v+mSxZEuYhZSSBS5GAuDadXdT/eMRHFMfZWz4lLIrjpaOsA5KB3KKr
	KthuzfARPxB6UuRuPVpjPX8iTN+M0JcEXK1YhX7AlMaAlBnitjS4Y9xt/ZgwtRNMwgYoBk2C/tv
	ZHoSbHIa+0mgggzIgBBaBPZXfhDqsgGzCsPySNv9xWlf2G/ktuLiRRiQVS6oUNr7eYFSK/fZQ1H
	+D2vGlvrJM5qwc4CwzXJOOEUgT4UFmKPdy+LFWqDqryMbFE5STbaywQeGeajxbJOYoHzoiB
X-Google-Smtp-Source: AGHT+IHbvPZzUKtzKOwSB0dGiwkv726da9NNiQT6QaR1QMK1BNnACaPRk9hA/hPZpkFIaQtQU42Cp1O5EiqTIF9MfqU=
X-Received: by 2002:a05:6808:6f87:b0:44f:fc93:f612 with SMTP id
 5614622812f47-45379dad9e6mr3120038b6e.32.1764916785070; Thu, 04 Dec 2025
 22:39:45 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20251205005841.3942668-1-avagin@google.com> <57a7d8c3-a911-4729-bc39-ba3a1d810990@huaweicloud.com>
In-Reply-To: <57a7d8c3-a911-4729-bc39-ba3a1d810990@huaweicloud.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 4 Dec 2025 22:39:33 -0800
X-Gm-Features: AWmQ_bmnaGxfuYW3uI63fXs7wkN5Gs-TsqIbCFxvBK_--CTpOzbn9u2q1u0Kpoo
Message-ID: <CANaxB-x5qVv_yYR7aYYdrd26uFRk=Zsd243+TeBWMn47wi++eA@mail.gmail.com>
Subject: Re: [PATCH 0/3] cgroup/misc: Add hwcap masks to the misc controller
To: Chen Ridong <chenridong@huaweicloud.com>
Cc: Andrei Vagin <avagin@google.com>, Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	criu@lists.linux.dev, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Vipin Sharma <vipinsh@google.com>, Jonathan Corbet <corbet@lwn.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 4, 2025 at 6:52=E2=80=AFPM Chen Ridong <chenridong@huaweicloud.=
com> wrote:
>
>
>
> On 2025/12/5 8:58, Andrei Vagin wrote:
> > This patch series introduces a mechanism to mask hardware capabilities
> > (AT_HWCAP) reported to user-space processes via the misc cgroup
> > controller.
> >
> > To support C/R operations (snapshots, live migration) in heterogeneous
> > clusters, we must ensure that processes utilize CPU features available
> > on all potential target nodes. To solve this, we need to advertise a
> > common feature set across the cluster. This patchset allows users to
> > configure a mask for AT_HWCAP, AT_HWCAP2. This ensures that application=
s
> > within a container only detect and use features guaranteed to be
> > available on all potential target hosts.
> >
>
> Could you elaborate on how this mask mechanism would be used in practice?
>
> Based on my understanding of the implementation, the parent=E2=80=99s mas=
k is effectively a subset of the
> child=E2=80=99s mask, meaning the parent does not impose any additional r=
estrictions on its children. This
> behavior appears to differ from typical cgroup controllers, where childre=
n are further constrained
> by their parent=E2=80=99s settings. This raises the question: is the cgro=
up model an appropriate fit for
> this functionality?

Chen,

Thank you for the question. I think I was not clear enough in the
description.

The misc.mask file works by masking out available features; any feature
bit set in the mask will not be advertised to processes within that
cgroup. When a child cgroup is created, its effective mask is  a
combination of its own mask and its parent's effective mask. This means
any feature masked by either the parent or the child will be hidden from
processes in the child cgroup.

For example:
- If a parent cgroup masks out feature A (mask=3D0b001), processes in it
  won't see feature A.
- If we create a child cgroup under it and set its mask to hide feature
  B (mask=3D0b010), the effective mask for processes in the child cgroup
  becomes 0b011. They will see neither feature A nor B.

This ensures that a feature hidden by a parent cannot be re-enabled by a
child. A child can only impose further restrictions by masking out
additional features. I think this behaviour is well aligned with the cgroup
model.

Thanks,
Andrei
