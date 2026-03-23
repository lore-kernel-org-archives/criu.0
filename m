Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06553BD245
	for <criu@lists.linux.dev>; Mon, 23 Mar 2026 18:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.174
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774289981; cv=pass; b=h8iw5LmuKp7m7c5HAwtvd2O7I/0DY6YNNJaEu+Pd0xjQxoCW1jfvq3TpebKibQe6+qw5jSD54fHM+1huUu/gyW8QiubNRy60eMa7FvyA3LKQyG86NpAPUlbQAK3sxv+7YGUInkdROoRhlQTgF52LZml8/FohEubn+JzBwkJfg5c=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774289981; c=relaxed/simple;
	bh=+yYeRlTixVTmGFmRG+s5A86BDKFtiup5Vt8UVK+qDgo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=KaSYrn1297x3NEfZ8Vb/j+kCEX9D2wj5lzg6tcmJAlovLjZhHrADc7Fz943QTBx4aZbyHJ3IwN3g9OKMAFy9PMnT2doyNqC7+fpSpb1VP1Y/Wn1XCQpqjousKGIs4YnfB6JDSfFFjrMBzuVPwGtFmOugKxeHSN5p/ZL2uecnteo=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=d+R4kUuc; arc=pass smtp.client-ip=209.85.160.174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="d+R4kUuc"
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-50b6c45781aso118361cf.0
        for <criu@lists.linux.dev>; Mon, 23 Mar 2026 11:19:37 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774289976; cv=none;
        d=google.com; s=arc-20240605;
        b=QdSdsnv7DRZBaenXOeBDkjr2eD43KUR//daTdhwR55EGdWWaBkWSrBKLGkqqV8CFBr
         JD5w1JhFVJ6M3We2CGQXe2XN0AEATjYNMVzPAlEh3hbOFRjPor+q1l/wf61NYflSbHy0
         BPLrUj6x5AeDjjjrFCsGRqiNx8Pobx5tFujAJtf/oVj14L3yyHU7KH/ZhemWmyGHODx0
         0ESZmj5CKBR9W+NkUKNCWtn1nY2qmJASObdb8bmlujlmq+ddzgprP+RUD8TXUkvCZ0xE
         2a4kYLkotPZ57lm9UffGO/ZPJ2ZG96NmQDyNcNQBDDYTW/l3x7OqhdsmuTtPmhbPgtl3
         1I8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rpME3hoPAsp8yjWyK8G0DnmZShEC8d8jtzVq9X3h7nk=;
        fh=xBziPw87iz9ElgnmkPZNj5nXhGoQAeNOq1ELTbhfH8k=;
        b=DRgfoQJekDNhmY6Zxd0iaC564lHzr7mhBEOQBKmsgvX5LG7T/8QAOcv53qzEsE0vnP
         o3+E6Ku2axECCs6lcRQni9i0PQ2xGhfIeWqd97lX4B/XD1uf5d+u/vlf6vx6p+aaFOSA
         Rfxc9RFFBJ4FofjCh4Ms+tV3OfFpv3Svhvz63swe9tpy+YchX5tRqZ6IQ9GqWY68Vh2b
         MULQGPiGSudNrdtX/WMVJ1XlR88ZPErnAQheu6l13mcSzTVVSx2uwlPMyRoNoxSZZ8U5
         syRxTm0wzVztMcwOacCgW2FsWm+QHY8YSUBD5NwcgDqlP6CyxJtMGF1Zp4+B9mWIUEfy
         k8MA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1774289976; x=1774894776; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=rpME3hoPAsp8yjWyK8G0DnmZShEC8d8jtzVq9X3h7nk=;
        b=d+R4kUucfFfeSHpadmz0aFr23zV47/k2QvrLbKVMKgFRVOjyDL6SipyoG3XWPZJnkQ
         qdjuLskcxNMEcFFmRDp2NNl7UHixoQS6EshTelhVscGCKjwx4Y90QSxTsN3EEmgS4EUL
         NDZbduVWi5BQvev861jTuRvseQ4bPSMVW9nBBhPS45E2DAgIISaDErJTvU7z0H0LV+3+
         PfaE2wB08rP+IndbnLohO7EY2hzRyAyEdo1d/89BBRs8f6V48BPFY0LiAtAzwS0yCU6l
         yumz9B1qWqTKn+helyOElwUQ1TJL1siuXoxxsvu7YU4RaG1VehSkZKhV/AYfOAl22Mm0
         k8lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1774289976; x=1774894776;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=rpME3hoPAsp8yjWyK8G0DnmZShEC8d8jtzVq9X3h7nk=;
        b=Zyvv82+2lA6SS+mtaHG30SE0UHuyfwyzNOXmeFWWm25u6Q5seAMLAnDcthjr5iA2Gh
         cmGbCAT/zXrK0MXuh/OddwGqo10HY/Mj7vBDriip4D+HgoRZQxxEkIbERQRJjY+Hd+QE
         krZzNeIzh3jY0Xc+jaN+TvdsrDZjoVMHNfwkjjvZMOQN2B/NixuKHApqBv+MVogZQIzh
         9iW46m94t3MESNM0VcZOT2Eneq+A+daQvjgqNC8sfJMcXFvKPUmcF7mJrkvE2uekJF7s
         PHHp7RM8sPt4LGTU0yJlgxLhgUCywUEQuML93oQ86gl7wKX3u/sbHjMlrBXucLMqpdV6
         9F6Q==
X-Forwarded-Encrypted: i=1; AJvYcCU4qma/ixPzqZUU4ROJMVROTaw9k8i47896xnps+nmci8rQN9KZ/ke6R1XsiStal2XF8MAs@lists.linux.dev
X-Gm-Message-State: AOJu0YzpQtwCAS/fangybvUhj92E9Rnd2+HlsrlJqs5iy5NcQ5FCGjTU
	oBBwXSTs+40yphvymS6WQc9K3p5s+pwd75FY9Edrw6WpRmwf5nV1LXHKOdCC7P8U5+NGITZDJ0Z
	2mhEqI1nQAzVliYFHcpuAB2sZlLE5prcgti2nMc1v
X-Gm-Gg: ATEYQzwYYQAQweIBPA2DN4+ZBYhH5NiwsaMHK+V67K5528yOWscpAZjAEYdVkCYrFaQ
	mQA7WRcqz/3vJIBMsSPmW3e+FECjrtlPE9XzDtAiVSby3yGxkJiYPfOWcAqvIAqhVI5tZwdwuI/
	L5rRPHiKFnND551Q8nD0N2Heo66trzPf9yNaaJSJvIC6JVCF6K0UWBE8ifGekSVpd8vv96Uz+o+
	FRQ3O6zjHN0geA+ajOLDU8y+Bu/o+ODwqd174/UUF96jM9QCWIBi50m/6iTE1Om4R6r8ehY1Lgh
	zuKKADA=
X-Received: by 2002:a05:622a:a6c7:b0:509:1d4b:f86f with SMTP id
 d75a77b69052e-50b6fc209e3mr1241661cf.14.1774289975825; Mon, 23 Mar 2026
 11:19:35 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260217180108.1420024-1-avagin@google.com> <CGME20260320091528eucas1p14a64767f916b556d30cfa00bfd320ace@eucas1p1.samsung.com>
 <20260217180108.1420024-3-avagin@google.com> <aec9c36d-d67a-4b61-9950-57b95afedf75@samsung.com>
In-Reply-To: <aec9c36d-d67a-4b61-9950-57b95afedf75@samsung.com>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 23 Mar 2026 11:19:24 -0700
X-Gm-Features: AQROBzAhvewwaxO75KtHSJHA6EI49ZdtMgsJux-PiYZ7CKyEB4qJVMgkX7DDUX4
Message-ID: <CAEWA0a7s86fO_gezFRWGjXh5i0-=XAuo+7pqqf3CdWRX3kBwGg@mail.gmail.com>
Subject: Re: [PATCH 2/4] exec: inherit HWCAPs from the parent process
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>, 
	Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Mar 20, 2026 at 2:15=E2=80=AFAM Marek Szyprowski
<m.szyprowski@samsung.com> wrote:
>
> Hi,
>
> On 17.02.2026 19:01, Andrei Vagin wrote:
> > Introduces a mechanism to inherit hardware capabilities (AT_HWCAP,
> > AT_HWCAP2, etc.) from a parent process when they have been modified via
> > prctl.
> >
> > To support C/R operations (snapshots, live migration) in heterogeneous
> > clusters, we must ensure that processes utilize CPU features available
> > on all potential target nodes. To solve this, we need to advertise a
> > common feature set across the cluster.
> >
> > This patch adds a new mm flag MMF_USER_HWCAP, which is set when the
> > auxiliary vector is modified via prctl(PR_SET_MM, PR_SET_MM_AUXV).  Whe=
n
> > execve() is called, if the current process has MMF_USER_HWCAP set, the
> > HWCAP values are extracted from the current auxiliary vector and stored
> > in the linux_binprm structure. These values are then used to populate
> > the auxiliary vector of the new process, effectively inheriting the
> > hardware capabilities.
> >
> > The inherited HWCAPs are masked with the hardware capabilities supporte=
d
> > by the current kernel to ensure that we don't report more features than
> > actually supported. This is important to avoid unexpected behavior,
> > especially for processes with additional privileges.
> >
> > Reviewed-by: Cyrill Gorcunov <gorcunov@gmail.com>
> > Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.i=
o>
> > Signed-off-by: Andrei Vagin <avagin@google.com>
>
> This patch landed in yesterday's linux-next as commit ac8c259ce0d5
> ("exec: inherit HWCAPs from the parent process"). In my tests I found
> that it causes regression on my Khadas VIM3L board, which is based
> on Amlogic Meson SM1 (S905D3) SoC
> (arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts). Running init
> process fails after this patch:
>
> Freeing unused kernel memory: 13696K
> Run /sbin/init as init process
> Kernel panic - not syncing: Attempted to kill init! exitcode=3D0x00000004
> CPU: 1 UID: 0 PID: 1 Comm: init Not tainted 7.0.0-rc4-next-20260319
> #12369 PREEMPT
> Hardware name: Khadas VIM3L (DT)
>
> What is probably important here, this board (for some internal,
> historical reasons) uses armv7l rootfs, but other boards used in my
> tests, based on different SoCs, also use such rootfs and boot fine with
> yesterday's linux-next. Reverting ac8c259ce0d5 commit (together with
> 0ea77bbf3b98 due to dependencies) on top of next-20260319 fixes this issu=
e.


Hi Marek.

Thank you for the report. I=E2=80=99ve sent a new version of this series he=
re:
https://patchew.org/linux/20260323175340.3361311-1-avagin@google.com/.
The reported issue should be fixed in this version. Could you please
give it a try?

Thanks,
Andrei
