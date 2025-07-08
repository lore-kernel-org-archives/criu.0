Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC871E5705
	for <criu@lists.linux.dev>; Tue,  8 Jul 2025 05:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.52
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1751953013; cv=none; b=CzLw4Wn/jb7sZtVKrHYyEwqdRKbqDryslwMW14csg/CQ+CoPZjpbnPkhKzbjO3GkGG40l4hgsd40mfdh/6sYL+i6gISyrW30wzrgrh50ouQaigILp108SSxQHEKaPdfE8ihlcvRyqGkC7SLMO5pxNSgbO6fxCCTAkEMEGceuvZ0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1751953013; c=relaxed/simple;
	bh=veV62XpyF1IjfLYX1YWxnf4c8IJW7tR0OOpSMKYRvNk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=IEDvF9e7kSCHDi/5Ts5Rs2M3/UfStESssf48EiTiWZ+NAzEA+k79igSylfzjhIlXVSWZfWIJDVtXlWaUBuH6Jo5LGQurIpdyRcusLUsrJ4M+uuqqu9tZ26Zs30o8mZnn5laVb7wrsFNCTLxTlnGJOA+oUxk1SfVvnll/svWxOZ4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=m4ft/m8B; arc=none smtp.client-ip=209.85.210.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="m4ft/m8B"
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-73cddf31c47so53013a34.2
        for <criu@lists.linux.dev>; Mon, 07 Jul 2025 22:36:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1751953011; x=1752557811; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=veV62XpyF1IjfLYX1YWxnf4c8IJW7tR0OOpSMKYRvNk=;
        b=m4ft/m8BWrOkrTNiB8QjqA4KNYFhcBmLRBTne7Q6SyD8F28F5H3DbPuHRmJLl42qXw
         6GC3QwFC+40Nxo4amLlf4dWrk28UlhFTAh+OUyquT0iJ8v/V5DDRa9hFz/IMXoQmS9Y9
         0Tv+fG20Lu2plmIZoVEriV5TAVplMSLm5PmMPkGuahtS4ps/R/uwXN+kemekepTNHXqH
         Zw2ZCGI38XiFgpi+MUSfxnMd7W694ctJVd9J7MQe1/UiRJ6ccE3mWue6782y3vSJLLiN
         gPlaFGkC1Ls984sT8yBjN8WEMde1TCvojS5rHkRRW+MgYguORGld67ucMdIb8RjRk60R
         vJ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1751953011; x=1752557811;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=veV62XpyF1IjfLYX1YWxnf4c8IJW7tR0OOpSMKYRvNk=;
        b=UfJ9AqUC++arFEtWp3bGbZfTaFd4qOJEdi1n//E8EReRkXtFEDuufn+g8tArXiDckP
         WjGh25+equZ+sbwhy2bvd8OGGUj8LjfujQ/a2udBycPrUBj3M/pxKSIKfdljYnISVyzE
         CBYWUU1Lli1pUZsEkvzOCEkSHC7Xv6f7MjapsoSlC9WPjFezlCQuuoANgJdE67WTLR+h
         7/BhIp8JEmsDq560vKkDAoZta1ONttnPT2EWJgWBceRcdzjqlph17EjDLNGrJAR5ADh+
         +omSClREd0FjJ7SxfluIFUWn0Uu6yheqMjTmKUx9QGJ8sTHyAKJ45aFglnXEnLZc4mAJ
         bRpw==
X-Gm-Message-State: AOJu0Yxhp7/P4w6l491q9YrowvLJRrVoaGvm/MJAfymgsm2mY9tpEv+d
	YDs1deO1urpBztV25rewPRmR9nyvt6rFGQzyMGTlROWISfzJs7krIzmfuQohV8dQioldmBQp/nO
	UY0tF2BF8VlFyMf+odEUrKUUJZ8jit8+8Xq4p
X-Gm-Gg: ASbGncvVTCjwKXN1FY7rNscW+c8xbcMDXSrSRiEV2kOmFWarosmEJs9ytTftks+O0MD
	8yF0e0PrvR8iSpWmYNv+mvYnZ1CewoJn1o/wtNIE0nV9Gpldj+cX55j2FYQpd6k7eaZprLW8YM9
	V/3+S8TELvQPmKh7oq6LYarw93RwrccEJTjHKhg4K44ij03C0iXKwgUBY=
X-Google-Smtp-Source: AGHT+IEGrTy6UqFqbJZL0SFak7zooFKDeWNzrXbSLHGNw1j3pBRiJ28hgmJf82qx9lfARppwnpO5fVeMHhZ0BubPI/U=
X-Received: by 2002:a05:6871:887:b0:2ef:2af4:dfcb with SMTP id
 586e51a60fabf-2f796cd7322mr11499024fac.28.1751953010982; Mon, 07 Jul 2025
 22:36:50 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANsVd3aWn_h2+RndRoWvyNTEMww6FtCdjj+n_FdYbZKJNkvY8Q@mail.gmail.com>
In-Reply-To: <CANsVd3aWn_h2+RndRoWvyNTEMww6FtCdjj+n_FdYbZKJNkvY8Q@mail.gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 7 Jul 2025 22:36:39 -0700
X-Gm-Features: Ac12FXxTpTR9H_5hUK4YHbxfSV_2A43pXqKAo0ywxWf1a1sHF5jDhhH1ELbirBI
Message-ID: <CANaxB-wwovBwfTf9NUcAxy078wbpF9aNcQEfbX5nGaFE1X+RpQ@mail.gmail.com>
Subject: Re: Static criu builds
To: Lorenzo Fontana <lorenzo.fontana@seqera.io>
Cc: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

This is a great project! I think there should be enough users who are
interested in it. You can keep it in your repository, or we can try to
figure out how to merge it into the main CRIU repo.

Thanks,
Andrei

On Mon, Jul 7, 2025 at 6:55=E2=80=AFAM Lorenzo Fontana
<lorenzo.fontana@seqera.io> wrote:
>
> G'day.
> Over the past few weeks we have been working on building and packaging a
> static distribution of criu (and libcriu) using musl and with all the
> dependencies
> statically compiled as well.
>
> I don't expect so many people here to have the same need, however I wante=
d
> to signal here that the repository containing the build and packaging scr=
ipts is
> open source.
>
> The idea is to mirror the criu releases providing the static artifacts fo=
r them
> as soon as they come out.
>
> The final tarball also includes source code and third party license notic=
es.
>
> If y'all have any feedback or ideas it will be appreciated and thanks
> for the work
> you put in criu!
>
> Ciao!
> Lore
>
