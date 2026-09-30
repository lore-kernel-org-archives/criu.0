Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE24E72630
	for <criu@lists.linux.dev>; Wed, 30 Sep 2026 00:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.174
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790726585; cv=pass; b=McEJvjTtbL9npY76p6ElBe3cswduejvj3VzCGDFWIcgEQ3C6TJ8xc6Hj08GffIyi/Rmld/Bac4q2p++iUB+F8akqJ2YgzIG6WfUyHZTKNaFeBYddYj26Mm501YlokgFRzNgB6l2E2yocu5WupFaccvZ64xDTrpebIeMXYWgge/0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790726585; c=relaxed/simple;
	bh=qHDkxtafVGiLzVypTE9iASPqPy/DZ1H6CNsLVBQXQrs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fafy4aJVTgC5aLu2kqiCukPT4mzcc9aQXpjHrfaaaChrCGeqZ0dljtZJKI0MLPfn+5YZ968eoVAlTM1QhAqrMZb9OMgLgZDw5SV+xsDV4WwEKh9gNRHkMkJaRQp36lP4rJr/K2SennqBztU5c5Wtsrr3fSQ7GwuR/72nz5or30Y=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=EVWDl4yV; arc=pass smtp.client-ip=209.85.160.174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="EVWDl4yV"
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5333401e359so59621cf.1
        for <criu@lists.linux.dev>; Tue, 29 Sep 2026 17:03:03 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790726583; cv=none;
        d=google.com; s=arc-20260327;
        b=RO4xSx31EvDN3tv55/1Cgg0ZQ0iMQ+bdPx/s6GSHHlqV1JpxmTB9sPSEkQP+omMZua
         /o7PqmzFYHSDODxrQ0oZJEOVIpypFDn1TzgRCTV90PC6cdUVuZwCu7YveeoBeUcV17nY
         6gJss6LotB9wbgSB+g8j4qiFTG5sAVYCukguEf3rTmE2sCrEbdNXJRtUWcVnwhWI0XpT
         3AmxSxL6T2vOGgiztt6cpTV/Dmxj0edTi4yICUDAzitCJNj647/AFCv+73rSd5Ekasjf
         AHEulGLqxBkVAaHyls1Sz2XofncPb6g888ehUNXl/7MPJHO6LDaddkRCzLJI0IJ0bQzP
         3YJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qHDkxtafVGiLzVypTE9iASPqPy/DZ1H6CNsLVBQXQrs=;
        fh=/XXQ+j+9KYVLJYTX3JDyvjW3zYYcDLFQhWy6jgqyxmw=;
        b=pzbX7pcsA69v/l71ooORRR+mulYBe9MISS+1mEUv9w5mxulkJjP8P2Ja3oKulGSpHI
         IHqMeaHkfCx6tHvTDBz51WIpsFIBQN/KcQYV6wpeKBnsMpJEOXM8ok3LzGFUWLUgR08x
         /oRhSZmaHlLgGq+lLHWyeLiRT5cGLG4nxSJzLM8Hn/Lfr4GIGvru8J0n49/XU53nTVdW
         rnVGd+/wlopffe5AhzNQ4PdT3bdX+UWfDEQSN36iGO+MrRsSX3T+WWRkbtZjHd04cQr5
         w7t/OsuTiqNvVU2bfouEGMLx98FMhcF1CQHuIToomwD8ILTT5hnMylo9g6F4Fj2vEIX9
         bgEg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1790726583; x=1791331383; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qHDkxtafVGiLzVypTE9iASPqPy/DZ1H6CNsLVBQXQrs=;
        b=EVWDl4yVT+Pg5IzKGCp2hE6WukIl4r9BM8ERui466RjJ6qtLGi4Vh8VW+Z31RNaYxq
         AGHpT7SBcysDlUzlZReai0t2zz/l6jcljyt70+eIbYJ9m0mZ6TbuepAe1A1LMRPlqz0q
         0I6SHfGWxE8oN3BKJShcW5U2lRleIGKBuHKaEXLQX/Uky/svf5wGQxO8y6e5bDwXNRUs
         ym3clXXnxpJJB7VqH+upUYcOhi8HDvPG5dXyyHnLLyKGlnw6qvrbSeYra7AUeB6cKyQS
         LDBYg/Nu8507CXsKXR9URQ9WpIlb8+B89ysgitKf7PGLpI6hR2wdQaiarQFRAVjIUT+i
         gKUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790726583; x=1791331383;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qHDkxtafVGiLzVypTE9iASPqPy/DZ1H6CNsLVBQXQrs=;
        b=Fvr739F534AvWjIl+KxuKA/ykKjM7WEI50EQ4Rq5p2/y73QKShqgozXuePWD9VlBRu
         L8kAWS4CUSvOC73M7pq+aZGhMoHK4eWnVHPjEsXuDft53AmkTZxKzicS+L5OgDIVy/DK
         hbOhEjmKfKusYI5nLlGzhJ3CnR9b8yehzeWq0ioZOnWTkSvOJAPX3G4MTHUqdYuHBWnR
         JO31h2e61l/FspevY1FVES9rrPT/77U3aAmY3zyVp3/HyNzpinesFPAc6OIzYp6udT/k
         RDCFORi9O/goOza1nUBlFZRd92BQNio8YC0U6QfiFg+KdCv0i4RQ2tNoe1nD/qNT9s1n
         z+KA==
X-Forwarded-Encrypted: i=1; AKwUvBziPsFB2YhHLOxYNe+391TmO1hEWYhEmLZZZRPBjM//zyjchAL4E76Cnm+AfkSl/uv5NyQ9@lists.linux.dev
X-Gm-Message-State: AFuF++l88wLrF9QtdHQk7YCJ7hBPW7p+zEGkrgotUevvpj3t4nsIgZzc
	LC47xCfezDioWvSQA4rCM1mV0u5OdnrCxnMyUe4pTaKzvB84eAJzS8YSmfqwTHRFHUZgzyvqtMI
	dDRqkiiY3RSHAthRMegtSiTf8UtUGMCT7tvz1E6hB
X-Gm-Gg: AYBFou34R4snggwfREDco5axEfKuVbCedeuQxscBkVX0LicSsFxjyzN2/HVhXttq1Ii
	ikYLrvNnh15PuKe5JhyTt9RHTOiAZoN2+DJ3/448qxfdump0Pz6XR5pTH2YCF1fYG1hdy01LBkw
	fLIa6/MJqpi5qSywnZV7rzz1W6UnWk/jJssyeGc6+kEB+uO6/4DbX51gA2pPX4f5y8D3a3exf9B
	7z+KzxzbmeCCSUWEMao4836jqB1dQapj2PBI5eu3SmMbkb8ktvLEDR46TNeX58PHvQISfeKo1Cb
	gXc2/wyAjdOJgWHjiJ0JWUUblIxOX80gxlkjqoKnBo8/4GAmuVOc2w==
X-Received: by 2002:a05:622a:1bab:b0:532:84d3:abb with SMTP id
 d75a77b69052e-5336b71d9efmr4396791cf.7.1790726581856; Tue, 29 Sep 2026
 17:03:01 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com> <20260929235700.GBarxQTLOrWy1I3UZr@fat_crate.local>
In-Reply-To: <20260929235700.GBarxQTLOrWy1I3UZr@fat_crate.local>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 29 Sep 2026 17:02:50 -0700
X-Gm-Features: AclHuK8pBAhxHDgkryR_lf8FVefQyFp4c6WdvkftFL3l7q2RpBjFL4gCCGa388A
Message-ID: <CAEWA0a6McVMNv1ALC7EoEeA9-7_7u_b5JrsqixifvsfVJ7b_8g@mail.gmail.com>
Subject: Re: [PATCH 0/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: Borislav Petkov <bp@alien8.de>
Cc: "Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Sep 29, 2026 at 4:57=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Tue, Sep 29, 2026 at 11:26:19PM +0000, Andrei Vagin wrote:
> > When a process is checkpointed on one machine and restored on another
> > (e.g., via CRIU during container/process migration), any signal frame o=
n
> > its stack carries the xstate layout of the source CPU.
> >
> > Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> > buffer") enabled restoring signal frames created on CPUs with a smaller
> > xstate_size than the destination host's default. However,
> > check_xstate_in_sigframe() still enforces that a signal frame's
> > xstate_size must not exceed the current task's fpstate->user_size.
>
> Hmm, what happened? Change of heart after the fact?
>
> So I guess I am zapping fd14edd82077 from tip:x86/fpu now and then we tes=
t
> some more before we try this again?

I think it is a misunderstanding. This series is actually the next step.
The first series enabled migrating workloads from older CPUs to newer
ones. This series enables migrating workloads from newer CPUs to older
ones.

Thanks,
Andrei
