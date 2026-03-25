Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBF140DFDC
	for <criu@lists.linux.dev>; Wed, 25 Mar 2026 01:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.167.49
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774402201; cv=pass; b=N4AyMdG15M3TsRrjdVrL0VkaEo51MqNlDH/efWmUJ/nw58ZXDx6HSV1nhR+tkoW7XzeScbfwIQ4FHIXvT3nJ3S922GuGGWycqaJ3ZI0x1xuTieEvJtYG2+Xt+Vo/QGi8VeqEcb1ySIr7G6QWkpvYsoaJwRyJLsVpBrIfw1MDMN8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774402201; c=relaxed/simple;
	bh=8pPGVTrc0bbu0x1ilRHAMTpXClKIDn3LfB1Nvf/D+yE=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=m6J0J/9ZGCNkg1PXSLwpcuggMLi07wh5or7YTC8cGC2k83osrbT9OYLqAIUgmW0/vpKqKlkDM1trnQdO7enMTCIrvKoFpazDC2mToFaRyy2dJMYaYSUjMXYcP/4Hngn6WzRQaiC5M7lbKEDQZ8mlrkXQxxbp3IhKqEeAb7cBR1A=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=oPePhcY0; arc=pass smtp.client-ip=209.85.167.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="oPePhcY0"
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5a13e1cfa45so5357429e87.2
        for <criu@lists.linux.dev>; Tue, 24 Mar 2026 18:29:59 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774402197; cv=none;
        d=google.com; s=arc-20240605;
        b=is8P8suX/faRwGuZTk/HmrETflUVgBcWraaqiGQgK/NdwVj8mU27VGDVjYbamHwJMZ
         ewyuD3n8nG7iw2EKAeBrQRdFFCgYse0WjH7q5bRVuIBYzGCtZ1Ae6dT5KDeu756JS7pL
         YPnEtIUBw26yLIDhE0bTtj+afF2aiIwlSGXGPDPz4BEoAibzvMNXisTTndV+E8NvFSb7
         jiL0p9bn2TcDS0+8m4cm+tdIn3aglCd9EHyFmKN0D2JZGQu2rEHw7qWldjOJZzdwW7jn
         nNEdCbdd7ApMVxggktWeQWYT6Kbs1FBElOBP/ELForcondIqIL7LE94z3DdrBcfaUxBi
         j4fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=8pPGVTrc0bbu0x1ilRHAMTpXClKIDn3LfB1Nvf/D+yE=;
        fh=7ikekvsLWv0ypxjxODngFW0noBKPHONXSym+5upCKss=;
        b=KYzxp6K6XBVCSP+OyVjT+c9H6YZQ2be1gUk1hZGmCSgcxwXDLSwlIdMr7VBk3UmPJ5
         YJot6bC0BsvuqT5MMS+hk78fE9HOZx/dksiGQcujDappRl/LjeCc2Y+LeneuXV28FnYH
         CPMpywWAS5gTBbz7itZfMH8NyQK5CwMmWoLSdI8H/cUl3qff3NZiS+PvTV5D4qjrcx7D
         t+o/tIJcgbAUiUV45lwKC28OkN8npLTjK9KJMAAWq3YZ9x0vsE3q16LunnN7j9m9gBV8
         Fl1Lx+qCjtRx8hgpsuxEO2j525ynFAeD3/Nhy4zXLQEnEcHp8aRZHp92cx9j+h9CScwW
         nbCg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1774402197; x=1775006997; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=8pPGVTrc0bbu0x1ilRHAMTpXClKIDn3LfB1Nvf/D+yE=;
        b=oPePhcY01Qrh3CVTGPmxflT7Tk+T5CzOofxMWlfSXYfQZ1N1C44yyMJXq+luJ9SY+r
         uoG9JZANR4q9Io1r0tQsyZMoJL9JtphX7/5h68lHRQvGKtRCPi8pncAKCJL3TUoIfKGB
         CTNTl4FIpY3FE3IH/5cCRyV6XulUGwAtqQjdawb+qLOqDyJkZ1oCJw0gn2da5wYQ7hzU
         04Ve3QVu8BFSIttAaAykRuh8WKo1voKbeGGZu3JPq+Z8c/YXl0Kc77qvDFVIyepaaOIN
         Q1c8zmim3yHWNyHf4ZKsoXHDJHR2RbBtHTjy168g79WiHzRQdWERJGwc5ALvzAuEFVsB
         E0cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1774402197; x=1775006997;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=8pPGVTrc0bbu0x1ilRHAMTpXClKIDn3LfB1Nvf/D+yE=;
        b=MObQX4Xp2wjWcsjliMTjckoTSbUDSTNjO9/ItbQ45Ewtl8kBoiXi8bCeA/3qewMqXX
         i+r3juF4J6In6Eqre2CylL5YETWG3N+4LPURHE3drh4BprioTC9j5jj1deFt7UKJJbxd
         MyyOTcc9n6ameDNS0uEqdiVztArhtEghcRqrQ7MArPTr9TAwTgiNfS1l/UrvD+0V/ztj
         A7ERJ/eZgc+0Ln+waeKZaLS/vlnetTEzRGFj8ytC42QnNExbJxl3Hy9WhjH9hYAMNkb4
         b93WUwUXs7+Zx1h3rh6S7lHk2E3CCO3hB0lL1ix+HZJ0SKuKo9nHAhcc3+zVG0pLo+/v
         WLtg==
X-Gm-Message-State: AOJu0YzVkF/T6xPU8Creil/V2741D1MMcsAUlCDeGBKgR8GBg338WpoC
	yttxAn3xP47cvE2EDtujd5BKW6mPesRgd3o3v7r6wpM8hY/1n+ojnpLZ+rNqps77/wXlIBu4B/I
	WnpPUSLaaA8GomEtRzxhIzYVYrUEJg9S15mn4vUY=
X-Gm-Gg: ATEYQzzfYEPhzVdhu8+5RM4mW7dltHiYZifWBmQSVg16F1mfgVilduheY+pbc+RK1gh
	m8QkxUnafg0GkCcdcI1fvPnmn5f8owM5OMi62cLsGZxw5lgtwpKAI1cXq3+/TdnRCQOHZERdRqg
	YsO3bZ7wiNZy+d+063GFPsZgL5M3FX6ixMWSkRcMRPZI2QcnGGuNtWY0fqCkXiOcRZ4SoH3e6cQ
	HC5f2haFVNKtCBLYmbBNh6RrfRzD4+CijESzklL8XDSuXjwPTOUiG2+TIPU8oxGAxvVT8mAWtPB
	c4GWVVVBjKys+frVzYe/oY0O0K4Kcmu3ukcrBQDZnQ==
X-Received: by 2002:a05:6512:3c83:b0:5a0:ee11:8d94 with SMTP id
 2adb3069b0e04-5a29b973cb6mr529708e87.1.1774402196945; Tue, 24 Mar 2026
 18:29:56 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Shresth Maheshwari <maheshwarishresth@gmail.com>
Date: Wed, 25 Mar 2026 06:59:43 +0530
X-Gm-Features: AaiRm52fySv4mtGGq94Wgro96tqMq9GuDolMqsK3_chznpRWlFb64sy6KV7-Vks
Message-ID: <CAL72FQpYODvq4EMjvi_H7VzP3xhi3RKpixq9abMDwovax4C+jw@mail.gmail.com>
Subject: Question regarding possible approaches for COW memory dump
 optimization in CRIU
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Andrei,

My name is Shresth Maheshwari, a third-year ECE student at NIT
Hamirpur (India). I am currently studying the CRIU codebase while
preparing a GSoC proposal for the project =E2=80=9COptimize COW memory
dumping=E2=80=9D.

Over the past few days I have been exploring the memory dump pipeline
in mem.c to understand how CRIU determines which pages need to be
dumped. From reading the code, my current understanding is roughly:

=E2=80=A2 generate_vma_iovs() iterates over VMAs
=E2=80=A2 generate_iovs() scans pages within each VMA
=E2=80=A2 should_dump_page() checks pagemap entries to decide whether a pag=
e
should be dumped
=E2=80=A2 selected pages are inserted into the page_pipe and eventually
written to the checkpoint image

While experimenting with simple fork() programs and inspecting pagemap
entries, I observed that parent and child processes often share the
same physical page (same PFN) due to copy-on-write. It seems that
during the dump phase CRIU may dump these pages multiple times since
the algorithm primarily operates on virtual pages.

During restore, restore_priv_vma_content() appears to partially
reconstruct COW relationships by comparing page contents and
identifying identical pages.

Based on this observation, I was considering whether introducing
PFN-based deduplication during the dump phase might be feasible =E2=80=94 f=
or
example, detecting when multiple virtual pages refer to the same PFN
and avoiding dumping identical pages more than once.

However, I am unsure whether relying on PFNs would be safe in
practice. In particular I am wondering about potential issues such as
PFN stability during dumping (e.g., page migration), interactions with
file-backed mappings or shared memory, or whether CRIU intentionally
avoids PFN-based logic for correctness reasons.

I would greatly appreciate your thoughts on whether this direction
makes sense, or if there are other approaches that might be more
suitable for optimizing COW memory dumping.

If possible, I would also be grateful if you might be willing to
briefly review my GSoC proposal once I have a draft prepared.

Thank you very much for your time.

Best regards,

Shresth Maheshwari
