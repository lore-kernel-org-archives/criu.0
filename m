Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE072DC33F
	for <criu@lists.linux.dev>; Wed, 17 Sep 2025 08:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.174
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1758098680; cv=none; b=AmZu5nq/YFAqqJE/h/xV6KHQ/uxXf8ccY6D5RPWpVhyPgOrPE5aAdqSPhn/DteVFVodHAKXV+0sXHtA3HwbgG64tZU1M25osh4ECX17kstmvQmlT+E4z8rfTxJALaut7lwzHcD8d5bjEKYH/ziOF7xBoRAeparJyw265+VdiDh8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1758098680; c=relaxed/simple;
	bh=RgakKhMaqnDOQcSsIiZ8IIu5tgKBylvLzqe4u2xgZio=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Content-Type; b=fPHx15iAKPrWUA9KQgrRPRn6YotIkzFFdIT5BD6UhsOCuS9d0bMuJFyW05TWUCLLiCf7cFrTBojW59N3BM1EAXs1GrjO2KPLqLly83WcBGckexHB31wa7mGN6A7Ys8cmG0WZXKXPN0L2FeJGdoBFqqN8y8qTCNpKO70EE5SGlCo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=hasA630W; arc=none smtp.client-ip=209.85.210.174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="hasA630W"
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-7704f3c46ceso5619482b3a.2
        for <criu@lists.linux.dev>; Wed, 17 Sep 2025 01:44:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1758098678; x=1758703478; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=RgakKhMaqnDOQcSsIiZ8IIu5tgKBylvLzqe4u2xgZio=;
        b=hasA630Wa60D3FZ7cWCZBS+F2vAttVykxOH+ungWWPggnvYZC+INXB3LqeeG1sbu5j
         1XcvAwmw2oPuoAptlIdilXKxyDyOHDvZErIzKzSb5fhz3/VPW3bzIreD3K27sfy4lcl8
         LJIiTO8+7yoz8AJzZpGIeCjMcvmwA6fK0kNkm6mJ2mvN+CFpUHtbO5Yy0Mnb87NIItMk
         b+1fLK0Q1CegY0zitc0+pAu+OCmrL0gE1PAkBXeaDjtHUg4i/ILAkrNvwCkHUi4Kr/eP
         la3inbBbZn6HSE7F9lyAonDNpDDOt0wtyCDpMGmUU7v6Hx9YC4lckGdyGlnYNVTn75u2
         bkag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1758098678; x=1758703478;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=RgakKhMaqnDOQcSsIiZ8IIu5tgKBylvLzqe4u2xgZio=;
        b=WIAPNKz2PhCZjAS84FsvJhfEwAXYzzfSB8kn4QD39gfJJRu9gpxvnMWkQU0Kktux1E
         +WAx0Z2g1UuD3+rbjr4ekEMiP24NMcnX0Wb0acDb3BeW97u+XodjrHsTfejL0vLfruxX
         71iRUA45L0HFEPLX23kqxmV/dWBO1TPWOESHpTDF+0BoiydBGTjTteEehwCif5FOAy8E
         OkMUFSyqxrFp4+MbsCxfx+VyIrTHdwcjuIwHbtmh+ZHHgmSCaL67B1qlvlD4XtC9JtO1
         mMGNbmaS0NqsR0A4C4ap5Ij83UhtmOcbZvRhVmG4a2XIVK37b226+4+qdQHxtv7nYuB6
         6Vfg==
X-Gm-Message-State: AOJu0YzRdwC9jbcJQgli3QJgFKIEa6uQcUHrpRLM6jk9gw8MXOvld7By
	vuLqhIkgcWDPIMZzYYcx4V4FMvX0OmUaTBZ7xt3eXBRbzFrDcgw8hW+4ysK17bGT4yCMQq/NIUw
	GLAXnTtp5CMN7ktDnOcioYwhRyJlAP61sTl64UabxWg==
X-Gm-Gg: ASbGncsd/XdwdHcqIV7S/Y5QRQQGfT1DUn3I2afzofFXtlNimOHwb2XVf7F3TggWGN+
	Z5dHVYGgPfKzCniICO8k+bFIf2J/b6mbGO8c5JXryalvNj1GJZa3FUJk1qEj7hyu2eqmn+uHnXc
	FSA+6BVH6oav8AVvIoC5pbwqdjNQf9A6YhSBWUkI46uNnUPltvHc6SIg5hcnRq80n/y8A/Jomtq
	CtP1JpD6eGPRRR6e8j9
X-Google-Smtp-Source: AGHT+IFCcaQJe6Yd0/k1wN6DfdUUpynx2Ho21+iEvvn0j+snLmk6tRfjEOz3dM4gz4otVjEQEJiU7bm/8Pj5U18EF4A=
X-Received: by 2002:a05:6a20:a120:b0:249:467e:ba68 with SMTP id
 adf61e73a8af0-27aa5b82489mr1840808637.50.1758098678397; Wed, 17 Sep 2025
 01:44:38 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <calendar-0f03b80a-676a-424a-b295-3bced1e6596e@google.com>
In-Reply-To: <calendar-0f03b80a-676a-424a-b295-3bced1e6596e@google.com>
From: Pavel Tikhomirov <snorcht@gmail.com>
Date: Wed, 17 Sep 2025 16:44:26 +0800
X-Gm-Features: AS18NWAPZKdLB8SwqHkG5OCYuzVLbNGXHVQ9RuR48ViTGiHRV3MEMmcbhUAQUI4
Message-ID: <CAE1zp76eHKY+nSwr_o6OQHfYDkTjSqvQOwrybZWYfhvpmiGSwg@mail.gmail.com>
Subject: Fwd: [GSoC] Checkpointing files on Detached mounts.
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello all,

Bhavik Sachdev has been working with me on the Google Summer of Code
project implementing support of checkpointing files on detached mounts
(https://criu.org/Google_Summer_of_Code_Ideas#Files_on_detached_mounts).

This is an extended timeline project, so it is not completed yet, but
we are happy with the current state of the project. We want to share
what we've managed to do so far and what difficulties we face on our
path.

We want to invite you to join a virtual meeting on 24th September 2pm
UTC where Bhavik will present his project.

Join with Google Meet

Meeting link

meet.google.com/tav-akxo-nxw
[GSoC] Checkpointing files on Detached mounts.
Wednesday Sep 24, 2025 =E2=8B=85 22:00 =E2=80=93 23:00 (Malaysia Time - Kua=
la Lumpur)
