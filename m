Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26EC2F0C69
	for <criu@lists.linux.dev>; Thu, 10 Jul 2025 17:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.43
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1752168779; cv=none; b=XY0X5WsxkJvmk2WvFosPatER5LRCF2/vyuoqZqM9lZ31B+GeLZzfP1vjXnk//g2ZB+dDNXIGu1zuywTJzTz8H4/gxRPqJhGVSOpoyrGf+gTxC/Amd/z0E+iBAFcDiDgTa2V1k2cAt60RQsSFyX2bfnHrwwsm95UlPRwsV4CTXbE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1752168779; c=relaxed/simple;
	bh=+Fh7f8KGo4bajNd79mbTAgyZfLF8z2fV0GisQUmD5yU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=P4qZFcTNAeeE0gVB8ItUx4ls2yXyZGQDFF2REbXOhbqFBaSNfXRSb6qpF1DoFixH76kfzMDq/IKSPHfvzS2YBVODoBQqlzkZqkARvjawPNyqOY9IOAj+W0L2uGi8ocpbte/t1lmAAXjuxsQFtDIdiIw8qW57SYA2+wHcjPn4zq4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seqera.io; spf=pass smtp.mailfrom=seqera.io; dkim=pass (2048-bit key) header.d=seqera.io header.i=@seqera.io header.b=dmE9K2Qe; arc=none smtp.client-ip=209.85.167.43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seqera.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seqera.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seqera.io header.i=@seqera.io header.b="dmE9K2Qe"
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-558fd84da64so115950e87.2
        for <criu@lists.linux.dev>; Thu, 10 Jul 2025 10:32:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=seqera.io; s=google; t=1752168776; x=1752773576; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=pQyfQdWHSpkU+/0GVOaA5da9LuKbJx1ncSmXe/LlCe8=;
        b=dmE9K2QeFbXLU+0DdzPLFn4UrlTHjy/hNqmauWtqbDx3lhaYG4SS58bARfE4EtZZH1
         EOjM6I28AhoOcPfXLtmN255cq4keeujuFaL7yk7VFafWrEf7hsBK0FGaJ6BMQqegQuRu
         NCN2rWuRsA2PYTN+wmAJ0ElHM5T14vUFcLoQKwOjxuay2yUu38HrDw94vFNo0Mpc09e1
         vNMYf5Ec6BP+0VUuo6taJE0FtDtyPBUS1/TEsLAnePlvyG6QuoHoG0J7JWiYsWmARWqF
         iT+MmjShiF3VxmfdD6VoSJ+miH13p/5TqUTh7VuLjaG7Bxm4lxamNGzk/qIsHaJaa6Kg
         0Ukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1752168776; x=1752773576;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=pQyfQdWHSpkU+/0GVOaA5da9LuKbJx1ncSmXe/LlCe8=;
        b=dDDJJib68R/DCDsOyn62sKGmUV+Rz0IJJsuhfKxtBGw/LAPdOYVs1N4lTS56z/VlAi
         Td+bRWuX8lMDp0QBWRShtap7gYtDRP3B37IA5v7HhQGoDNlMkq66fTwfN/u6olexuuYU
         0wRY1BgAeJhPg7A9F/ggjlQpPALKcm5A2OVuOequcb2st9qAJiYb76loh4tFBazHcvi9
         5Idu0cSBD/nXkVm8UNUGfqARjIhVD+8+OWUK9LxgsrQCfX20iCWKzPbRKzDU3+Jbu5FM
         om6FmERzokXB06QqRmS6VnaphjBV/o8CaPr7K82aamW7fztmXcFbzMb2Lu0C/MVhVeC0
         UTcw==
X-Gm-Message-State: AOJu0YxvJm16GMYH5jsONQ1BxC5kkaDUsr6tHANYurVRPB+TIOMhF1xY
	Fzl8a4iWJAkSIPNTU0rUFa+SVZ57vXY46eD8uHCdE1FYB7zRAITeT0/HVZtR+2GAINjGgTgUnUl
	cxMH9hLtllN/zMyUAmLnrJwmV/QdIRQQ9IycDx1QOHg==
X-Gm-Gg: ASbGncv/ify8MtM3I2VAqFdqvD+25mOc2jWgiJqOWZCy61UCpNme/njoWCtuRMQmXhj
	4nGj5unKP5OLEKqegoeM1CQs9ZQj6Ox6tPso7eK5vJ49xL0FsAnhEQj28dqIYgkqon4nkqp/yXb
	qOwKCVEfBqZMGMh1SqaaHcNKtxUSk5aVq/fxsb/73XKOEqD/g6mHDI2+aT
X-Google-Smtp-Source: AGHT+IFNQo234icza7qBUVtiLdImEKSJkvPdld7gcvIb5kzb9a2j3NhyPsVwOwO7BCZXriCQuJhQIkyCAkuVJW90PDQ=
X-Received: by 2002:a05:6512:3ba5:b0:553:50c9:c8a9 with SMTP id
 2adb3069b0e04-558fa8dabb4mr900903e87.8.1752168775594; Thu, 10 Jul 2025
 10:32:55 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANsVd3aWn_h2+RndRoWvyNTEMww6FtCdjj+n_FdYbZKJNkvY8Q@mail.gmail.com>
 <CANaxB-wwovBwfTf9NUcAxy078wbpF9aNcQEfbX5nGaFE1X+RpQ@mail.gmail.com>
In-Reply-To: <CANaxB-wwovBwfTf9NUcAxy078wbpF9aNcQEfbX5nGaFE1X+RpQ@mail.gmail.com>
From: Lorenzo Fontana <lorenzo.fontana@seqera.io>
Date: Thu, 10 Jul 2025 19:32:44 +0200
X-Gm-Features: Ac12FXysQLNdajoPIEn0z4oBi7aqtb2ToH_BrCVOd2Q5T6GPvKpWCzJRXws9DdA
Message-ID: <CANsVd3YupeSv8f3cMUfyREwjE1uQH2dgfihmkG=CzaU+5+r=9g@mail.gmail.com>
Subject: Re: Static criu builds
To: Andrei Vagin <avagin@gmail.com>
Cc: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 8, 2025 at 7:36=E2=80=AFAM Andrei Vagin <avagin@gmail.com> wrot=
e:
>
> Hi Lorenzo,
>
> This is a great project! I think there should be enough users who are
> interested in it. You can keep it in your repository, or we can try to
> figure out how to merge it into the main CRIU repo.

Thanks! There is still definitely work that needs to be put into this.

One thing I've been working on is to allow registering plugins
as object files statically linked against the criu binary  [0].

If you have any feedback about the approach it would be greatly appreciated=
.

The idea is to try to surface 100% of the features exposed by CRIU
to provide an experience that is close as possible.

>
> Thanks,
> Andrei
>
> On Mon, Jul 7, 2025 at 6:55=E2=80=AFAM Lorenzo Fontana
> <lorenzo.fontana@seqera.io> wrote:
> >
> > G'day.
> > Over the past few weeks we have been working on building and packaging =
a
> > static distribution of criu (and libcriu) using musl and with all the
> > dependencies
> > statically compiled as well.
> >
> > I don't expect so many people here to have the same need, however I wan=
ted
> > to signal here that the repository containing the build and packaging s=
cripts is
> > open source.
> >
> > The idea is to mirror the criu releases providing the static artifacts =
for them
> > as soon as they come out.
> >
> > The final tarball also includes source code and third party license not=
ices.
> >
> > If y'all have any feedback or ideas it will be appreciated and thanks
> > for the work
> > you put in criu!
> >
> > Ciao!
> > Lore
> >


Thanks,
Lore


[0] https://github.com/seqeralabs/criu-static/pull/2
