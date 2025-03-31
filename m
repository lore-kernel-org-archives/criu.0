Received: from mail-il1-f174.google.com (mail-il1-f174.google.com [209.85.166.174])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A6D86347
	for <criu@lists.linux.dev>; Mon, 31 Mar 2025 16:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.166.174
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1743437547; cv=none; b=P0lYHzdki3EjdXG0rA1NfQyCCVpNu+QErbTfULtFG8+wshp+97aZyISSo4FiJnVcNt6fkcN6HZnoxyL8z+tyZdnnRz5L3J+vsgLpzJatZJw+K+Tdc0DdA4qyu8ZTbjRQOFs869S3Cnm6t18qiyuqc0mcLJiqbYEq4bcglmERSrU=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1743437547; c=relaxed/simple;
	bh=an1+g/h3bnaPeIBepE6aMJ/6ukgx++5dzCS3i3DiqDU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=pEt0VRoM2HnLay6ZHJ0Vn0T9uSjwKO/rSADKCFRZ08MTnlpGReU9VUwQPhOIGkr4IiU3SfVJa/bIJmzF4nKhI1jxqQr1vtXCdjqh8pWnsobmCuVQ0PhEXKxnl1ELG8rG3ivS2Ks2fHDXm5n40+5Mgiy7r18FWLH7980rrKKIQ0Q=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=oOjWQZaK; arc=none smtp.client-ip=209.85.166.174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="oOjWQZaK"
Received: by mail-il1-f174.google.com with SMTP id e9e14a558f8ab-3d43b3b4c32so522045ab.1
        for <criu@lists.linux.dev>; Mon, 31 Mar 2025 09:12:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1743437545; x=1744042345; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=an1+g/h3bnaPeIBepE6aMJ/6ukgx++5dzCS3i3DiqDU=;
        b=oOjWQZaK3GKY8Uh2flbGRVscFY1qgJ0axYCzC63wuk3bWSMiKAeHAW3nKnWKiaOshz
         j8avum8NxCrpe2xxCgs+YSXLlnVDY4ARDaZrBqz9WR+tL8fb+/ZWmXj7ls3m0gZekx/v
         8nDXnfQCj1adeYo6Rjkl2woyEpa3PVbBELFSOdvuHtWQ/JDztCyFymBtsp0yNz0fLlGE
         /KAcMbS33XoT0uFzu0O1XX0HbaIKM1rTywKS4OLAXD/8fzRYZwYaMgBHPDy5VSYgt0jG
         3L67BeVb7YlLQW0Uu1S4on33KJjtmMVtExUNwl/NTq9k4DZEswLm5hCflRBmUavASXs3
         pN+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1743437545; x=1744042345;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=an1+g/h3bnaPeIBepE6aMJ/6ukgx++5dzCS3i3DiqDU=;
        b=ZxFpwkLt5V4veUj7NkU8ar7ktyg22ksQ604/XtRZVv5cH//diuACS5qHgbHu0IpFOD
         WjQrLN/gCxvLTwMcSrrPTgK3lH2Y+30DMwz4yE4AN+Ig7h1mVm/BZMw+3cRnLjSHvayv
         4SeSL3df3WMA6pjLXmVvERXYOSw7EFhSTh0GAy4Q97wSh3q69/CpF4xtOVFMrwSBl5rH
         QASDsh5BShiTcvFzXJQaddBQjWYUESLXGgtjVKLGHYtzmJoDk9npYIIx9QueBS4GedjU
         6eF4oM6g8cIHJrr8AEw8g2X3VUeVRSO5tL/dtO4JRV3lUB7VsIG78R+HoNI4TYJ7yvQO
         fI/A==
X-Forwarded-Encrypted: i=1; AJvYcCV65it1FuSQ3vdk7Oz0TwR00wAiYvxuKMXFLf+XbFQ1JvyIGuMnDW3IeLbJz/4XATQbes0y@lists.linux.dev
X-Gm-Message-State: AOJu0YxFXeRFvwSmniSxoESV6wk8rmWRQzcn6y/Qfxl88D6fWvYFxOx2
	+QStDUuiwl8/SStS2CPdTPveCAOyyu6ftRYBoYNc2oj92+5Bb7jTfd8Exwr/UPmPxtTYx3Ru450
	6OqMI96fL1/ZLL8iadwvdJuUZWUxJCGHFiD+P
X-Gm-Gg: ASbGnct9YQqTv3SWTxtnuD5F7d2Ro+WjkPKRFhsj+bOA9fIqDGtGqlT8+hYB25kAWAS
	HcO3kkB7zw+h08+MA514d6Z4HBfBfW1bjvgE66EIQ5uHWP5evU9s+uUZMUkgBXSPtHjti4N+/Rw
	71UOQyuWEOpUha/c/JdDkWOnslryE=
X-Google-Smtp-Source: AGHT+IHkkrnJidXNy1ORXW0y5wmiSeC6Z+atM6xwCyKPc4zUkW9tuui2BDyeFn4t44wEgufSUXTW6I8SJc78PrrsIxo=
X-Received: by 2002:a05:6e02:2386:b0:3d3:cd81:e7c5 with SMTP id
 e9e14a558f8ab-3d5e0f479a7mr7942495ab.8.1743437545077; Mon, 31 Mar 2025
 09:12:25 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20250324065328.107678-1-avagin@google.com> <7263e869-d733-44f4-bd2b-9c6f89202909@lucifer.local>
In-Reply-To: <7263e869-d733-44f4-bd2b-9c6f89202909@lucifer.local>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 31 Mar 2025 09:12:14 -0700
X-Gm-Features: AQ5f1JpNhLVBHOZ1scUgN574PAKvq55Nm3GTeM5MgiHWALnnJEtPRQSdKckpLU8
Message-ID: <CAEWA0a6KdODW2hD3G0PO+yUFC4rZCaTGU_orC3CAuHXRXoqREQ@mail.gmail.com>
Subject: Re: [PATCH 0/3 v2] fs/proc: extend the PAGEMAP_SCAN ioctl to report
 guard regions
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, 
	David Hildenbrand <david@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 31, 2025 at 4:26=E2=80=AFAM Lorenzo Stoakes
<lorenzo.stoakes@oracle.com> wrote:
>
> On Mon, Mar 24, 2025 at 06:53:25AM +0000, Andrei Vagin wrote:
> > Introduce the PAGE_IS_GUARD flag in the PAGEMAP_SCAN ioctl to expose
> > information about guard regions. This allows userspace tools, such as
> > CRIU, to detect and handle guard regions.
> >
> > Currently, CRIU utilizes PAGEMAP_SCAN as a more efficient alternative t=
o
> > parsing /proc/pid/pagemap. Without this change, guard regions are
> > incorrectly reported as swap-anon regions, leading CRIU to attempt
> > dumping them and subsequently failing.
> >
> > This series should be applied on top of "[PATCH 0/2] fs/proc/task_mmu:
> > add guard region bit to pagemap":
> > https://lore.kernel.org/all/2025031926-engraved-footer-3e9b@gregkh/T/
> >
> > The series includes updates to the documentation and selftests to
> > reflect the new functionality.
> >
> > v2:
> > - sync linux/fs.h with the kernel sources
> > - address comments from Lorenzo and David.
>
> Thanks, sorry for delay, LSF/MM/BPF is why :)

Yep, I know. I hope it was productive. You mentioned in another thread that
you are going to handle compatibility for the older kernel. Let me know if =
I can
help with anything.

Thanks for your cooperation.
