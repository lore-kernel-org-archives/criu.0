Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F082676DE
	for <criu@lists.linux.dev>; Mon,  6 Oct 2025 13:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.128.42
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1759757004; cv=none; b=No9nxfrwIvln3+2hgM3mxQba2Dvy2srnMzHTTbBnT5A5gUR2X504g151uuqlalO8sJ8vPGlx1kxvC9Iy+5mSgxQswbIDmeMxPmMwgDRclgsQpqQdFkxAwBQA/eVvA2LUlUDKMxLNrGj+FsUrZA9PeudFyt7A/2Fc+lEMuNyLiHc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1759757004; c=relaxed/simple;
	bh=DRzpr/4NQZS45Krr+k3yTuIvW7eBP45DSSgFvwWA63w=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=RDy4meWdgekv/CV4GazW7RtThqrn4Kydz2wZ4FKNIYkuPwaGIOynAkna1CqTbQpo/EHUGx1uqK50AUr9UUZjdsGBv6HgUVwVPTRHQ2RP7Aj0NL3sBglN8uOUHusFXVbAIrUey8JJA2z25/gz5bxtR2QVCyhwjz3kNta0Z539xtg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=lLgD/XlD; arc=none smtp.client-ip=209.85.128.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="lLgD/XlD"
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-46e4ad36541so54409995e9.0
        for <criu@lists.linux.dev>; Mon, 06 Oct 2025 06:23:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1759757001; x=1760361801; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=DRzpr/4NQZS45Krr+k3yTuIvW7eBP45DSSgFvwWA63w=;
        b=lLgD/XlDmmaqvAOs1nsWcczix4PBBzSx3VaMAwJ/2q8+/rx/SSlChLK0Ysc6rUdz0D
         Pb4plwbffW+J3bCt/TGkYj+6efoLOCWyT4v1hF3JXHXxD3/ET1/lqG7zH9OnyG3BAK4U
         Z9KNiwQEYTZ9YX9jmQAgIGWpyL0U2T27YHmbnDKBQ+O4hea23IaXXBfGLJ6Pu+JKWqOW
         Drw+JJvuK4HPd+Mz1HFQ2hZc0rhoTTIE83zB1DXFE6j3VPpbWV6x4fB7iD0PzogTYHZZ
         TqLmAtG+qs5RvR3BInxt9qP5kiLuI7WlX5XJK7eJie+5pWTiAAbpAR/eNkYqeH8wVFc9
         J2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1759757001; x=1760361801;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=DRzpr/4NQZS45Krr+k3yTuIvW7eBP45DSSgFvwWA63w=;
        b=MnwWcEqeF2aXqS15x4D8PiwnO3Th6UGcS+HPBu8sUCVuoB5PuPPm7gNX1oQg5iT6Sy
         NwscWRKYcemGYzGKimb9wyaZNR2E/vqhE+kCFWPtFYBYyTuDDIqinHb1DEBH1RwRob1u
         meAOLwsk78FRzlmZqf4CUiMEbC8wgrVqIFsXuS5C6y45x0ZIN6vBrQJYVE1ki5ORK0Tc
         inCy8XTIMD6FE6GRiN075/phUf0ZW1mUfjly3eCoetiN+dyaT459uzDvsclxVU6KFR4m
         HnukbeuMWpcWMLAn2g/I5xkC4yAidU/RMN1KWsw/yzcLWNFRqRnFEqJVj196lVQ0OjL+
         tKYg==
X-Gm-Message-State: AOJu0Yz5YG5J/jHTRFNwcUH5TXFmqXyL2QYjSAhkAUS+El6kqH3Pzwm1
	BBrmb0T4SgCwOr947MuES/zKF4nX8gCy20+uXea2s/091uPk/bnngsCTXxSrp7vWHPlMPnKvzTN
	zxjvPDrhaxFa/WDPm0zw9McosPxr6bjZdJrWmoeM=
X-Gm-Gg: ASbGncvcPry6nwp4YeIMjqUkfe4vau2129g7P+++f8ZO7HsxA2n9JA4aBHZ+iuzEW6v
	jmN/ZG6ArmkE05ChsJVexlyUOkLjM7g0SMmQdqZRzE6sACkMW4sNbvGxYqjeeR+3Mz+etAnU41d
	6g/qMyZC7oIeCXOCp33tEKZDcX/PXsOI2DlRe5NbZsu6xlO9WLTAQW2hgJ0dfjLlOs5jclZ9T8f
	vh6dMCAjob1qDLsm0xYS347iT/1th2zl8doHl5xMg==
X-Google-Smtp-Source: AGHT+IE9q/TSmARkq+tlxLg6hyl66wlo344TtLgHlKT0nCIWnPADrJwinu6XwXxQMfS03lR9xT7iR9MMnE3BPN7z6jM=
X-Received: by 2002:a05:6000:4285:b0:3da:d015:bf84 with SMTP id
 ffacd0b85a97d-42567153299mr8485815f8f.25.1759757000795; Mon, 06 Oct 2025
 06:23:20 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Igor Svilenkov Bozic <svilenkov@gmail.com>
Date: Mon, 6 Oct 2025 15:23:09 +0200
X-Gm-Features: AS18NWCmEQz1vGzU1UmHRPJCUiWM0r_mmfilZAsFs6d-tS8OPvj8KCAu-rPs5yo
Message-ID: <CANRhiBoDQMrrNx0NrQoeG3O7yZ0K8S_dmmeUMppcQMwgw-_GdQ@mail.gmail.com>
Subject: [GSoC] CRIU/Arm64 Guarded Control Stack (GCS) project presentation
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone,

As part of Google Summer of Code 2025, I've been working on integrating
Guarded Control Stack (GCS) support for arm64 into CRIU.
The project focused on adapting CRIU's checkpoint/restore mechanisms to
be able to handle GCS-enabled processes on arm64. I'd like to share what
we've accomplished so far across the kernel, compel, and restore stages,
and the challenges faced in doing so.

Join with Google Meet:
CRIU/GSoC: arm64 GCS project
Tuesday, October 14 =C2=B7 6:30 =E2=80=94 7:30pm
Time zone: Europe/Berlin
Video call link: https://meet.google.com/eqo-haco-dpe
