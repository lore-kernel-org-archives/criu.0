Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E007228A726
	for <criu@lists.linux.dev>; Mon,  7 Jul 2025 13:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.51
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1751896442; cv=none; b=AN1hI0TiYNlSzPoy+HgBtTQ8sWxuEw0Y764lMd+QR04znqeu2GHTuGTzb+tF8ca9YDxGwgHFjk2c0dY35em68PMpaHHtYkBoDwxISDgEisi/Xtj/27ByylbEqQviM0EUaMbMLFRT6+CjsQgYSijTnWafC4yMmQs4IUpF8hzjyFE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1751896442; c=relaxed/simple;
	bh=x9L65STqLpZL5/3gcsynl9sKoj7AQCyq8nXRcktAp0U=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=V4fY0SFoD8VQ7t75/YGCPFHYLRB7TwzzmwAi72i3FF3Zv5vGfEUOCgBFx18nVGXH64ZR5C5HcEGueIWiwpgUZTOkXBDrTMexbZ45FTBDK1gLfRPKK0Z2JfDOYMZB7HcX1iGS0P/oBwUaEbKs34hdU7VW7vOxPLQaSonhK7t7hbQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seqera.io; spf=pass smtp.mailfrom=seqera.io; dkim=pass (2048-bit key) header.d=seqera.io header.i=@seqera.io header.b=Z7xgAPYz; arc=none smtp.client-ip=209.85.167.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=seqera.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seqera.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seqera.io header.i=@seqera.io header.b="Z7xgAPYz"
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-553aba2f99eso471072e87.3
        for <criu@lists.linux.dev>; Mon, 07 Jul 2025 06:53:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=seqera.io; s=google; t=1751896438; x=1752501238; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=x9L65STqLpZL5/3gcsynl9sKoj7AQCyq8nXRcktAp0U=;
        b=Z7xgAPYz+GuOzbsyCFfZoWh8EQS6/YkDk8yJykzS2iXJcEKU1L/EY6AfZTtGUPGw0F
         MFjMQy+L6ClhDjaiilQDWcR+J9AdVVWWidr7Egca2o6GAOKB9ne/h0Ycy3ZyEAsUnHdy
         dMy/4eUwxXoYcN0FflPaHUbELJD6wBPVybqOBX0tZAQGbRG8GAco43Jj1ONfGuw3ikFL
         7oCX8/o29BClobVMpdEiGLdkqTbi7B0sXpZjbai9ZRJDaqjKEWNVOU6eLI395dn75X9t
         HMErXuan1dSYafCrsFYm3oVQdrb9mXURG9pKOTw+SUJBq/N2cW4SRrnH45klAKZsPEG7
         +Fhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1751896438; x=1752501238;
        h=to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=x9L65STqLpZL5/3gcsynl9sKoj7AQCyq8nXRcktAp0U=;
        b=LHzwje/jLXL/dwj6Ce255+aJy/JGu2qinzlyXrAs8GYPk/9ydCC0SRxCnMTceUUivd
         NEbak4gEMQ2eloOOHfdLrKlWoSSVU02dQj0+0kVhNdsvj15paRxQ5cH3jt8L+a4eg8Nv
         VM/CVv2dh0nzyjPBlP+WtvJPICM/9kDfEd50BSkW/nDQgiIqpJaWlhWi+5KxwGeXw5Bs
         6rBOrgCFLbLrMWciucfKwvu5gAjQhnyc/q7bzdxNnW3HE35JBrpnIFjJAioTnfbDPBzM
         OXUQMXwU11I8sVLxVgUKMjB7GxiF8fwwNqLZlBxM8NtNrhPUu+dkr6BBX3+iCjv6yOiF
         pCTQ==
X-Gm-Message-State: AOJu0YwZOiUw4ZOvHYfjN0B5b+MxIrf7Rfo9LZIQWyuWArZQl0WExVcF
	USmGNptM9+K+J45ckkat1YE5IOSbck5egrtooC89H2AxPJwqKmKL+kHrRRfxrLoHvtxtZ16/6rz
	8otwFNoXRN0Y7Yy7TU9ECCvX8hpUTfmt0PtxRjiHnmktFPYSBoFa5kOQ=
X-Gm-Gg: ASbGncspOruvQKqVyDDnYO4EDLvA0E6Pv3UGOmvqPR9jhlyRR8PMLPF2op+7J4Wy7wU
	YgnPF67BATlom5LIDZsY9c1hSTxdytNx8DPnmPgrDZ+PJwrJ0i1Hm+HeXXToaCD7AQM88grNDAi
	bqVhjdHh5EN4tMIYA/8TVxQKFyR2I+wFs+9rilpJ78lW41Z28uyG0SDVqlunrdRA==
X-Google-Smtp-Source: AGHT+IF86qblCx4K4/r4g3MaLz0cVzhzWV9r72XdOM8iI/p5jdGcpBE2FTKECBLWOXRG8S18iawxoJjr/76YxHk7fSk=
X-Received: by 2002:a05:6512:1388:b0:553:2e82:162e with SMTP id
 2adb3069b0e04-556e6569d6fmr1103238e87.2.1751896437641; Mon, 07 Jul 2025
 06:53:57 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Lorenzo Fontana <lorenzo.fontana@seqera.io>
Date: Mon, 7 Jul 2025 15:53:46 +0200
X-Gm-Features: Ac12FXwF2kXOz8Q6A-M6x9GZMEovEJv-BxrJqLcCkNRvuZWM0SCpcxSPEQB1Klg
Message-ID: <CANsVd3aWn_h2+RndRoWvyNTEMww6FtCdjj+n_FdYbZKJNkvY8Q@mail.gmail.com>
Subject: Static criu builds
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

G'day.
Over the past few weeks we have been working on building and packaging a
static distribution of criu (and libcriu) using musl and with all the
dependencies
statically compiled as well.

I don't expect so many people here to have the same need, however I wanted
to signal here that the repository containing the build and packaging scripts is
open source.

The idea is to mirror the criu releases providing the static artifacts for them
as soon as they come out.

The final tarball also includes source code and third party license notices.

If y'all have any feedback or ideas it will be appreciated and thanks
for the work
you put in criu!

Ciao!
Lore
