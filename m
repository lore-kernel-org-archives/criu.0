Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11721E8348
	for <criu@lists.linux.dev>; Thu, 20 Mar 2025 15:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.208.181
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1742482854; cv=none; b=HUhudgbEJLAefScfhQ+Jo+fFuev3U7zVIaJ4yKi4WF2Ph2SYiHAHvByRxH78JUKMpRxPOZpGAxUm5dYu0hb/QAwtEvj3PWnXXP8fkEpi9STZWQNTaMQWpg2HR9kVlgP3RO7g3/dy0cFt7ZAY/Bo3VDVata2BUnv/MpoIeYR7LFM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1742482854; c=relaxed/simple;
	bh=9pTLdxAtgrJsqFdcgdMTfhCiZPwpbClW40GE8//9L6o=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=mYGVbL4Hyn/qe1Nr4nHvQ+4eWGidql7SVDUtuAUmqOZBGIw2lbqHGHIo1cj65lJYtoSZgU0UOqPmrfihSi/ye/5hJk/LBPJYn1xi4dFOkqvQRyEh6FjvM3ysajglmY0wxLB2QiuMXSfL5JX4DmZz74xL1TEuWTcpU6LaULa7piM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=ThsFEk+p; arc=none smtp.client-ip=209.85.208.181
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="ThsFEk+p"
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-30bfed67e08so10573121fa.2
        for <criu@lists.linux.dev>; Thu, 20 Mar 2025 08:00:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1742482851; x=1743087651; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=9pTLdxAtgrJsqFdcgdMTfhCiZPwpbClW40GE8//9L6o=;
        b=ThsFEk+poP0NGFzr2hLkvn66bjnaGtTtzTuuHioGRXH/W9/HUBayNzDVWjqjUIbc4p
         5nYKxgc9KqYrrtRI9pALDF/WUYPhzlYoTmkG+vh+Tiq/GIqnmkhfSBE0BW1YoEv5ot0s
         5cim5P95stUw0XRNUHjqnmfZqTAxEYWFBIB+6oD0hbMFkIXD3QNBbhKH3twzbe1cJgsS
         4EoDhPMKj3/LkEeqsirxK7k06XVhEAGiMWgq9uBvSOaogxxu/c7wmbo3xr7Fq0Iw5h7Q
         h0O36IdsvrHG8V53AhUC3c3AnCD39Bp2W2xWk4XKXzt4EJczYSFemi1mJ0KOfe78dumg
         9YsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1742482851; x=1743087651;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=9pTLdxAtgrJsqFdcgdMTfhCiZPwpbClW40GE8//9L6o=;
        b=aIe20bqKybXRkrS/Im198kbFgFnnflodYoDfqkBM+XycF9c9vFAv2fOkl5w9uTH3dS
         1OJfhPD67Yj2TNJnwxeRwsU30XHyH57AAX+9U25loojMvKtitafbuW/nEOk+jVDEU1IU
         uAhoYdO225xXP19huzFhV6X8CuNmZnckQkCdyAkZR5GDrGzVF/0z4yEkpQSAqhqzXFm6
         s/oH/MBZcNzMVyx0bwxcyCoJTeriVLAfedm/n7IrmL4y/7Sx9pg4UfitWC1Ck0EO/Mf8
         Mf128fpY8DjqSJn1U1yhnEIidtFNL2aobvUSIDUn0FU1eZorrHA9GuhBS/PV8qs9Lzdj
         lZhw==
X-Forwarded-Encrypted: i=1; AJvYcCUtrmcWWjljd4IxxJvNyUbuULkOn48qz3IED2KUe08XPFF9Nmkc+Hrx47hPBflwwaJp0M9b@lists.linux.dev
X-Gm-Message-State: AOJu0YzqXVN+XxQrdkn1V0BDis2OTR6OH17lZuuuWFtWh6dbP/WM9vpI
	hVfqb7iak/Dn5mgtfJUZt41ebG9IaXOXLuOhvlQdYdQfDREsliQ+jjZ/3ngDLo4zKCyirwDgR6y
	/5NaDxnECDobNONy8o/msmG/gemA=
X-Gm-Gg: ASbGnctT8WDL5uhsVxJhklCp83LW9cCCdYYuRGBWtW2lDHAy3qr8IdhqC2SMtw0o7mA
	adqEHFT7tfr6yadwPdGxNGaHxZ6PJoJQCBBoAdp+NNHI0JJuKkYPmau5wk0DfRRBlRg3ZiQFjGQ
	l8Z/pwbdnPwc9zD7sfefrvh2Pe04A=
X-Google-Smtp-Source: AGHT+IFcAQGu4dcHPMMMTDjZXD39ScyoZicDpJAPf3QODoX1p8n5ve681VrqpR7cohfc9ZYH79+ER6ZKnoyA9ZodQdk=
X-Received: by 2002:a05:651c:2211:b0:30a:44ca:7e74 with SMTP id
 38308e7fff4ca-30d6a3e4308mr30581311fa.12.1742482850475; Thu, 20 Mar 2025
 08:00:50 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20250320063903.2685882-1-avagin@google.com> <24d6f7a9-82db-4240-a8d6-2c8b58861521@lucifer.local>
In-Reply-To: <24d6f7a9-82db-4240-a8d6-2c8b58861521@lucifer.local>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 20 Mar 2025 08:00:36 -0700
X-Gm-Features: AQ5f1JrXudWuepBjRLzmdl2-9SJu1uWlfvYIgvYvJPd4oC0rVqDvyy0YLbrWIvs
Message-ID: <CANaxB-xuND3OoUqDrFQfN+xLwiWzY0SMRJ_RvF1+-emTuqNZkA@mail.gmail.com>
Subject: Re: [PATCH 0/2] fs/proc: extend the PAGEMAP_SCAN ioctl to report
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Andrei Vagin <avagin@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, 
	David Hildenbrand <david@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	criu@lists.linux.dev, 
	Alexander Mikhalitsyn <aleksandr.mikhalitsyn@canonical.com>, Pavel Tikhomirov <snorcht@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Mar 20, 2025 at 4:04=E2=80=AFAM Lorenzo Stoakes
<lorenzo.stoakes@oracle.com> wrote:
>
> Well I guess it couldn't wait ;) we're (very!) late in the cycle and
> immediately pre-LSF (will you be there btw?) so this is 6.16 for sure.
>
> Kinda wish you'd mentioned you wanted to do it as I'd rearranged my
> schedule to tackle this as a priority post-LSF, but you've done a good jo=
b
> so we're all good! Just a little heads up would have been nice ;)
>
> Some nits and you need to fix the test header thing but otherwise good.

I wasn't rushing these changes. Just trying to help and save you some
time:). We'd like to backport this to older releases, but that's a separate
task. I'll submit backport requests to the stable branches and hope
(fingers crossed) the maintainers approve them. Sorry I didn't let you know
I could help with this.

Thanks for the review.

P.S. I don't think I made the CRIU urgency clear enough earlier. We're not
in panic mode, and we do have time to handle this. The lightweight guard
regions are in glibc, but aren't in any distro releases yet. We found the
problem when CRIU tests started failing on Fedora Rawhide. We probably have
a few months before the new glibc hits official distros and becomes a real
issue for CRIU users.

Thanks,
Andrei
