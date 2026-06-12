Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A75923ABA8
	for <criu@lists.linux.dev>; Fri, 12 Jun 2026 05:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.171
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781241674; cv=none; b=ANEAG+cPyKkYH38zMOEN7Q0fDFXd/ZHpP9xr7WPgbRjJqxMMjesa6oEsxjIlHtTgAoIzNTZ2H42+pAj2i5ZaRZWF60na1eJgUPBgN8MDghkEHEIcbPeeiATFEQdjguac5DfavpkLSyFP+4lXHtNDvHX9FVRfz0jSc0KBk1z1hls=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781241674; c=relaxed/simple;
	bh=brkPklqWf6OtnlM7Fhfpn3jMudOEzHsW5NiVmYpt/zE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=hGwamgeVpVDDRLJpdcOwAdF5MltvMMUiytiIOAx5lTxowMBgSL81aQFxnNUR9RR5hO0IAhRtEDjoLicbnWx3qcuBymMTDAor4JKpT2+X6rlWxj+eAXr8rCG+rFW2Re/+0M1EIeu/syzsIqizusErqHVd4TNc3QwqdzZkGJkDXpY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Z4Zh9sEK; arc=none smtp.client-ip=209.85.214.171
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Z4Zh9sEK"
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2c0b944f6edso6006705ad.2
        for <criu@lists.linux.dev>; Thu, 11 Jun 2026 22:21:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781241672; x=1781846472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=fueqLxC3CvasibEvKdAFq6pM9OD6ppv+TJpalrnlw1c=;
        b=Z4Zh9sEKK3JAdRfbV2rgyH7+G+Xl5+1zm3PnSqajBO/jj4lS1GMgZGEKbaXakUCDBU
         t3PUO7WsRzgWvlZ+YXLH7FgG8nb7tqf785b0x+ItoaOOcVPh59+vzKJAwcTmEZm2z8PL
         csTrFtFVoVmlbxtV0rEnwgHmP3Ztzk7HeUuMNHM15cFUwax59c0ZRNJUbIV0behynJZa
         SnxTjjZKvpiXmispCQ3Fm/QxhvD+xs7j3KRZZA0Su8iMimEre7PfD9Ppz6ESvQO5lxcU
         KN61sPRrOBbRXpqjgMdkgof14SOlR6ESQRViTsRetdTSwlZj58TGBDC69AhH/6mOFwTR
         zRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781241672; x=1781846472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=fueqLxC3CvasibEvKdAFq6pM9OD6ppv+TJpalrnlw1c=;
        b=DTvX0qrGv9wGJcXLJZdFEEOkaYA+c0JxGJZun1hIlBmzDD/odV3qt4VKjeCv0qAkzs
         RNENb5cFpC9as8gtkCIMZCBrQ1x1cl50txd045KJ5Y1/Z0H4ra3JImWOkc/XbADoR0TC
         HxxpWdEk2Thm0QZ45tqVCG16W8RL/tSZxAvgg8iT8odpNymQ1jYFtq/k4sHW8RnNe+53
         GDDzWC7mhHvbEEyk/OCoQQyGR2ZbgIBACTEexOBw/e9TGR6O5cBDlZ8nNQ65ff+OWgU6
         O+iNfiL4UfU1EVYKgFRQkuZHsfaJBie2EgqxMCn+aAfRqIoZf2ufjezhnkK3IhCHQgvy
         WDFQ==
X-Gm-Message-State: AOJu0YxS/K59B0zgL1pLESL50x9sGa7ABVLlciqukFsJ5iUfSk3Z6v5k
	tSzWmdrlg0XC4W+qFg7UssNl6zSUReyCe2MSBBGoJK3rhnMJX3bxwLEokf70wX06
X-Gm-Gg: Acq92OE8rb5sAX8Bw5EVqeBXHClc8nJ+cxrumVfPz8tzJjxO1w7fVUJ60ULnWpALB42
	luhQYnyCyuiW2g9Y/rnNzEATzE8vmOxYTAtc5Zn2SzeXLeXhesSZF/zAoLbgJjlAfFuHSQjCEUC
	Fl0OC4u7xyiJNUX4TtZnC9JVBGbqD56rpCTQ+Pwb+IAgX1x3nh5iew7KDXgDLa448CoLCACJq3D
	h8541Z4XlQyxSmpQnVQP+Pl9ibkKyI6mG6n8CL+qRvrKH1x9jRy5zjfeOcGMoteJiXRBGddAiQL
	9qFp//MEuuvVtaGbCPRCF+7eAneDDx/5TvKYDlBhl1Gf85b0nUG+n1pBfwlfWfAElRGXds0zmG6
	supP3IG2T87bcbFI9OSe0MlEpol3t6pMvB3TnZsp0mZ74BdELUIWbszpWLJXBfbI2BoAFQdZVyt
	pg5/UvZa+PlbzC/aDJ/eRooyr1R2yjFqKGEA==
X-Received: by 2002:a17:903:2f90:b0:2bd:5ab:af95 with SMTP id d9443c01a7336-2c40d946b2fmr18075155ad.0.1781241672246;
        Thu, 11 Jun 2026 22:21:12 -0700 (PDT)
Received: from Modern-15.. ([2401:4900:b51c:2e4:5ec3:f3a8:ce73:9507])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2c42f7c5dd0sm8935165ad.20.2026.06.11.22.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 11 Jun 2026 22:21:11 -0700 (PDT)
From: Mathura_Kumar <academic1mathura@gmail.com>
To: criu@lists.linux.dev
Cc: academic1mathura@gmail.com,
	avagin@gmail.com
Subject: [PATCH v3 0/4] Add two new system call mq_recvmmsg() and mq_sendmmsg() to posix ipc mqueue
Date: Fri, 12 Jun 2026 10:50:39 +0530
Message-ID: <20260612052044.8856-1-academic1mathura@gmail.com>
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
 arch/arm64/tools/syscall_32.tbl               |   2 +
 arch/m68k/kernel/syscalls/syscall.tbl         |   2 +
 arch/microblaze/kernel/syscalls/syscall.tbl   |   2 +
 arch/mips/kernel/syscalls/syscall_n32.tbl     |   2 +
 arch/mips/kernel/syscalls/syscall_n64.tbl     |   3 +
 arch/mips/kernel/syscalls/syscall_o32.tbl     |   2 +
 arch/parisc/kernel/syscalls/syscall.tbl       |   2 +
 arch/powerpc/kernel/syscalls/syscall.tbl      |   2 +
 arch/s390/kernel/syscalls/syscall.tbl         |   2 +
 arch/sh/kernel/syscalls/syscall.tbl           |   2 +
 arch/sparc/kernel/syscalls/syscall.tbl        |   2 +
 arch/x86/entry/syscalls/syscall_32.tbl        |   2 +
 arch/x86/entry/syscalls/syscall_64.tbl        |   3 +-
 arch/xtensa/kernel/syscalls/syscall.tbl       |   2 +
 include/linux/compat.h                        |   9 +-
 include/linux/syscalls.h                      |   8 +
 include/uapi/asm-generic/unistd.h             |   9 +-
 include/uapi/linux/mqueue.h                   |  27 +-
 ipc/mqueue.c                                  | 506 +++++++++++++++++-
 ipc/msg.c                                     |   2 +-
 ipc/msgutil.c                                 |  51 +-
 ipc/util.h                                    |   3 +-
 kernel/sys_ni.c                               |   6 +
 tools/include/uapi/asm-generic/unistd.h       |   8 +-
 .../arch/alpha/entry/syscalls/syscall.tbl     |   4 +
 .../perf/arch/arm/entry/syscalls/syscall.tbl  |   3 +
 .../arch/arm64/entry/syscalls/syscall_32.tbl  |   3 +
 .../arch/mips/entry/syscalls/syscall_n64.tbl  |   3 +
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
 tools/testing/selftests/ipc/mq_recvmmsg.c     | 391 ++++++++++++++
 tools/testing/selftests/ipc/mq_sendmmsg.c     | 360 +++++++++++++
 45 files changed, 1758 insertions(+), 66 deletions(-)
 create mode 100644 Documentation/userspace-api/mq_recvmmsg.rst
 create mode 100644 Documentation/userspace-api/mq_sendmmsg.rst
 create mode 100644 tools/testing/selftests/ipc/mq_recvmmsg.c
 create mode 100644 tools/testing/selftests/ipc/mq_sendmmsg.c

-- 
2.43.0

