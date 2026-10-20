Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1792522082;
	b=Go2xD1rhfo5xhY/hM4SlMZBLwD2GZ0Q6a68CPSxAluP3HAfmiJUgDuV7X3HqbABCmATR
	 1k3VPvAErXpqovin+IvOayAdxwCOBz2gq1cDKa6aiMgtLbudTFA7sM27FPzJhvUDDpwfi
	 dxMvkHCTm4i0KJoHOMtamEy+svAiVd/KjZ6h3K/OvpbUIZb5lHwYL5FSjM+4Kf6BtCvbM
	 7oCFWm73hqEsbcJCWQSf79RdIKJqDYMgze/bNAORkizpLfnl6KF5U8EYZZf4OCWQlaTzw
	 wBC44tD4Rzrk9pgMkn/rsNa3yBCmPUdcetDmOyGpjw2mJvEwH57Ct3avV8nWfoBMkJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1792522082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=r8z4tt2c+SMoYUnxTy4Dk8JOzsbKJCpy5GBYbRi6s/I=;
	b=JNOxhgcawqmW3c/Tttt5GMgsj13jLys6JZqyUJbUHao98iwvsQYnEOwd5lYyeYisLlPx
	 fEHnm327IOnjmMnO3spoNur0lj5h3Psw0SgYzq/qPtU0pNiH7HQefw4Ik2lmtS2+qRDEc
	 sYRGSTz2ZmQEqYCpe+aZqomofIcz/QFhn3ar+rKzZfXIDiz/B4TpxgLu6mLmCxPgh0YAC
	 behL3Fjog0CzmZ/GxQwzBICYj2fU4UY+Ogox9QvcoyQE3l2u6GpoET4rGvhdqKo0nxl/h
	 wabhvL64o+nrZP9BmCTdENrbXcIpprljCYT25tDE/GZi8IbTj5e+rWlv9Y5YTOvPlMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20251104 header.b=gBkwt27g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B67606A31C
	for <criu@lists.linux.dev>; Tue, 20 Oct 2026 18:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B67606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20251104 header.b=gBkwt27g
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-82109f51565so1497966a34.2
        for <criu@lists.linux.dev>; Tue, 20 Oct 2026 11:48:01 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1792522081; cv=none;
        d=google.com; s=arc-20260327;
        b=COy2gzvLqlrUHcHQsAkmFBCX53JT/3WwhWH1nwc0XJCjw8UxNzir7uzpXw3Ul3iSLC
         QLhiGhQMCqjSWeNgoSdMRH+AC106sDNIdr/ng1efNxVkska5VboBIwZ/ziRSzPLfq1xi
         MvrN+0CgSptQLuyRx1i7waGf4ygq7DUnh9h0PD08FyMVmBMLZ2nVkB05GwwvgiLQm+E/
         M3h39zJ9PJk/hzrq4N7osZGJUsTFbLbpy5ot0YsXtUTOvtuJBkYner5/urC+XP1Oj5kl
         imq41Ne7FJzI48BLIoO0WynpnL3Wwcfwb2Bvedg/893MK1SRyFAIObOCItolgK/xpQNr
         92/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=r8z4tt2c+SMoYUnxTy4Dk8JOzsbKJCpy5GBYbRi6s/I=;
        fh=7ikekvsLWv0ypxjxODngFW0noBKPHONXSym+5upCKss=;
        b=Il606aKUCiMK7CrlPKbfiFFDSix/3NI8JI85TgSSoC1N6t+QRBUlfCLdMUnhJ46TyI
         /7ld5YRvJ63j5GxEB0Zp5fHp6fPERpY3EwSacl8YSzSlE1qWqfEoF/TJitr3v/bmFcWR
         Xra1ICirNZKdGvhmcMVFDc4SqlJQ1j9WKrCx2bCIiZ8f62dkE199YtYJj2M6rqkU+/sk
         CeZtMptNCHHI+j/XSVaeqM8VB6OUt8wKUtj+BJWt/sAwa+khD66MhMRD7yKQ2hB7ApJD
         TeM0MZVyPiJlRBIffRpvw0FI2TMopefzjby7lscctNUY6brePv76Mru8PyCLe6Vy2mDn
         HXlA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1792522081; x=1793126881; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r8z4tt2c+SMoYUnxTy4Dk8JOzsbKJCpy5GBYbRi6s/I=;
        b=gBkwt27g+gg4/TOEUnh8n8kbIjhl7DTeMPP2CLOATDPnMfxW/lXIK44a4ecEl7fhHW
         MWWzopd5BXsxolZuEMUSysmeWhl1AxzP6gLnPCGaeIeaRGjX7+IwxYwoZEC0jbJXREOG
         dFFKf+EJcrx1k9dRDcRPb9Gch/DKjvh287XeSkjwxvIjqPBLIlOdzkrh8c9DhILU0LaT
         aBPaOC8jNQ7PrcHokBXQVELjukzzvd7Iiy3t8kyMnNAmgdOaqgTUO8EWQw8T5GC93loH
         f/ndL8jUD60BV1Hr+5Aiw9XafY+aqAig3HPaniOSo31ExnLDrVwzpSwU9dSeSHBR/QF+
         42dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1792522081; x=1793126881;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8z4tt2c+SMoYUnxTy4Dk8JOzsbKJCpy5GBYbRi6s/I=;
        b=A0yvi7nbn4/jHAMXiWz56dpQrS2alGsraFKFi6CsLBpwiCKnWCT3XLEtxbj+ex7H9Z
         G0AtDrdvUYi3HuO+IBWZZl9GtExd+EILy3CBGzidkOuso4+kC7LQtOoMRMh/lq91fvJb
         9dMhJ8YuRbHzmmtjn0Og+kFnq6lpn9sqQY7yOQzfIlQNLippQz7pvwmWqVhEcrSdkT0L
         jo/VhFx3YwzOBnXHKpWFZxUSwwM1GsxUeVoMwDPPhN3MOud/BvKohxPTdKC4jxH0R5z6
         kOJFka/bfFPiAabGmwBBBeNjgGKI90i6H6/BAut0Pu7I4+U5MKJYgwA3vRNi5xYv2Juq
         pFYQ==
X-Gm-Message-State: AFq9FYJ89fse1x5cw7emH0yO0OwUY0fMdzxUHj02TBTr1Wx0w6VyXX8U
	+pDQNg3PZ2bWVBWTtgwrBtRph7/8NtCRXTBokcJkfIavs5vtX1gyRrUZeD1CPkFDe1/MehZVfRl
	yzBkG9qyMWyo/keWAT+uh91iN713XXreh20A+
X-Gm-Gg: AYBFou3X8FTKUK8dxWh2KdkA4OHM2/4/FsSxBE7E649NDqdbD4ldUp4WbHm+YmGnOJW
	s1DRGIJXKPOnogOQctWBW1lqj/vDuKnWk66DW8wt315uVW44Hc527B8fRVOb0SwUiWdlLp96th0
	sgoBJuLiaP1lt/eUxcpSx3kgvoKqwz6+22p4vL8yPpoaQ/QyN6bgktL04+bu4ExpySCOsDvrksQ
	epXFw6aPL5RzBCCkRgz/9OuNR4B2taWqvive0rLOTEYCEPIpzn/XdUHpFhYtRp18YVcTg54pNy5
	Xf8W0TU/QKWHaKXTSub5AB7ra4yas+o9BCiv9sCgUOStY+bqVPJkYQ==
X-Received: by 2002:a05:6830:83b4:b0:81f:acdd:bd05 with SMTP id
 46e09a7af769-84500f547bamr11664528a34.21.1792522080925; Tue, 20 Oct 2026
 11:48:00 -0700 (PDT)
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Post: <mailto:criu@lists.linux.dev>
List-Help: <mailto:criu+help@lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:criu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 20 Oct 2026 11:47:49 -0700
X-Gm-Features: AclHuK-xBDI1uujEMP-MSYzrlmTbhAr0PVDBurS8o2joPi96Hlck_L-_ixxrC_4
Message-ID: <CANaxB-yXnZV+cwmYtzdMcRiujNzG_fNGsD=diSsj+_AdSWi7ag@mail.gmail.com>
Subject: [ANNOUNCE] CRIU v4.3
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello everyone,

We are pleased to announce the release of CRIU v4.3!

It has been about a year since our previous major release, v4.2, and
this cycle brings nearly 600 commits from 50 contributors across the
community and industry -- including major feature contributions from
Google, NVIDIA, AMD, Red Hat, Virtuozzo, and Igalia.

Highlights in v4.3
------------------

* Memory Compression and High-Speed I/O:
  - LZ4 Memory Compression: Support for LZ4 memory page and block
    compression with multi-threaded decompression.
  - Linux Native AIO and Direct I/O: Support for restoring
    VMA pages using Linux native AIO in the PIE restorer, batched
    shared memory reads, and a new --image-io-mode=direct option to
    support O_DIRECT reads and writes for page images.
  - Parallel Shared Memory and memfd Restore:
    Parallelized restoration of memfd and anonymous shared memory
    contents via an asynchronous worker daemon.

* Faster Task Interception and Synchronization:
  - Optimized task interception in Compel to stop tasks without
    relying on hardware breakpoints.
  - Parallelized task stopping in attach_to_tasks and catch_tasks
    during restore, and switched restorer thread synchronization to
    atomic operations.

* GPU Plugins:
  - AMDGPU: Added checkpoint and restore support for DRM buffer
    objects and DMA-BUF file descriptors (contributed by AMD and
    Igalia), along with extensive plugin reliability and memory
    management improvements.
  - CUDA: Added a CUDA Driver API checkpoint backend and support for
    GPU device mapping on restore.

* Architecture and Kernel Features:
  - AArch64 Guarded Control Stack (GCS): Full checkpoint and restore
    support for ARM64 hardware shadow stacks (GCS).
  - Sandboxed binfmt_misc: Support for Linux kernel binfmt_misc
    sandboxing.

* Streaming, Networking, and Filesystems:
  - RPC Image Streaming: Support for image streaming (--stream) over RPC
    and incremental streamed dumps with --prev-images-dir.
  - Sockets and Credentials: Support for dumping and restoring ucred
    for Unix and Netlink sockets, inet socket UIDs, and a
    new UPDATE_INETSK hook for rewriting socket addresses during
    restore.
  - RPC / libcriu: Exposed page-server TLS options, --stream,
    --lazy-pages, and cgroup options in libcriu.

* Documentation and Security:
  - Major overhaul and export of the "Under the Hood" architecture
    documentation, plus new guides on CRIU image security and
    workload security considerations.

Links
-----
  Release Notes & Full Changelog:
    https://criu.org/Download/criu/4.3

  GitHub Release:
    https://github.com/checkpoint-restore/criu/releases/tag/v4.3

A huge thank you to everyone who contributed code, reviewed patches,
reported issues, and improved documentation and CI during this
release cycle!

--
Andrei
