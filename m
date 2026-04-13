Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352E235A925
	for <criu@lists.linux.dev>; Mon, 13 Apr 2026 18:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.172
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776104624; cv=pass; b=b644kbubPETrtTvdEeu08Dj1Z/G6sJDivRO1HwNXRzpTwKQVnlroIpMEnTn0sjiZYVqiCSw7KhqMx4qFE0XzwKXtByH2Q5EQ9sGj/X7chtpWwDE0DN3YsoBkJNMIB7dNsn9fA2+DjtheCOlNXzP99hKTNgsIauMyE1K3tvUUnes=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776104624; c=relaxed/simple;
	bh=4P/9PRmA/ZTNNIbLDeXCgpLYYmNYSs93RN/wlETHsgA=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=p1MQltoLz067XOd/RbiK5Uc6iP9PsB6D+eB6sjly3SEIllkoVeKYY6j/VnlChahJym+EZ3JFcHe5e0ao5D2xnMNMMRCL6USPN+mY6zpmDa8At+Llt1hq0NiVoEWRlE03otDNshBl36gTtGcor2kD7fxnoNI23nxtX3T0sLuX/P4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=mjOcSwX/; arc=pass smtp.client-ip=209.85.160.172
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="mjOcSwX/"
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-50d836552daso2869721cf.0
        for <criu@lists.linux.dev>; Mon, 13 Apr 2026 11:23:41 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776104621; cv=none;
        d=google.com; s=arc-20240605;
        b=ZSDf3Y0W1OLqdU8vbvHO4RlIA3nEpUlKqS0YTLNeR7w4TnVAgOScnHZvJYmJqGtiPO
         6coYzTPU+cgo5DuIYaU31vaUccZyivJFGeH631Pym4MacxLubcL/Zofyi6titJGmtD2i
         JvH6Dny1TOY3Ix4V1nNSCcx3WNdvTwfDyx0zCt7IH2cICBT+5Ul0K0eF1RFzgLEx9vnE
         ENaG0gyFt1AyVZBvhC+upPav0RiZ3C282ZUHs/LtXGfQRp5VCuq7eS2+maFtz6buQg3b
         kbidGO/aTWaMKf9nqKzAIxt8ljWXR3EYLyw/6eZBj7pH6RxEv4Qy3JqMeIAL3x7zG7S0
         cVAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3aN9xjM7xGHYqL9gGYXVGQs95XMXSEB2oG7C/JkW8NE=;
        fh=JZRTj0oU2IGzPP7FZpyQ2q3WgVrMttJZ+gPvsBf3ToU=;
        b=hgrWOlw69g4A4UWDyQ5gxpkvl/D1hPRGZ9nOAjgzFAQ3qf0noeD8qmrUCAs4HndHZn
         4oQgNsxxY+mw/c1NvSwi3UF0PQOE+TvWdE0hg+x5+LBD8QnwlYX1lvQj+TSSYuLcnBb4
         49XtSE161/evBsz+fwAVstniOiw2Gcqv+AObpgfh5ucuHDtRxq51BTHrvvKYTRQ9s4kT
         0TOk4F2KpyOasKrEreGkq18VoDSAh/3/Ym9QfBsuO+vEhDdbmZzLp/TfzKCBGvO+UKG8
         t744O5LgDD2na0Cs6T+PwnyCY7H3UKg9uaQecCzMrOQxhOinxcUh0xeCSS/er/Pgfckc
         xjIg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1776104621; x=1776709421; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=3aN9xjM7xGHYqL9gGYXVGQs95XMXSEB2oG7C/JkW8NE=;
        b=mjOcSwX/JuK9O/6D4ihN5k1TTHjEX3UNwzqkHGbghUEzqfOb2+rqwTvCAEp0XI2jKC
         LVv40vYB3F1pUBdZjTFDLhvPbAZLQ+NvdEKVltsZrV/0I5ikxts0o0r/air8ctfueaPZ
         1Jmy2/lz9qxoZKx2pSwX74tosK3hFyJ8lMAOlJG8iiqq+yhlGv0e4vqcCQXf/1pR0NSz
         gikXau0ERfMUjF3UIXgE8SxJceOc8sB3oZ5lZYCmllwlNWOuaqo5UB6sKBInNJHHCmtE
         b8zAWJQu8QiM8E9faymqPhVnX3HeuKNdHEoToMov02PNNZJCtqidIuW+OXLhvXrzx/TZ
         RsFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776104621; x=1776709421;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=3aN9xjM7xGHYqL9gGYXVGQs95XMXSEB2oG7C/JkW8NE=;
        b=WBhe99gCoAZ3UgpkrfohW0DHhVwV2XPDjm8BPoY0UPXX9TM57oQSOwXaDgcmSzRSL8
         AvZrSvQlIF7HNSHwSLMpr/jVR39qH6KBO3BZ2W+MXwnYOxgkDlgFSIG/q0L+LiIi+CiB
         RfdghC7Rkeb+rmmLZZks0kkB4irrjqXl4rqSkU+9yB1xFpIDcwQDZAQkucrBKixRqWm9
         80U26lh2cC18TMztwY67KGdY+7wbZMivVA1rqZkSW6CAbpvuGp3Fdj9vlEzYVgjwTyLT
         h8DBR9+ydYPJThVp3IiONNnaffTqsgO1Vz+Pl/IXbL5Yp5uLEgJYg06h4DnX6Ob6DhOs
         gGYg==
X-Gm-Message-State: AOJu0Yxl+sJTPMXIRCA3QVsWxQwt+GPw0HR74WC6UCu+MN5syGNN0EfG
	Xk5+gzS0UBJQStc18tr2cWKbRFLkxq0xhzl+RVOZaQ5lCctWd1JEM5bshvwGJsqyzo4jc59Bkp6
	ncByD2cQZvGZYCW70oBmlaYQULDXQo1h7rZKA4tTu
X-Gm-Gg: AeBDiesq3raIrlTYqmMDkZzEv8G/IL7+AHn3JDyv1j5YdVbklu7D9VJHEEbr4qRqKtJ
	euIlbeweDM/STiVVHqdrjYNcSFCwHAk0AgZteguPdEz7D29VKJkCo/kCmJeb7A0umGCOUjB2x31
	O3M20E8puj/KPdGALsuLIOTvHPtZCMnaw99+J3WOGixeCZblgFSiCcJIO99AD6i5AfxgA3Wk01r
	u0NgTFYn1H7npZ5YK2E1cFx29fw54yvKodi6QU0ab4HJ/3jFECsw6iKke78CrZehJSYlO9Yzf42
	EFtVX23k3vAsjMKA3w==
X-Received: by 2002:ac8:6f1b:0:b0:509:2cd4:b705 with SMTP id
 d75a77b69052e-50e037ea42amr339121cf.4.1776104620177; Mon, 13 Apr 2026
 11:23:40 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 13 Apr 2026 11:23:28 -0700
X-Gm-Features: AQROBzD0xKuIjWaV43G4qxM-vsFxb_MOBuAhM7oqXpD7IQ1Q6SwcEofvcroKu5k
Message-ID: <CAEWA0a609NGMDjDXEfPvJABh5E-88VPA8oXrEtok=1kcpZvUpA@mail.gmail.com>
Subject: Re: [PATCH v2 00/23] Amdgpu plugin cleanups and fixes
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: criu@lists.linux.dev, Radostin Stoyanov <rstoyanov@fedoraproject.org>, 
	David Francis <David.Francis@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Apr 10, 2026 at 11:55=E2=80=AFAM Tvrtko Ursulin
<tvrtko.ursulin@igalia.com> wrote:
>
> This series is a subset of previously posted as RFC:
> https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r=
8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2
>
> And as v1 cleanups only:
> https://lore.kernel.org/criu/5e99e181-6e19-4b7d-8c10-a846ed4e74a3@igalia.=
com/T/#md4284ded141876b7d7b942d2d449d6100bd20a2e
>
> It still only contains the fixes and cleanups with the render node hacks
> removed.
>
> All patches have now been reviewed, although from v1 to v2 it was a diffi=
cult
> rebase do upstream movement that happened in the meantime. So I think it =
would
> be good to smoke test it in an environemnt other than where I tested usin=
g my
> amd_criu IGT.
>
> Two patches have been dropped from the series:
>
>   plugins/amdgpu: Check images were opened successfully
>   plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
>
> The same fixes have since been implemented in upstream at least in:
>
>   611af0188dfe ("plugin/amdgpu: add open_img_file error handling")
>   16b252ee21a8 ("plugin/amdgpu: add missing xzalloc() NULL checks in drm"=
)
>
> Fingers crossed I have not messed up anything in this relatively extensiv=
e
> rebase and ideally we can merge this sooner rather than later and carry o=
n
> working on top.

Tvrtko,

could you please review comments and ci failures:
https://github.com/checkpoint-restore/criu/pull/2999

Thanks,
Andrei
