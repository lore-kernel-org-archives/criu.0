Received: from mail-oo2-f37.google.com (mail-oo2-f37.google.com [74.125.231.165])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC0E4A4834
	for <criu@lists.linux.dev>; Thu, 24 Sep 2026 21:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.231.165
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790284212; cv=pass; b=ZPNcK1pRQQTk6z0cGCEtV18UhulqE1z+mf5z3yJt2vvt2wfD1LWkHI5apsaI6lTmRfY1E5Uo+BYxlaUijyjjLPlywgwv9gOh+DN9pokbCZefE9nKWmNdlBckkJwsAPOaVFg4nYA7fsfZyRfMZtMK5TutTYpA8seYAzo7QlTvq5Q=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790284212; c=relaxed/simple;
	bh=3yo5oIEYlMca4EoPsyPFlcJYhqFB4gK5zMT/i2Oybck=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=u3nDGLJNNlK85SafQUvMa4zr8i89xbpHgGdQCLXXUkHO94sBQibwJ/0G5hGdEtaf3lnitgwKK+F/kjhFHwBLuayaZcRQGo9h8Hw3f5OpcPxtRmkKctm/v3EvRSkOZvPLPK7ri7+vNHQoIWkf7RHk7+L6aV24o2kcPDJDGmz2xY4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=A1smcAaw; arc=pass smtp.client-ip=74.125.231.165
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="A1smcAaw"
Received: by mail-oo2-f37.google.com with SMTP id 46e09a7af769-8137b129131so143884a34.2
        for <criu@lists.linux.dev>; Thu, 24 Sep 2026 14:10:10 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790284210; cv=none;
        d=google.com; s=arc-20260327;
        b=ElOW6FN58ZARJ1fjT9WmuXPyEm6bTFvjqluALXysJHStb7KpF6R8BuDymWI9XeTB/A
         yd4oqTWxE7QHOOpWF3L7sJ4k63/gnwAXqBmtq+TRvRCsz3im6Y0JDGxmxVwiPcxFOm9j
         wqI3OWJKMu9cziar+FrV2IcyNxVSXP6Ma4syLtqbfJ5oFKcJMf1sv5LeLGn7I07S5rxs
         bU41TvPst+v4c4mzgWsg1MsX8XEMe0TeE3ePDJr4Z09W+3CNCGUXsLE/x4DFkwb/Fw0k
         JboNUAHjihziVuRBqyyfddOvrvw+kB+HfYbB9517EkEtz4FZBrOpM4q7LOlPVBMaLdxR
         +J2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/Kxhh+79/4x/LEoqCrUUyKZ1r0/KT+GWkhZ5N9V7vM=;
        fh=/mV50eiTY96JeMwnbFgS/njLb886EucWoJs5W+Sw6Mc=;
        b=o4kHtYI3jeShZg8uAXLr2do9aH/mx8FVn+k2MnA8DzIb3KDM0vHneb1HWWDf6tkW8q
         GgkcPHHZTgzpq3z0xSSHQ6W+OS41RLCl4WsdREgIyMBQxLD9QwWTk7ZXBYDTcevwRzVd
         PdXaBhX2vSUpz08/6KXaL1v7E6YWu7f46E7BWrhdHLPU2R2d37Wd5m/QFEOr24/wQHc9
         kfhbXr/CvUM8Fi+52bLLJCig3hBV0ZvAFfnUrmsBq3boQtvtkv17OBspKkM/YZZBbdHN
         47cPCS5ZLLzpVitPl9r4DABk5aHbRVvnZiBxmMRKd4y/i27jDrzdMKxpyclEzeRI5i4U
         iw9A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1790284210; x=1790889010; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/Kxhh+79/4x/LEoqCrUUyKZ1r0/KT+GWkhZ5N9V7vM=;
        b=A1smcAaw4MCZ4BBiBWdqqKxjVZU8fWAyCmaOiy8Tg4sUkAz2EM+SSEwDhLSmrMa9Rx
         okTQ/9AKmDcBZD8aa+ZXW/mVOEg1H6U3Wj+xl7b4J5CcaiJzirGmGPiivUnVizcSKIXG
         6ftcYl3B8xGnh+5udQTp3ba1HkCOx4F9kU1dxJpXUhVoJ3OkfbeP63o/xdr5YDJj3n19
         +S2YnSbhg5QosLYN5PzZRdm5ZdU7870pgLkGm5LtiMRTPt4TK62siOLHnglWeEIignJS
         Z2kMtYLg+/opMIgyOcUFufL64nMNZHdGBsRrd8SRSbf+6fvxQxNn6YJAGvG+wZPCR2Ru
         T6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790284210; x=1790889010;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/Kxhh+79/4x/LEoqCrUUyKZ1r0/KT+GWkhZ5N9V7vM=;
        b=xQIw/uTkL87kCff+lQ+km2NKVYAmF8yQVEiUSYCI5JmePu4+gUlbT4bSi+lHf3aCcE
         FPb66ImdSKImMxIH755LCiK0tto5pGhmw2Uy+oQAJooczUSIzJhOXio5lgOyBU/iNZGf
         vFzG583kxz9wGMSlUgFYD0ger+S1Ay5qlTr84aM1i7pSFQ68hxaevJbVHao4uOnKzfR8
         fEOr4gacWDm4JnFmVNmGNwwv3dcJODK96JCvdii33fo/cVcn6Fkmt2nPXFe5i3b+bhO0
         NJDEZV2yIBc0kjM/qskgk383UglGW/rTUSfv1wtI9292QCj1FBovIlggE6R51m1WJ8t4
         wChQ==
X-Forwarded-Encrypted: i=1; AKwUvBwTPoud99UhL1nNtjNzhg7u2YtYtnMeXsGXr/JIKeaLtbCjBSu2sHy59as6jjm/PjohjwXd@lists.linux.dev
X-Gm-Message-State: AFuF++kTB7n2Nx4lfWOF3nA7tjGIo4p6DPnpanmZSowkGbITvneMqn0B
	5T+gaiB7ELjK7cPggXnz0HjZWJ/QbiS8NNZtpkBHL8Y32p1W2Nsq/VHudk4rfg2lQvpoLDzMvng
	yY5LvW7PThPQRzeAKwhRw9deqVapcbSY=
X-Gm-Gg: AYBFou1yAA2Lqe/NnwSruFajse9Wxms9dyAqiSMnBPZDl0srYJDmxcy7UKKWjlBnOQH
	zWbImyhhWd3IhGO83NhRgT5w98xkRTl8938StfjVCqCnB3dBJVM0VxzYsZLDQgteGnId4PkRBSX
	ManQDJF1AEFIXcU8OlO5UaiiihuV7srktrILrRdWafwdKQzxE1NZKUijOb71POBzOB9I4Dm/CC1
	QS47VssCuM2tE51hw/CTrnqOAvxDiKS68a8u2p6ROUXWmMuXgulmQEsDHiobJJLEy74rPR9dy0q
	pydTCG7XtaPaG3PfNW2J/BrMY/wl1v3EtEtLlWr7eRboyxxXB8UkkQ==
X-Received: by 2002:a05:6820:16a2:b0:6ca:453c:b001 with SMTP id
 006d021491bc7-6d4411d1c2emr3781223eaf.46.1790284209753; Thu, 24 Sep 2026
 14:10:09 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260924041604.3209659-1-avagin@google.com> <20260924041604.3209659-8-avagin@google.com>
 <20260924184707.GAarVwK1eLHWLrIuag@fat_crate.local>
In-Reply-To: <20260924184707.GAarVwK1eLHWLrIuag@fat_crate.local>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 24 Sep 2026 14:09:56 -0700
X-Gm-Features: AclHuK-DxmHv-xVrRdn_cNZVc9cfjb8aRW222NvS2nw2LvTOOE1Srz9Sb33akLk
Message-ID: <CANaxB-xP7b5=2aFF5oDvJfFPWJ0VKtwD8txZF77TTkA6Zub3YA@mail.gmail.com>
Subject: Re: [PATCH 7/7] selftests/x86: Add tests for signal frame FPU portability
To: Borislav Petkov <bp@alien8.de>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 24, 2026 at 11:54=E2=80=AFAM Borislav Petkov <bp@alien8.de> wro=
te:
>
> On Thu, Sep 24, 2026 at 04:16:03AM +0000, Andrei Vagin wrote:
> > Add a new selftest tools/testing/selftests/x86/sigframe_fpu_portability=
.c
> > to verify signal frame portability and consistency when the xstate size
> > is shrunk:
> >
> > - test_valid_shrunk_xstate_size: Verifies that the kernel correctly
> >   restores the xstate context from a signal frame where xstate_size has
> >   been manually shrunk to only cover active features, as long as the
> >   FP_XSTATE_MAGIC2 marker is correctly placed. This simulates migrating
> >   a process created on a host with fewer xstate features to a host with
> >   more features.
> >
> > - test_invalid_shrunk_xstate_size: Verifies that the kernel rejects
> >   (via SIGSEGV) a signal frame where xstate_size is smaller than requir=
ed
> >   by the enabled features in the xfeatures mask.
> >
> > Reviewed-by: Alexander Mikhalitsyn <alexander@mihalicyn.com>
> > Reviewed-by: Chang S. Bae <chang.seok.bae@intel.com>
> > Signed-off-by: Andrei Vagin <avagin@google.com>
> > ---
> >  tools/testing/selftests/x86/Makefile          |   5 +-
> >  .../selftests/x86/sigframe_fpu_portability.c  | 246 ++++++++++++++++++
> >  tools/testing/selftests/x86/xstate.c          |  12 -
> >  tools/testing/selftests/x86/xstate.h          |  20 ++
> >  4 files changed, 270 insertions(+), 13 deletions(-)
> >  create mode 100644 tools/testing/selftests/x86/sigframe_fpu_portabilit=
y.c
>
> Sashiko has a comment which sounds valid to me but I haven't looked at th=
e
> surrounding code:
>
> https://sashiko.dev/#/patchset/20260924041604.3209659-1-avagin%40google.c=
om

Thank you for pointing this out. Sashiko didn't report anything on the
v6 version, and this test hasn't been changed since then. I combined
%ymm0 load/store and the kill syscall into a single inline assembly,
so I think it should address Sashiko's concerns. I've sent v8, let's see
what Sashiko reports on it.

Thanks,
Andrei
