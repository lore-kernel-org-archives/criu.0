Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E8F238150
	for <criu@lists.linux.dev>; Sat, 20 Jun 2026 23:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.182
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781996983; cv=none; b=SuZRWASEzFMBxnGqqiD0Yv+eS54gZ9hW7UtAOzYFo/j5ZwBlJKn00oNaXZpr12o9WNRwqIV2Cm8rja4Ax66UXcU9wOMip8Y8RFXjVh1vnb7DSgpvnRpbwrdXkONpsLhFMHnzxzUaE12D+PUpHkBzmOSJwPEe0g/N2kNZ1I5Gox8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781996983; c=relaxed/simple;
	bh=graKAEGuIW+jviXSpJ7yLmygoYEjwwNTNNfvF1iYIZo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=SJ4Ar7EKluiv2T1BvotQt73A0Dws7I6N7vbgknD3dQT9VPI+G8o1o8sfEcmg5tb18IhNtvg1K1GZv4YrVO67nvQU5kN527NeQG/EFlCdmzqyVcOvVh/N9w+fXqwhosudd5cudUbw1PUEmB8P0+jnZvCdAfdzGPDeiA2GAtObUPk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=OSfkfNk8; arc=none smtp.client-ip=209.85.210.182
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="OSfkfNk8"
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8453b56ab74so1640046b3a.3
        for <criu@lists.linux.dev>; Sat, 20 Jun 2026 16:09:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781996981; x=1782601781; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=L+g2fuETiczDxB3EUq6W8WmYBJwV5GSkuP76doubtR4=;
        b=OSfkfNk8ikVOrl3RnCfziQ1LwOQo12Ekq+W66Cpvq2Hf6eZ2eiIgosFKzB+wFdhjIS
         oMMCdFkbRxLvljUyOo/9k0O/5hwi1lzsgkivJ6th0Kc5JWJVp2iwSCvjWtJpGbTQYf/j
         cxum9QV44vSrm/hropnKBZ6RREDsQxE4SdaJULqrtpd7xA8lfzd8RT67oHERFLziU4PT
         LFakIPOtGEzeReDo2AS6MYH78mzbtPEGoLH7jwE2Hq+yX4R+R8Z2TIMjxEeMDUWk//C9
         zQxkTm9bqW/XvCZlErQ5vc6Xb+oa9/+MG/46KajfDOQRiTfGYbjkCTQRNeX85O5x1h05
         O3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781996981; x=1782601781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=L+g2fuETiczDxB3EUq6W8WmYBJwV5GSkuP76doubtR4=;
        b=Lys24ffK5To84gWqkGcgSf7AscT3KaNVo/oURn5MBzaLNujzP1vmlpnpE7gsOb1yWv
         xIXUJF1KW6/mCn1+EELe9ysN1rPlmu6xdl8YfJVibg009YEr71HEe8uJN6L2SpJWcjcj
         +Zlzdwt5DJj21oxRuk+jml/ol/KHcPhVYOA61KXe4XEU9u8ITtL1NHJXmp/rsiSz4q/d
         tdzUSbgnM4mJhavTMKzhK9Bn3Gk+VhVHzhPaQqN/183WwrHQ7uhe8UJBzlMA82jZjGwU
         PEd6QJsm7+xlrjVn2vpeicd6ZWgJ5lh87ExUK0d19k1gCvTINxg7SWghgPvmfz+nzSYi
         v0/Q==
X-Gm-Message-State: AOJu0Yzy2HGCxDlI5H+5mHTzzOlKXrESY6Vka6CEYcIW/Z0pVSE7C229
	VS0wCkCa/WKJ7NBHn53d6eWJRarHuheAG9UG3XEvRP7K1Q2IX8DoGBpFIUIUneGN
X-Gm-Gg: AfdE7cm3cWo54Fcc9cXuPy5texRN/oMJCuYtSL7h71BG3cGCFjRcyGPTf8N+0U65Qhh
	s0cW2KoYI55FPZCAVQB/MBozz/DJzp2Dwb7L2m3ilTF6RE1VPVpF8dSrAExJoGQ+sCfXZfqiY/g
	fkyshar6+Jvi5C4dUc2mPuJywQc0yZ8wICh+e1+KrQIbfXT1dJ3a/nbFZzhm4auoQMpvWlvdYbX
	h7lnZu8J0xHusqrBt5qePR5dJo7ntru3e45usDk1L9SxV8yTmDKtfyum924w+6s07sTfUXY/utg
	aso5C7zND/QJEJhT08lnmCQH8e+z3i+XUQvrLA+oRrkrIHhTfOvMLc9Ss2MWIupttD3jTVhZlVY
	tLCpafz5qOlijF7jH87mcv7pg+nyQ4aprrjEsA5X9jId+D3r0vOavreWNiBW66SrEwAXItXHbNX
	XKJkQQnKHRTKEehAiVLfq8
X-Received: by 2002:a05:6a00:2392:b0:845:4f6b:a42e with SMTP id d2e1a72fcca58-845561565abmr8480861b3a.32.1781996981329;
        Sat, 20 Jun 2026 16:09:41 -0700 (PDT)
Received: from Modern-15.. ([2401:4900:3c92:303:ed:9072:ba03:263d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-84564ea7e22sm3648584b3a.42.2026.06.20.16.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 20 Jun 2026 16:09:40 -0700 (PDT)
From: Mathura_Kumar <academic1mathura@gmail.com>
To: criu@lists.linux.dev
Cc: academic1mathura@gmail.com,
	avagin@gmail.com,
	ptikhomirov@virtuozzo.com
Subject: [PATCH RESEND v3 0/4] Add two new system call mq_recvmmsg() and mq_sendmmsg() to posix ipc mqueue
Date: Sun, 21 Jun 2026 04:39:07 +0530
Message-ID: <20260620230913.390133-1-academic1mathura@gmail.com>
X-Mailer: git-send-email 2.43.0
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit


Patch series overview:

  1. Add New system call mq_recvmmsg(), mq_sendmmsg() and handler implementation.
  2. Add system call number in all most common architectures.
  3. Add entries in performance tools.
  4. Prepared Documentation and test.


change since v2:
 - iovec is introduced for arguments.
 - since v2 does not contain batch operation and I introduced batch support now
    in recv or peek, due to that I added one more system call to support 
    batch during send as well otherwise i don't see any benefites of having
    batching in consumer side only.

 - the underlying tree structure used to store messages is augmented by introducing
   two additional fields on each node. This enables logarithmic-time complexity for
   peek operations and improves the efficiency of other tree traversals.

 - some flaws in compat entry path fixed
 - arguments mismatch in asmlinkages fixed
 - copy_msg helper updated to be more safe for len arguments

 - styles and formating improved
 - test updated
 - documentation is updated appropriately.
 - v2 Link: https://lore.kernel.org/linux-arch/20260320052340.6696-1-academic1mathura@gmail.com/T/#t


  Thanks for reviewing.


Mathura_Kumar (4):
  IPC: Added two new system call mq_recvmmsg() and mq_sendmmsg()
  IPC: Added system call entry in all of most common architectures
  IPC: Added system call entry in performance tool
  Test: Added self-testing and documentation

 Documentation/userspace-api/index.rst         |   2 +
 Documentation/userspace-api/mq_recvmmsg.rst   | 205 +++++++
 Documentation/userspace-api/mq_sendmmsg.rst   | 168 ++++++
 arch/alpha/kernel/syscalls/syscall.tbl        |   2 +
 arch/arm/tools/syscall.tbl                    |   2 +
 arch/arm64/tools/syscall_32.tbl               |   3 +
 arch/m68k/kernel/syscalls/syscall.tbl         |   2 +
 arch/microblaze/kernel/syscalls/syscall.tbl   |   2 +
 arch/mips/kernel/syscalls/syscall_n32.tbl     |   2 +
 arch/mips/kernel/syscalls/syscall_n64.tbl     |   3 +
 arch/mips/kernel/syscalls/syscall_o32.tbl     |   2 +
 arch/parisc/kernel/syscalls/syscall.tbl       |   2 +
 arch/powerpc/kernel/syscalls/syscall.tbl      |   2 +
 arch/s390/kernel/syscalls/syscall.tbl         |   3 +
 arch/sh/kernel/syscalls/syscall.tbl           |   2 +
 arch/sparc/kernel/syscalls/syscall.tbl        |   3 +
 arch/x86/entry/syscalls/syscall_32.tbl        |   2 +
 arch/x86/entry/syscalls/syscall_64.tbl        |   3 +-
 arch/xtensa/kernel/syscalls/syscall.tbl       |   2 +
 include/linux/compat.h                        |  12 +-
 include/linux/syscalls.h                      |  10 +
 include/uapi/asm-generic/unistd.h             |   9 +-
 include/uapi/linux/mqueue.h                   |  27 +-
 ipc/mqueue.c                                  | 564 +++++++++++++++++-
 ipc/msg.c                                     |   2 +-
 ipc/msgutil.c                                 |  45 +-
 ipc/util.h                                    |   3 +-
 kernel/sys_ni.c                               |   6 +
 scripts/syscall.tbl                           |   2 +
 tools/include/uapi/asm-generic/unistd.h       |   8 +-
 .../arch/alpha/entry/syscalls/syscall.tbl     |   4 +
 .../perf/arch/arm/entry/syscalls/syscall.tbl  |   3 +
 .../arch/arm64/entry/syscalls/syscall_32.tbl  |   3 +
 .../arch/mips/entry/syscalls/syscall_n64.tbl  |   2 +
 .../arch/parisc/entry/syscalls/syscall.tbl    |   3 +
 .../arch/powerpc/entry/syscalls/syscall.tbl   |   3 +
 .../perf/arch/s390/entry/syscalls/syscall.tbl |   2 +
 tools/perf/arch/sh/entry/syscalls/syscall.tbl |   2 +
 .../arch/sparc/entry/syscalls/syscall.tbl     |   2 +
 .../arch/x86/entry/syscalls/syscall_32.tbl    |   2 +
 .../arch/x86/entry/syscalls/syscall_64.tbl    |   2 +
 .../arch/xtensa/entry/syscalls/syscall.tbl    |   2 +
 tools/scripts/syscall.tbl                     |   2 +
 tools/testing/selftests/ipc/Makefile          |   2 +-
 tools/testing/selftests/ipc/mq_recvmmsg.c     | 391 ++++++++++++
 tools/testing/selftests/ipc/mq_sendmmsg.c     | 360 +++++++++++
 46 files changed, 1818 insertions(+), 67 deletions(-)
 create mode 100644 Documentation/userspace-api/mq_recvmmsg.rst
 create mode 100644 Documentation/userspace-api/mq_sendmmsg.rst
 create mode 100644 tools/testing/selftests/ipc/mq_recvmmsg.c
 create mode 100644 tools/testing/selftests/ipc/mq_sendmmsg.c

-- 
2.43.0

