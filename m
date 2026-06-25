Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B772F8E91
	for <criu@lists.linux.dev>; Thu, 25 Jun 2026 03:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=74.125.82.178
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782359768; cv=none; b=YHeC4rd9EvsNxSRxOYYMBCmaSZJ96GsFVE40OrSvochtNrLwR0DI/1aQxF+b30BtgVqenv+lQvGV4uonV+lXzBMR+RF2SVrnyM7qwt86GLN4gxNvfAhtUNEzDNVap86RxAuldc93+8c/PSi9qWM/fmOsEpx7tpMpHIfXFPAFnNQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782359768; c=relaxed/simple;
	bh=i0aRAUFtI7aqAzKD4q0jr5L562kAcIUmoKjS1lDhZP8=;
	h=Message-ID:Date:MIME-Version:From:Subject:Cc:To:Content-Type; b=VTZ+heRLQ7/nJs4avFsCFNrTIT6SNJSzi67ax4RkcaOPwJX6K5Iju/6XJxnfLaqCdj1GUoxLuaO8DlPD2pxf9q9RUdEh1xJSvVTFexgPjda6wEu7pAy9zWvmRjkT3KDJimy23TVdoWzVWNHIKhkt1eVSuMmQlbMqWwCa4L20iDQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=eyNiBhOL; arc=none smtp.client-ip=74.125.82.178
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="eyNiBhOL"
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-30bf854d5feso4346334eec.0
        for <criu@lists.linux.dev>; Wed, 24 Jun 2026 20:56:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1782359766; x=1782964566; darn=lists.linux.dev;
        h=content-transfer-encoding:to:cc:subject:from:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to;
        bh=srhS5i90p9Ok5lxqwOHZkSzHn+Lf7VA0N+H4FT65HJA=;
        b=eyNiBhOLy0u9LeuzsUmMUSC7hWO/czKUaYiW95WugyqSKyKVYzV1pvxyXVpeDFvoU5
         FGYIyNdSF14FcHyD1uBGUhq9se8pB05XrHJi977rXc3gBB4XJ056ugyIWRHcK5rNw57+
         TFHA0iAiq3xAh/Ufp9hTbFH7dIgYk2Vd930o+YlTVuKSOWuHLpAhzSy4X5ZoGklbm2Wr
         sA9yTGwWCqzWYkf5o6cpScyL2BgeteWihxd50HaFTP0brqjQ4pZXBoF3AS0BBVrVSCb3
         +6/idRkldbDsF9n8ZW1AK0ZJBPiZSFA6W2dQck5liWz08lp6/hXOYE2+oRuv4uCaQxu/
         yh7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782359766; x=1782964566;
        h=content-transfer-encoding:to:cc:subject:from:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=srhS5i90p9Ok5lxqwOHZkSzHn+Lf7VA0N+H4FT65HJA=;
        b=YGClaS1Vz7KmGMv9dvGe6fV1g1CXJ/riu8RNsbSdcMZpJGTQ6TAr9BNTkht592uosQ
         itZ7A25RKvrwqS7218M/mxXK511wN6zWEqGQTcyhI4SWvu5RQphYd3sSFBtCp0ufVZid
         Vmy4loMU270/S62fRgTP9dp0X9cb1LKP0YZFMNY6sSdjm77EMUfZU533ZtSrRKqbjI3p
         k8ieLHI6oORvsNWXRRTKl4tFf2iCaSANS3x/8MRBKjT556Rpve5PLJji3dewE74p7GTA
         2eMUlq/ueSuMP3NmY8B2oLBu8OlAPJu4KeNrPYnk5fEc6X4QA/b0r/yoEJTvdiEJJzB1
         2HDA==
X-Forwarded-Encrypted: i=1; AHgh+Rof663YMaa1Rvf1/gBartKpuEH0S3TXjHyCljXnlPB/naeJ/dBu2WDZy6MysxM9znTZdfXn@lists.linux.dev
X-Gm-Message-State: AOJu0YwnGzMDsY1vJyJUj6/ipZOgYsm+cOpOvmEcskZ4CAVPSR4N9TIs
	rkpvMY7GE99UM/vvd9o1PWWFdD7O7wFaJsktPzA0lHmQLH37AxDL0i7ihOSrRiVDApY=
X-Gm-Gg: AfdE7cmo8xqOaRj9+2ftp0Cxcc4RAgelACCCG9DU1/8J3ivgYUfutMgqbZx4/5tcCfh
	D4LLNpS+laaOMVZqpueg0zjkwUEzVE/vXWeeaN8mK0yBeOjxBqIlQw6A/lOXwOXsNrxf7+8Bo0J
	gxItZwruaHU4rIT0SocDI5B3JLqRSOv2RGoMsq+ssXpkD92cMf4dbrkIWit3v7qGfqgi2m9XO3u
	yH/0G/v/KA+o1+Nhm/ik2i7nbqR1x8LVydVM8JdaAk5R/f0aWz3aZ2BQklkQ334sik+inOMXehB
	gXjSkvDUBFBALl4fWGvEXX18TBnLET0QGAb2rH92OINlPF8QNT0dgy91aJJVqVtzdEuW8OHC6UP
	dA0TUDrgI7738PxfVfTkkwuc40wHyWX9XE2i9BbfKBd2rrt6dgN+IUvWkLShv0PPDVHhcy7XzgJ
	sZrP31jv0aAOFOQMO8HmcvL0GH1w==
X-Received: by 2002:a05:7300:23cb:b0:2c5:b23e:48a6 with SMTP id 5a478bee46e88-30c84dfad18mr1166720eec.23.1782359765690;
        Wed, 24 Jun 2026 20:56:05 -0700 (PDT)
Received: from [192.168.0.142] ([49.207.145.141])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-30c7c52c664sm3867938eec.8.2026.06.24.20.56.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 24 Jun 2026 20:56:05 -0700 (PDT)
Message-ID: <7959ba0b-c39d-4cb3-8269-482d1d593257@gmail.com>
Date: Thu, 25 Jun 2026 09:25:58 +0530
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Kamalesh Babulal <kamalesh.babulal@gmail.com>
Subject: [ANNOUNCE/CFP] Linux Plumbers 2026 Containers and Checkpoint/Restore
 Microconference
Cc: =?UTF-8?Q?St=C3=A9phane_Graber?= <stgraber@stgraber.org>,
 Mike Rapoport <mike.rapoport@gmail.com>,
 Christian Brauner <christian@brauner.io>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Adrian Reber <adrian@lisas.de>,
 Kamalesh Babulal <kamalesh.babulal@oracle.com>
To: cgroups@vger.kernel.org, containers@lists.linux.dev, bpf@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-integrity@vger.kernel.org, criu@lists.linux.dev,
 lxc-devel@lists.linuxcontainers.org, fuse-devel@lists.linux.dev
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

We are pleased to announce the Call for Proposals for the Containers and
Checkpoint/Restore Microconference[0] at Linux Plumbers Conference 2026,
taking place in Prague, Czechia, from October 5 to 7, 2026.

This microconference will focus on current work and open problems in
containers, checkpoint/restore, kernel interfaces, and related userspace
tooling. We hope to bring together people working on container
runtimes, CRIU, init systems, distributions, orchestration systems, and
the kernel interfaces that make these pieces work together.

Topics of interest include, but are not limited to:

  - New VFS and syscall interfaces relevant to containers, including
    work around idmapped mounts

  - Closing remaining gaps between cgroup v1 and cgroup v2, and making
    migration easier

  - The growing role of eBPF in container runtimes, observability,
    policy enforcement, and checkpoint/restore

  - Mechanisms for mediating and intercepting increasingly complex
    system calls

  - Lowering the barriers to practical use of user namespaces

  - Attestation, measurement, and other approaches to establishing
    container integrity

  - Better resource-control interfaces and limits for containerized
    workloads

  - Keeping CRIU working smoothly on modern Linux distributions

  - Checkpoint/restore support for GPUs and similar accelerators

  - Restoring FUSE daemons and related userspace services

  - Handling restartable sequences correctly during checkpoint and
    restore

  - Support for newly added kernel features and interfaces

  - Shadow stack support on x86 and arm64

  - Support for madvise(MADV_GUARD_INSTALL) and mseal()

  - pidfd-based checkpoint/restore, including process-exit information

We are also interested in additional topics that may emerge as work
evolves over the coming months. Ongoing development work, operational
experience, unresolved kernel API questions, and cross-project
coordination topics are all welcome.

We encourage you to bring open questions, unresolved issues, or problems
that would benefit from input from others. In your proposal, please
include a short description of the topic, what you would like to
discuss, and what kind of feedback or collaboration would help move the
work forward.

Allocated time per session is expected to be between 15 and 30 minutes.

Please submit proposals through the LPC 2026 abstracts page by August 7:

        https://lpc.events/event/20/abstracts/

Linux Plumbers Conference 2026 will be a hybrid event. While in-person
presentation is preferred to help keep the sessions smooth and
interactive, remote presentation will also be available.

We are looking forward to your proposals and to seeing you in Prague.

[0] https://lpc.events/event/20/contributions/2332/

Thanks,
Containers & Checkpoint/Restart Microconference Team
