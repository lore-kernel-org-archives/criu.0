Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58690335089
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 19:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.179
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769629142; cv=pass; b=mXy6LxnJ4+fRXW5L9Yg38Hx/gZR7OPP+4gZ2mgl57wnpy3bKDxDEZH+QTITaeYpI1ZYV22JiU0AzpDFNaMKBzkyh0TbUaU7E6U2hCNhY8Qr2jgzEtF5a2jx7pa5VNnq0hK5gYrYK4jl2Cq1Fv7g4T5KelXW2LjeOVl2xvPC6HUU=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769629142; c=relaxed/simple;
	bh=bXl7KaF1vRdlRkYFC+pk1cUVz5PrRmXFymwTyH7l1nU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=hBtKkbZim+iBkUbqdOkPy13w5E0+TH1nWjhxWrean0SADQQxbStOIk/CLdgp4wRku3V0X67G5HsTPOn939801GcBUYEaPfIFy1xR26KE3J/y3519hfY3wkccUoAylw6iop+j02SlgwoWeFWnsaB9Rj4y9bWoEoP2c1bdv+e7D6Q=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=rNNHjtTy; arc=pass smtp.client-ip=209.85.160.179
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="rNNHjtTy"
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5014b5d8551so74631cf.0
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 11:39:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1769629140; cv=none;
        d=google.com; s=arc-20240605;
        b=Vbf8Lr+dJN/XEO1YQd+PF6bTuKqYuO0NQRojRvYeqFcNTVsEmS3goFpeNbQx1Yc8uB
         i3kGs6AjF0TZ8+GnVL2rbDOu1HuhhXfd2PbckYJYSULqJpgXt0UIaS7E6wLcH1e9M254
         Tj1SqE2QhLInALofNX58n9KCXR3NfWuVKLWzHGaPLnt6IJtqeSDjUG9hXdPugTi0IEfL
         onn+9Wxl+34RDOOiF5kiBrsYubWxcc6/vbp5uEN0YwYHuA6kQ96ScUKIlGDXsrvoN86x
         /GyxX/4kJKQQP54hHkjIlR927wCRPw1n/NcCXd9MZCDkvEcSrtyG200/AYpyhl53Q4qU
         K28Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4v7ySYKp8bMgL6J1iC9b/PIn3ZsRvNpKsfV8vp1Pby4=;
        fh=PihlGOrjqBP04X07bM64/DAgUyMrBpQmJLC8v1YQhSU=;
        b=HtGsjKsyeNQsp6OzCo2g00G/Es20WhIhNJdk2BpWBEUBd0k82nxvCZt1oQ/FmpN0hr
         mz9rKFz22eJ6WrxvaV+kV6J8OZz575QQbpUwFUh1h2fIknCRRK20vO3L+TT5X+/hED44
         iXLZFlIJrTkVlSxQJ8e+Pn2TGteA9QmFp0+gpR/T7fp1UZIlrAEn/uHVarVZ24eFit5c
         pVIxCu+YH3FUkpCIPZ02sD8IV/vmH98iGhd+6r09BR2SWZL7SDDVx1L4cytTB5xLHGQg
         BZ929rlr7pb8avw/NeBUTRSWW87iVL/i/0g0TBldUdY6/AxIO3hoVj7Pf9dglBYphWEn
         kqVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1769629140; x=1770233940; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=4v7ySYKp8bMgL6J1iC9b/PIn3ZsRvNpKsfV8vp1Pby4=;
        b=rNNHjtTyS1FYjwb9Oie/5gLLHenRbB8aW1RS16Vlvbc55Ax3NX64mdrh9nw0o+UK4N
         Fl3niqmIdJOm1w4DENERUbgNV0p2xbCgXohcjgwto64ldnnqFximrKDemS9GtacASlxd
         Wja2yMwBzj/zJVdEfy58Ta/EGcDG7vDuQck5csZ4dmNrJevn7ayFIbAgTqlGjShVZIM7
         ncYNS0REmVOGonEcJ2HDXyoqWxF7xUaYKQflCh5R9wQRTVjqD5q/gcC5c/bol0hKmbUG
         Cg3znFwjT6WxNzEXOpybzdwzo7Q9Typ1yrpZ9PEMw5yEED5iB1omZcr40Sdt+4QQYAh4
         cW4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769629140; x=1770233940;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=4v7ySYKp8bMgL6J1iC9b/PIn3ZsRvNpKsfV8vp1Pby4=;
        b=F0FlZP/tQDNf11jEqG3jPc9URdfVYmEb75QDVh6Ect8VR0CtCSg9mB3z9IpYdd5cqX
         XMqFrZNp2QfA1ZIh1spWMfYL7I5GOpTSy9PIVqGxm5PD6ex5fRr+jYvMbAMRtvbsGyqy
         t7vBfg3opHFwb555SZOMcUI809Be7xIb59omy6sNHIbuuu+DjL+JrCDaHpnT9WYauw1J
         Bj2DUSfm/tKFwmRXUZmgse8UEACoLE39TfTX+j/281DtGTNZLjSXFe1U5n2SwSEOM/xR
         buZHA5NSMnKWFx9cLbdL20xD0yuLBofG3Gnayj+7zdM0Fi8fqnkPFMUV+xQavVQrTp9D
         TsEg==
X-Forwarded-Encrypted: i=1; AJvYcCV32Z0rDVmxK4SriiLn/urRTj9K9DappoQT8ijytP8BG98vv0bJhgB9zMFevrY7z+R4BYDe@lists.linux.dev
X-Gm-Message-State: AOJu0YyeJ8skK62fwJLb8XrxCst9JEAoYgBwFhMtxwy9t7HESj+RhDWn
	a9YyjPydNemYegNQPtKXq1+uPLAIsNWFdXtsDtkQk9g9N6W57g6tYmG+js2AabiRvMfzXRrP89o
	icDGDTqUbsJFDyN9zPbZvq1TTj25TRWIwjcL/crPe
X-Gm-Gg: AZuq6aI+JmwllEHEDHd8K1/TzqyoLBfxbL0enBR6/aC63QHrR5taWWn4h/e0+GXWllI
	TrVm6vI/ocwf1kZIkU3KeegmFq+pBO74YU+2Fpy7yDxinPaPFsuBWCF3FEYuWu83CrAcb2HBEo6
	TFPMWjyPt53cI3madiM3P9URPZLQgKvQj2SLQq0lcdNxBnUc6aeDEKfSZbrVskujI4iQOfSZdWb
	6jAzr04NiSiqZphksp9UaMTXhswUxz8jquoFe/+u6AfisY8vFbrRvxEik12ljy4AUEo2xA=
X-Received: by 2002:a05:622a:a548:b0:4ff:cb75:2a22 with SMTP id
 d75a77b69052e-503b68c9820mr1112071cf.3.1769629139985; Wed, 28 Jan 2026
 11:38:59 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <cover.1769608658.git.b.sachdev1904@gmail.com> <5bc8d1e2b565f5c10c9591c9fab8b6e7f545bf5d.1769608658.git.b.sachdev1904@gmail.com>
In-Reply-To: <5bc8d1e2b565f5c10c9591c9fab8b6e7f545bf5d.1769608658.git.b.sachdev1904@gmail.com>
From: Andrei Vagin <avagin@google.com>
Date: Wed, 28 Jan 2026 11:38:47 -0800
X-Gm-Features: AZwV_QgqQZmIm3zNdHRqxw0BGeS93PkiST4hiKb0DWw2IgGU-l51_kFDPeFbSNg
Message-ID: <CAEWA0a77rfpVv93RhyZvoaARtpRxG+Q_aFaDgNR6v=nFTpYzqw@mail.gmail.com>
Subject: Re: [PATCH 9/9] man/man2/statmount.2: Document STATMOUNT_BY_FD
To: Bhavik Sachdev <b.sachdev1904@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org, criu@lists.linux.dev, 
	Andrei Vagin <avagin@gmail.com>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Jeff Layton <jlayton@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Josef Bacik <josef@toxicpanda.com>, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jan 28, 2026 at 6:06=E2=80=AFAM Bhavik Sachdev <b.sachdev1904@gmail=
.com> wrote:
>
> STATMOUNT_BY_FD introduces the ability to get information about a mount
> using a fd on the mount. This functionality is currently in linux-next
> [1].
>
> Link [1]:
> <https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/comm=
it/?h=3Dnext-20260126&id=3Dd5bc4e31f2a3f301b4214858bec834c67bb2be5c>
>
> Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
> ---
>  man/man2/statmount.2 | 33 ++++++++++++++++++++++++++++++++-
>  1 file changed, 32 insertions(+), 1 deletion(-)
>
> diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
> index 79ee752c1..d354f988e 100644
> --- a/man/man2/statmount.2
> +++ b/man/man2/statmount.2
> @@ -24,6 +24,7 @@ .SH SYNOPSIS
>  .EX
>  .B struct mnt_id_req {
>  .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
> +.BR "    __u32  mnt_fd;" "      /* fd on the mount being queried */"

struct mnt_id_req {
        __u32 size;
        union {
                __u32 mnt_ns_fd;
                __u32 mnt_fd;
        };
        __u64 mnt_id;
        __u64 param;
        __u64 mnt_ns_id;
};

Could you please document mnt_ns_fd as well?

Thanks,
Andrei
