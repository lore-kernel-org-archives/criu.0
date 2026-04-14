Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FAB3EC2E2
	for <criu@lists.linux.dev>; Tue, 14 Apr 2026 16:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.48
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776183051; cv=pass; b=p2D4KOYiEYOINyotU4X/e2py8qdvPa8FZmqSBhoT+hCKBe0y+OEh7Q2Dky6T3O947hLilaUkP27AlRJOUiHlK8xIo62n1YPhXalFlW48y8tZri2xR9rzdNbNp/YqNZjtNgS49PpijKxbIS1UIz8iZ21uh50yw+46sK1uT2Jqzow=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776183051; c=relaxed/simple;
	bh=YX++MYxLFsucVyf1JyLFe0+wvm4f1uUa6ld++XlFong=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=uWS7J0x0e8H3iNQhhl/W8GoIyyVCX+vpxO3QElpVbhn4G5qoiqY3+4Ad38ko7hHPQs8gYU95hj2AMhdnwaoeIMGnkUnuQC7rwt6ZChS0LtOSXkOOo4f3gqeobIji3OapCkSP5BN7WHwdatcpF+dOfCFcfoxAvLaAJsJ2y4Z0AEA=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=oXflQlQ3; arc=pass smtp.client-ip=209.85.210.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="oXflQlQ3"
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-7d4be94eeacso6099305a34.2
        for <criu@lists.linux.dev>; Tue, 14 Apr 2026 09:10:49 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776183049; cv=none;
        d=google.com; s=arc-20240605;
        b=MOU+qLBFVdPQ5u/wgeh7B/F4054LRkSmInQtfQCAAJOJk6iNos/vLxeanJwPbgMT0R
         fv5eG+Zax1uPh9aWSloGIho2WRSv3712YlZb0XYVkdL+rtpvHXxUZYFo0wBBCZNBpjE7
         lkwaiJ1WoPKEre1yIMitiWoFNuOQzNB9JieXER994FkudYKaC10fMuC/FtRA6yJszpQj
         D81caq+jwNC9Zz8qPdeZW4yzDakhlsOPlGFFnUZbiYeQF7NvcZ5HgY9+kokNgShuyBbx
         I12AqWOpA8R0HfRxkYDICTFfl1SEloFYvcyOrPxB4QQZOiyfNDCkqEw+sBhBRCd8FSmU
         tikQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YX++MYxLFsucVyf1JyLFe0+wvm4f1uUa6ld++XlFong=;
        fh=rWXEFOcwddkSchTrIXBxL9M1majO+rdgLNR2XtR5ycg=;
        b=GYdcTZ28oTbDwYAZO4G3OE6nv4ZlhBz7kdWeU4hJPAlO5lZoNyKkNX74VN3lilviVj
         l2n/g9a8Z43HYCdBQkXokxYmATixGJ/BRohF9tyfmWD/IA/XPLeivJtVgltt2iW0rrcw
         XaiHZADvY7jegP7Vk1jHZOFRS0coHwpfYUk4xej8Cx5qMxEva3nlAHPqILttFtaGyN+j
         T5IharHn97Nfdd97Otr2y8OmbcQ5GOio8m4QlazGCGEznMV+Gxf9Sw6P/tGxY6bV6Vxg
         Pghz98biCkYI12IS8wV0/w8VAd39BppVV/L3hE8pnhzJNl6SOQkslI3WTCGFI67NxJI7
         jNzg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1776183049; x=1776787849; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=YX++MYxLFsucVyf1JyLFe0+wvm4f1uUa6ld++XlFong=;
        b=oXflQlQ3aBJ2qD/0ddTMgU2pcBgodJCXMFhjhkkeYAdrwLBtl60YH+xv1s9jBVAwAB
         tsznxo8cB/Jl2rNk9p5zYXCzmfrKOX/6Amkk7NQJt7E4peQyPE9E8CBDQgCefJMYZ0IZ
         jTfdOyqnIf4v8C4MU7/qf2ql3oE73/t5eVNl0fNOsKePtzi9BA8YFa9CIk0dvgm+GjPk
         c86lq78Afu6O8pX+7hK3t37V2w00+IB69snbBg46V4HX435x+klFvpvAsVXMZuNdqcAI
         p2i4Qp9L+HVnODnck0xg7dy1Jt0+gU/QR+3SfeOG/i5nWDb5Q5stoXVR8f/1KvYZonGu
         SygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776183049; x=1776787849;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=YX++MYxLFsucVyf1JyLFe0+wvm4f1uUa6ld++XlFong=;
        b=cTwu7FFXfcJ5aZxQt384tzA6hj5eWEOwXpOG/1kmiE+9ZRt6ES0eubH04Cl1V7dzm6
         JuS3sP1EB4TRWhDfECb/WTSlGGTQzcSEs761EMJqEGtNWmszZTIA/cqYqAikXXGvk6Ef
         e6dJAb6o+9NJyN/xsiexgK2tvOXOs3YqF4E6qojepLVY6S3YQlklY7dvV9y+AvSDz5fK
         ojsvrwFc4DVLycVGBNMq/rKyu54z80pqsUUy25ml+EG0eFbbado4lGbpkdAD8a/CVfEG
         0ZiJpB3shV3OT8HTcEyl6Wp2mBwaW1zxXtxAztnrHczWe9H18z8l/URnOpsJzadpyiJO
         Ktdg==
X-Gm-Message-State: AOJu0Yxlsg3lKKkrM3RW5bKzM8iBImvXrYIsWi9GIO8Lye9LWnDM0Q/i
	MJk3HPBgja88VpCCpenMTj3K0R6fbKOAXl1HnOjKUzG0bzqVRO4RHOckeh4rPYVx5sQ+ZLCfDwO
	VP6WUbiUv89pvOOvSHH3uiJjmlQbvoIwhsKlY
X-Gm-Gg: AeBDiesEMvqQZ/s0DUWhndDD3ymGXhNhvF7S8a2J41MebQLieideg9kttVASQMphXs5
	mADohvsr1V+/6RQLggjbZGtaLbvD767KTInzcR9XS8HVzKxexBk8KvneN9tB2gzpQ/Pyy8AsDVy
	zOQFR4uXMwTWyIP3n1amS8ykjr3yIEQ3S9qaNL+UWjuVhXp+k4Q9iwlhalcW+B4EOkkr4ldUTub
	Oj2G0xzFmxIay8GT4fkeY177auhPD4TVpDaASQaakFQQco3TYxolXwMZGj/oxxC7TKJerM0g6tS
	66Dn/wFQ+l59vDfnUw==
X-Received: by 2002:a05:6830:67cf:b0:7d7:f15b:bdcf with SMTP id
 46e09a7af769-7dc27f7b5c2mr10880995a34.28.1776183048612; Tue, 14 Apr 2026
 09:10:48 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <AM0PR08MB5489AC9CED0FF00B9E9E1F37A9252@AM0PR08MB5489.eurprd08.prod.outlook.com>
In-Reply-To: <AM0PR08MB5489AC9CED0FF00B9E9E1F37A9252@AM0PR08MB5489.eurprd08.prod.outlook.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 14 Apr 2026 09:10:37 -0700
X-Gm-Features: AQROBzBNr6J_cTfXext4AyddR432DY8nBjgnrVvPSyX5JamjjFAk6yBvm2cVSAs
Message-ID: <CANaxB-wi=H=iReKKzBOS8_1a9xHE6iL+zNphU4fa3dyR0nnCXQ@mail.gmail.com>
Subject: Re: Question about compatibility between major kernel upgrades
To: Tom Aviv <taviv@drivenets.com>
Cc: "criu@lists.linux.dev" <criu@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Thank you for the kind words.

Regarding your question, CRIU is designed to be backward compatible;
restoring a checkpoint created on an older kernel onto a newer one is a
supported and expected use case. However, a 5=E2=80=9310 year gap is longer
than average, and such a large jump increases the risk of encountering
edge cases or deprecated kernel features.

I also want to ensure we are on the same page regarding the userspace:
CRIU does not allow upgrading userspace libraries of checkpointed
processes. This means all checkpointed containers must be
restored using the same root file systems they were dumped with. You
cannot dump a process and then expect it to run against a newer version
of libc or other shared libraries upon restore. However, because the
application's dependencies are isolated within a container, you can safely
upgrade the host userspace, container engines, and other host-level
components.

Regarding the fallback, it should reduce the compatibility risk and it can
be used as Plan B.

Thanks,
Andrei

On Tue, Apr 14, 2026 at 5:27=E2=80=AFAM Tom Aviv <taviv@drivenets.com> wrot=
e:
>
> Hi,
>
> First, I'd like to thank you for the amazing work all of the supporters d=
id for this important project
>
> I have a question about checkpoint/restore compatibility across major ker=
nel upgrades.
>
> My company is evaluating CRIU as part of an OS upgrade flow.
> The idea is to run a container with the target userspace on the old host =
OS (so still on the old kernel), prepare our main process in the desired po=
st-upgrade state, and dump it to disk with CRIU.
> After upgrading the host OS and kernel, we would restore that process on =
the upgraded system.
>
> Our main concern is long upgrade gaps. Some users may upgrade only once e=
very 5-10 years.
> In that case, how much can we rely on a CRIU dump created on the old syst=
em being restorable on the newer kernel?
> Is restore across major kernel upgrades something that is expected to wor=
k, or is there no compatibility guarantee for that?
>
> As a fallback, we are considering running a VM with the target OS on the =
old system, creating the CRIU dump there, and then restoring after the host=
 upgrade.
> Would that reduce the compatibility risk compared to using a container wi=
th the target userspace on the old host?
>
> For context, the host is Ubuntu LTS, and the container image or guest OS =
would also be based on Ubuntu LTS.
>
> Thank you,
> Tom
