Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5C51FDA61
	for <criu@lists.linux.dev>; Wed, 11 Feb 2026 01:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.178
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770772140; cv=pass; b=HvQcc/Fj9Kjs3NJECYFrkJDpgeX6EhZ/gD2xSA2YcorYDapAfpSuDD8WeZvJQEcPhp2cEQ22iK0AAPXa+0yRgFrszNqz90Ga7mlklV+2zmVnuA4Pm9L0yovt3/8moHTHFmIiatyBuXcnE8HIiVFzBZjvnkZAWS19tnVCwouIEMY=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770772140; c=relaxed/simple;
	bh=JTYCRIanJVRblljMsDP3V/7so2HteH9dP3EwV9dr+Ow=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=PPtQ/j+ZjycFQhA4MOCotu7hVcuEraicONwLoCtccUZsSj4923w9skZeqE2E9aaHrWkYP/h/SE8cVuPF6KRMv85hRhvVf/u4QaZnETTW3GHu86WJBgX2FwEXtpi7GTl0fPyw0HP4lgWt2U1Lm10kzONdSoBKN6APd7TgH2UVqXE=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=3Gwu5vP1; arc=pass smtp.client-ip=209.85.160.178
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="3Gwu5vP1"
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-50299648ae9so127171cf.1
        for <criu@lists.linux.dev>; Tue, 10 Feb 2026 17:08:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1770772138; cv=none;
        d=google.com; s=arc-20240605;
        b=OmT79t6j4kZxAInnWcYt1PAXSkjdJlrAjz9ydP2DrFDq2/ccNMQ+2k1fqrqxvc61Yd
         5OPHeibeA/sLHTbTr7oHgIkW5A2V81MCTBEaEeTmDFsoaj2cirT/LQ/GChHNAabjL1tu
         B76PqDYK43J5gYiKo2l2RzLaof1og+UG+wP+WDk+998q+sEKEjVL+tocxtCQd1dap2MC
         pvo7GtwiWxdad1XqqLFJRhciqmtCkNDIJB3B59h6yzScnfxGYSGeWoxF6vjvujsJK56C
         BkGhzAq9lfbWpqE2AyUTxQjiSQE47pA5lm7DfvShRaPLA5n4peOi9TBAeO2wA7ZOa2eS
         1Q6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t5wIzv3gxAepMuK2aN8/ovNvhOsuPkbIqgztuEoLqQM=;
        fh=mI4AXzSUZu2Xqg2b7H0BSniwpIhmu2Ff2jg9rVuklLQ=;
        b=kVTYUZLOyydQ+aoRdVPxoT9eqooIwMBEWF9FoJUPU/9B8XDGorBXmbKYiTx+mGjD63
         Tow2J1XVHmu6P1dy8brPLjquFSrkRET5maZKh9rV04Gw1xLLsgWcwm9AwrJWw/WwZy6U
         hF/O4BWBNkb+jNoaYA9AHvivFqzGIev2AcFUV9rh7/eQ6ViG6SAsdSqm1u9dMxZUWiaL
         GzqSJMmnRFPZmUfzxeuHtPOD2Nzfu1QhMfGBc1ehgx5C5uPixmyf8oS4+knvtzTNWcld
         QIyNFq69hXLhnIDRKz+sruM0LyKrKzx6jMzviLMCc2p/sGqnz6LBdYopMIR77uI7cQ+o
         nZfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1770772138; x=1771376938; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=t5wIzv3gxAepMuK2aN8/ovNvhOsuPkbIqgztuEoLqQM=;
        b=3Gwu5vP1TPoaiTEq1uaUU+SuF+xQHcAD7LVgWMRZXvT8eukwwlUwwJw7CVscr4Cn9B
         0LsNay7M1MzMhy+BkXkieJDD1qp2uoJziwB2j72atujLpxG8VBTxRVUQ/sfqji8LzDDj
         x/HbEcnZRAJJFfQgR50yKvl7Uo32Z71RSd8Hj5JA1z94wAJlZPqctK2qzUX+DwE861bi
         LjwHxwnmhzY2YjexvKnPdnXfa1TbOIpAlfUaUubd/xeAixztbVaQYF0bLCaQ3ELd6YBm
         GxnH5CVMDzhmLgE7xXjLppJk0u3t+ezleeBAazkjHo/ICC7l0eS0B+zGapfkgrVaLvLJ
         2tIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770772138; x=1771376938;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=t5wIzv3gxAepMuK2aN8/ovNvhOsuPkbIqgztuEoLqQM=;
        b=o7osbwn9f5x269zMjmUKPGm6xxRW7zgjvmwsTQChhmVAvU5m3IeHw7lCAVinj+fJOd
         4MsHuJKRFan5xl/l35dj4RJXabPdU8TSLvP8eSq8VMrO3PNyNSKDn8IX2Tu41saBeaiX
         NEV7db6IpOtwl54L7QGqvCSy27AFXR2Spv/UzwXs3Z08ulNjrLME/qHJrKSFx9wt0OBo
         BB3V2lDP5g1S/gGmvPvP5J773W2koGnkh//Tv6UXboMmhkjE3JGAqgi4F9oXEsTwDefB
         h0VJzP6J6K0PGfGR22MsgngThcAKrAbVItxUERzrJznAxGQGFW8bu8WJkryWyI/a6T/v
         VvKQ==
X-Forwarded-Encrypted: i=1; AJvYcCUGHK+4hYA51hUe+uz1jWKxaANPLkPhE0bdv4oZl0n1eY/M9XKXCRBeHo+TcenfhaJEZLUX@lists.linux.dev
X-Gm-Message-State: AOJu0YwvMvnHLWw4D05eIoRELatNY0HdCBy7jZnFrexSdEVs60gLv8yx
	gX2j/UyGztdmleBxb8ApvCVkW7EWZP76AVqo9rAYqpTRS2Kh5XtiGqLwxdBTZwyqjEnZV9R8Tl7
	oNRmYv4/W5EhNp+mhaq1aYTtDnNtyNBjCgSn/awaW
X-Gm-Gg: AZuq6aLyDKi1VpCiPKWfRGtCyrtF845tbSD2mZpiYZMIGnma5qWHRkEmswTykz4U04/
	IE2CAIRAsP+xdMyMVRXgFJxDNTGOxEGonAhYE21nJSnez7qzIRYR7cUMHRZqXjgXzodFTuLVbgN
	097h1Qs8FDEbS57qY/NLpwKPhUsc0tL+BFrFIzzqCOgF7T9JtTGIgp2aazi3pk1emCGmuH2NgV4
	Jt3DeqYlJj2nTO7YtM6HP8aQzA/GY9QfgDbKlSrk+ioaORqqFrL4O97uyQNayD5KZfgzIL1X3GC
	Lmtnaks=
X-Received: by 2002:a05:622a:118d:b0:4ff:bffa:d9e4 with SMTP id
 d75a77b69052e-506827666e1mr3331941cf.13.1770772137161; Tue, 10 Feb 2026
 17:08:57 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260209190605.1564597-1-avagin@google.com> <20260209190605.1564597-4-avagin@google.com>
 <CAJqdLrqFJm5s4qgczWUi50muoMbUm7tbDZ4vTp=3ktEDYoi7wA@mail.gmail.com>
In-Reply-To: <CAJqdLrqFJm5s4qgczWUi50muoMbUm7tbDZ4vTp=3ktEDYoi7wA@mail.gmail.com>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 10 Feb 2026 17:08:46 -0800
X-Gm-Features: AZwV_QjzYmM-WZIpZJo7jxpdR0avYlD7_PH6H5p6BAaV9nV0wPBlcHA2v8Of8Jw
Message-ID: <CAEWA0a6x+RfcBpOrcJuWaFcZCPAbBV2uDWHfQbaCMv8vBHeZEg@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm: synchronize saved_auxv access with arg_lock
To: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Feb 10, 2026 at 12:36=E2=80=AFPM Alexander Mikhalitsyn
<alexander@mihalicyn.com> wrote:
>

....

> >  static const struct file_operations proc_auxv_operations =3D {
> > diff --git a/kernel/fork.c b/kernel/fork.c
> > index 0091315643de..c0a3dd94df22 100644
> > --- a/kernel/fork.c
> > +++ b/kernel/fork.c
> > @@ -1104,8 +1104,13 @@ static struct mm_struct *mm_init(struct mm_struc=
t *mm, struct task_struct *p,
> >                 __mm_flags_overwrite_word(mm, mmf_init_legacy_flags(fla=
gs));
> >                 mm->def_flags =3D current->mm->def_flags & VM_INIT_DEF_=
MASK;
> >
> > -               if (mm_flags_test(MMF_USER_HWCAP, current->mm))
> > +               if (mm_flags_test(MMF_USER_HWCAP, current->mm)) {
> > +                       spin_lock(&current->mm->arg_lock);
> >                         mm_flags_set(MMF_USER_HWCAP, mm);
> > +                       memcpy(mm->saved_auxv, current->mm->saved_auxv,
> > +                              sizeof(mm->saved_auxv));
>
> nit: I was looking for this memcpy(mm->saved_auxv,
> current->mm->saved_auxv, sizeof(mm->saved_auxv)) while reviewing
> a previous patch. Shouldn't it be there?
>

No, it should not. dup_mm copies the contents of the old mm to the new one
immediately after allocation, but it does so without holding any locks.

Thanks,
Andrei
