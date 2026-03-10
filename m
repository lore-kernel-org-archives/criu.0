Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D910244692
	for <criu@lists.linux.dev>; Tue, 10 Mar 2026 18:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.54
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773166648; cv=pass; b=I5hTNSlpckIL1HuUUatkx8WQeUqbFh8yCEsnA/91hQ3w1fDlGLt5cTqgY4oP7W5y5/cbF0QUSxDcVo4Zj/otEMxYSFGINRswHDZHRd22WQzHIx4CRMiGS0FXS8ZAirZqMRJrpF6bXF4PGDXrY30kE8NCj2bbtawHh5/yjBe3zbs=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773166648; c=relaxed/simple;
	bh=CtPhftfvGHn6SgDt2zk9OxGOsN7cHsbY3NEdWolQhsw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=iIdnI+1A3DFGIdXLG4IaV+BrPImZTHVM2WvKXIJp+NxzKsT4f+E/QSQjmHWF6YsAqlZPIQkkELkPFbec2OmpQKS1AuTvs7xVbsbHg9p0FXyGRlehVDQIpqhTzkwtDem/hEODJbz0f5FddwEWb3sFMgChgWLDoayQ5OI88rZtRzI=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=LuS+ZwmE; arc=pass smtp.client-ip=209.85.210.54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="LuS+ZwmE"
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-7d748ca8708so1603294a34.0
        for <criu@lists.linux.dev>; Tue, 10 Mar 2026 11:17:27 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773166646; cv=none;
        d=google.com; s=arc-20240605;
        b=fkMC+sA/GKOw2vEjPw0heVAEzsnYIlO5yzVQLwefCP7ndS+a8uZD9zCLXjX8NFI9dk
         LYQ5+ubJGu5X8wyGd0OrzLn2DCYsDrlNf8/tBJIp7f8dqTVi/py8yHShWOn/UHkkqoiO
         SQppTcK7RBQYde5e9f5MN/NTzGI9htsisS/Y87W/TsEWYfwp2dNRqrSNF2M60Khvk68t
         EjZsy670mNs730II+VY2k/Yzh/rUhoRPh+0Q3PNWeeAz5H4zsefGMSWdBsqg6WqliTAB
         f9c+nRWZHA2d+kPstS7a2QSCuVn/q0jR1jD/ixrWDBI6q4NW8IaNxvSJxgbGXKgbTiWd
         JvNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CtPhftfvGHn6SgDt2zk9OxGOsN7cHsbY3NEdWolQhsw=;
        fh=fOjaSJ89NFalIg3gO+khO2J4WcQL9LhtojNq5nV6kaM=;
        b=AIHVG0xaD6Mjr+jJBbenjIF9LRBb2GgN0Z04k2cg8sgNzryXiCsKOlyw0JXB6M94bB
         ObftBbCxn8dXiyBsA28uEVkCFiK0tZysCh8M1UvpXCvVEVmB+Bc6RUncUX2YmgSRRAKe
         M6FFsrTteWK1N6I41LYti7ytqU17bltpHb3/0dEKyvODAfPXomYTHfZ51EkThatGiWXA
         MrYhFy9mDLE1lZQFWeftB//ZWopZYJtYlzuIFE56ZLSJCuyjVIMajW4wNykMVmyt2/P6
         LeFXZ1YKWFBGuCvQ9ZMH3bnu0xP871o/dgivACOqAImjZSrnmaJUvgM5SWuDm60NjxMf
         AaXA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1773166646; x=1773771446; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=CtPhftfvGHn6SgDt2zk9OxGOsN7cHsbY3NEdWolQhsw=;
        b=LuS+ZwmEO1HESLJ+2EEO9n4hkyNQvQbGXdaEUgrCceCmUInJSosN9bq3DxE3LvIbAV
         qT+RavScjW3f235ElpMfHBHFx7mZfIh4mwf1oRgvyqQnWVJWFsc0rVph3Rjz44lq2vTr
         w5TzJVDM/M/MIfV0AX99i00pJUVNK5nawWe7AR73/a/dcRr1NiTuNWpkR4LyIUc1zzWj
         DlFlNtl15b7Y44Z0IFEF6FDaaCYcDczzX4qv6gCoJu/50oXQNwc+3b1LiSvhRclLPlcA
         R0z0vBpQIY/GLXE0PzcH/Z5+6y5l9vljdKYcR9CKwYSUhuMUARoNKXOXZWXW35iJ8Ulb
         Fr4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1773166646; x=1773771446;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=CtPhftfvGHn6SgDt2zk9OxGOsN7cHsbY3NEdWolQhsw=;
        b=KfXjvT8JdFF1HqrSNu66466CL8mGp4romK9vPD+N+vtoCaYecWm375i2oS1lGW3hD3
         G95R2BY2pqBmBtIFAJsD9wmRCJRyP8AOqKOCY7BfUGuabbXPhwPnNpieqvNjxpwTqxb8
         STph6o0xFsxWvqYejQlDR7fSeBH80L1mRDsv0o29vBK0LBBt/3KdCXyM9KlWEMN2WR9P
         UqGkhMuAft91HmJNa9U/no+lnODvTxjfWD0DlGaj1N2adWxNTp63laKgXSyTyP6XJ8QQ
         pjm4n5nfy4bPIf8AwO4jYyZZ8CmaPQhFZtyaDdo8CxHd8s6dgKuqFeyOBLbg6C2lQ6y6
         NGKA==
X-Forwarded-Encrypted: i=1; AJvYcCUF4G3gjBgO5cHvPYi4NtyhKnWCxj0vxZmz/11grUuJ1cdqNCXxpODO8ztaYuZTzyajGhj1@lists.linux.dev
X-Gm-Message-State: AOJu0YxY8wUJrJzQBZBsQX5SOspzn+m9D+PIFyAjo15RIvQygItqto3y
	GjVNRlCRT6NC4mzOf2wiHgkUbEUMw0bQb3MLaZAdFuM+BohGlBF2DbLSkyop8vpJwvmYJfofSok
	6a26m+8TTQc2SXZjuhKhoqfFltvNR1U8=
X-Gm-Gg: ATEYQzwOy+nDcPlENWOz74up0uM5viTTN7EcLBuT6wZ23VOVQm59QE4/oeiP0Ace4K4
	r5tr/RvgW2Qbwy7egwtAjBVsYYzkRQao95b9m08Bl8CsqB7vMuEem/I//BNaAIdzw2RplzTW5UL
	dPas2d5oIqyXnr55SvtaXo8CpaVQTPLKRD4uT7/g49R1VUfIf6lLvMxtoxNXs3AQKDy0OvIKX0x
	Ox5xGgmCDNuzkDxHsKzfVA6fBzqhjrKzU0hdIai3nDdep+y+GoB/2wWdWS2ZXVZfKhPUak2W/PP
	4vHXqYI=
X-Received: by 2002:a05:6830:6483:b0:7d7:4b31:fc0a with SMTP id
 46e09a7af769-7d74b31fe1bmr4560643a34.6.1773166646345; Tue, 10 Mar 2026
 11:17:26 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260217180108.1420024-1-avagin@google.com> <CANaxB-wNJWhyM7JUKT3y0Wp73=+8XZRnSkdudxqDwEo2FaJpwQ@mail.gmail.com>
 <202602231428.CAF9D1B913@keescook>
In-Reply-To: <202602231428.CAF9D1B913@keescook>
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 10 Mar 2026 11:17:15 -0700
X-Gm-Features: AaiRm52EAeZPezNaMYxQ_phYY0Iw71nOMe7J5lxa4Vausj_LtOvbcm1YDNeZQSU
Message-ID: <CANaxB-wFW5CedtQXiGbQ=b6eyOzDwPhPXf+Tp0RK-DSqPsC=4A@mail.gmail.com>
Subject: Re: [PATCH 0/4 v4] exec: inherit HWCAPs from the parent process
To: Kees Cook <kees@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Cyrill Gorcunov <gorcunov@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>, 
	Andrei Vagin <avagin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Feb 23, 2026 at 2:29=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> On Mon, Feb 23, 2026 at 10:29:00AM -0800, Andrei Vagin wrote:
> > On Tue, Feb 17, 2026 at 10:01=E2=80=AFAM Andrei Vagin <avagin@google.co=
m> wrote:
> > >
> > > This patch series introduces a mechanism to inherit hardware capabili=
ties
> > > (AT_HWCAP, AT_HWCAP2, etc.) from a parent process when they have been
> > > modified via prctl.
> > >
> > > To support C/R operations (snapshots, live migration) in heterogeneou=
s
> > > clusters, we must ensure that processes utilize CPU features availabl=
e
> > > on all potential target nodes. To solve this, we need to advertise a
> > > common feature set across the cluster.
> > >
> > > Initially, a cgroup-based approach was considered, but it was decided
> > > that inheriting HWCAPs from a parent process that has set its own
> > > auxiliary vector via prctl is a simpler and more flexible solution.
> > >
> > > This implementation adds a new mm flag MMF_USER_HWCAP, which is set w=
hen the
> > > auxiliary vector is modified via prctl(PR_SET_MM_AUXV). When execve()=
 is
> > > called, if the current process has MMF_USER_HWCAP set, the HWCAP valu=
es are
> > > extracted from the current auxiliary vector and inherited by the new =
process.
> > >
> > > The first patch fixes AUXV size calculation for ELF_HWCAP3 and ELF_HW=
CAP4
> > > in binfmt_elf_fdpic and updates AT_VECTOR_SIZE_BASE.
> > >
> > > The second patch implements the core inheritance logic in execve().
> > >
> > > The third patch adds a selftest to verify that HWCAPs are correctly
> > > inherited across execve().
> > >
> > > v4: minor fixes based on feedback from the previous version.
> >
> > Kees,
> >
> > I think it is ready to be merged. Let me know if you have any other
> > comments/concerns/questions.
>
> Yeah, I think it's looking good. I'll land this in for-next/execve after
> rc2 (a week from now).

Hi Kees, just a friendly ping in case this slipped off your radar.

Thanks,
Andrei
