Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53977238150
	for <criu@lists.linux.dev>; Sat, 20 Jun 2026 23:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.178
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781997000; cv=none; b=oV+VT6EfgNn6dyqT4U176+Xw54kd+stfuE1/36wFzrzACx/Mkio0j8Uzlvj0LI/ov96OM5bDctsOebcNHu1PtDm8RdlrxYCmMt6p8QH1iLftDOxNH8NvRP7xFv1yn4HQDPPThW9y+RdGCZzPN2+YGS8ys/SdUJuKJmwXw2ojMYk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781997000; c=relaxed/simple;
	bh=GAbsYBRKe794Symj/AX7PF8pE4jz1Gmg31O5WvlukPo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ck2SsZS9SM6WWgrw/vtsGs3qrMtfTVLqY4HQN9Wtp+um+G3qOXkVnq+6kjDV2ZT4BnJ3ig54p1r0+lTeQEWUa8aerCsdhSUHqsX5/HCZvH9bpI6h2Ny/fQDjLzjV92J/Ev7Zv7SK41EeCU2OKy+kJAhVNUZYhBWTnWMi6jQVO9g=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=gs41L8CP; arc=none smtp.client-ip=209.85.210.178
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="gs41L8CP"
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-845369f60faso1851989b3a.3
        for <criu@lists.linux.dev>; Sat, 20 Jun 2026 16:09:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781996998; x=1782601798; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=e5blk8Hzy8uTbk6y3qitD4dzboe8z80NTSgEtlbzjfU=;
        b=gs41L8CPElTeLYrnU0tO1D2NWyfhdBOFA0WpBiO6tVA1lm2lRiTNI7Bv9rUZNxdl/a
         Jg7wuMV/qKRXJo5IvyY1QIQyH1HGSGoAIOWRWoAMDJaJfNdIwC8Aq/ryu8ZIIsfaQ2uv
         wii4iLTksZJQQkxmhhZE4ImU8fElyDfqTAoRxAikk+WhUgBbwkrlxwXqrGCqCfFzCrOb
         ov0gF46AYjCDBPkHRYVK7IYodwkKLAqB5PSCNHEye0zerroDbI1QgycOO+RBfF9UM/hW
         lI8pP5OSpKQSJm7760luEl2Uj5/8dnWJL/eNF8aENN6C7xtHMskLA+frNgNYyBJU9RQJ
         jYNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781996998; x=1782601798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=e5blk8Hzy8uTbk6y3qitD4dzboe8z80NTSgEtlbzjfU=;
        b=mh95IlZohIRYYBEhJsRRCNK1myx8N9BXqDIX6DnA129C+71I5KrN0KZPhOZ9MaTdU/
         Ej9NBY7MnZJ1eVJhbrf3M7AGHqT4RbBgiJdvzHUVp7n8ROhzZ5NHnIiRz3rnvvJzCV5r
         QH6i5vEJtclbChEQ3Tg/S50ltnvD6E7ldSye0up7m3t2lK2My0EVuRJHiTJV4WXiT3G7
         pzv/bqDMP+1qlAFXW5Y0SQ8LMSvXwSslrdAt45qGtAUJfJ+SpfMAVhqQfaxLxlqJmpYR
         cjRMTb1FNFRpubims6we6JH6PDmut/4tNYqqB+LU/pTqbeN4On/X7vn/UzzAgsxAtIqu
         N3Yw==
X-Gm-Message-State: AOJu0YwLZGDBbO6e/qiqLtMAr8o0qWhNWRxmtyz06FZCY01FjDr8rLIc
	GZVsO315o4hsMbPTuj9MmDTptWMmxI7C3Nv5z4Rd5B3kNHOQrYmETI/b+SGiJUke
X-Gm-Gg: AfdE7cl8QlGf1MG0+Gl6y/Ryg9a2q+GkOEVX4XczWqm5Lg1W27Xexpf6ae/4LSQErcp
	/hWZTubhCGokCHynptiVOvdpTkY6dIbVDuDESKQdJwqLjURNWhMOB8GLcH9gmvya3Y/JAlcccw5
	Mh5k2uZF69O+jaHBC1VkX3wLJZuLT8wtCqcBj+jxsDHTbEWZhxuROH0oGbBuzT7U2Umhq65heRi
	hhzX0+k5AMunRuuNoKrGr6ydJQ/GWkQ9qrTrYF9IniZ2S8uLgRWBu/RLtnehbANYj7g49tUjgpA
	AiasljjEgleW7n0qHWnk59+hG2NtT1sFNyJI2iAdKv7fQ3bQGxof4uISJoAXUViFo/MG4K48IZ6
	ZlbNkVkLa5CN+/Hk+0vWi8xeiNrFUO9yICrZ9kK8w+xBZEF2AQCVcHieNUNtj3eVKFSRgzOhtWW
	hvb/XpwFCHrNBZP8tlQYcVowPUJd/WsJE=
X-Received: by 2002:a05:6a00:806:b0:845:41e4:3faa with SMTP id d2e1a72fcca58-845508bb8a9mr9331726b3a.31.1781996998408;
        Sat, 20 Jun 2026 16:09:58 -0700 (PDT)
Received: from Modern-15.. ([2401:4900:3c92:303:ed:9072:ba03:263d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-84564ea7e22sm3648584b3a.42.2026.06.20.16.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 20 Jun 2026 16:09:57 -0700 (PDT)
From: Mathura_Kumar <academic1mathura@gmail.com>
To: criu@lists.linux.dev
Cc: academic1mathura@gmail.com,
	avagin@gmail.com,
	ptikhomirov@virtuozzo.com
Subject: [PATCH RESEND v3 3/4] IPC: Added system call entry in performance tool
Date: Sun, 21 Jun 2026 04:39:10 +0530
Message-ID: <20260620230913.390133-4-academic1mathura@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260620230913.390133-1-academic1mathura@gmail.com>
References: <20260620230913.390133-1-academic1mathura@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

It include all the entires made up in performance tools
for both new system call.

Signed-off-by: Mathura_Kumar <academic1mathura@gmail.com>
---
 tools/include/uapi/asm-generic/unistd.h             | 8 +++++++-
 tools/perf/arch/alpha/entry/syscalls/syscall.tbl    | 4 ++++
 tools/perf/arch/arm/entry/syscalls/syscall.tbl      | 3 +++
 tools/perf/arch/arm64/entry/syscalls/syscall_32.tbl | 3 +++
 tools/perf/arch/mips/entry/syscalls/syscall_n64.tbl | 2 ++
 tools/perf/arch/parisc/entry/syscalls/syscall.tbl   | 3 +++
 tools/perf/arch/powerpc/entry/syscalls/syscall.tbl  | 3 +++
 tools/perf/arch/s390/entry/syscalls/syscall.tbl     | 2 ++
 tools/perf/arch/sh/entry/syscalls/syscall.tbl       | 2 ++
 tools/perf/arch/sparc/entry/syscalls/syscall.tbl    | 2 ++
 tools/perf/arch/x86/entry/syscalls/syscall_32.tbl   | 2 ++
 tools/perf/arch/x86/entry/syscalls/syscall_64.tbl   | 2 ++
 tools/perf/arch/xtensa/entry/syscalls/syscall.tbl   | 2 ++
 tools/scripts/syscall.tbl                           | 2 ++
 14 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/tools/include/uapi/asm-generic/unistd.h b/tools/include/uapi/asm-generic/unistd.h
index a627acc8fb5f..b891edfebdf9 100644
--- a/tools/include/uapi/asm-generic/unistd.h
+++ b/tools/include/uapi/asm-generic/unistd.h
@@ -863,8 +863,14 @@ __SYSCALL(__NR_listns, sys_listns)
 #define __NR_rseq_slice_yield 471
 __SYSCALL(__NR_rseq_slice_yield, sys_rseq_slice_yield)
 
+#define __NR_mq_recvmmsg 472
+__SC_COMP(__NR_mq_recvmmsg, sys_mq_recvmmsg, compat_sys_mq_recvmmsg)
+
+#define __NR_mq_sendmmsg 473
+__SC_COMP(__NR_mq_sendmmsg, sys_mq_sendmmsg, compat_sys_mq_sendmmsg)
+
 #undef __NR_syscalls
-#define __NR_syscalls 472
+#define __NR_syscalls 474
 
 /*
  * 32 bit systems traditionally used different
diff --git a/tools/perf/arch/alpha/entry/syscalls/syscall.tbl b/tools/perf/arch/alpha/entry/syscalls/syscall.tbl
index 74720667fe09..5cf0c5d3f123 100644
--- a/tools/perf/arch/alpha/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/alpha/entry/syscalls/syscall.tbl
@@ -502,3 +502,7 @@
 570	common	lsm_set_self_attr		sys_lsm_set_self_attr
 571	common	lsm_list_modules		sys_lsm_list_modules
 572	common  mseal				sys_mseal
+# 573-581 are kept reserved for existing system call
+582 common  mq_recvmmsg             sys_mq_recvmmsg
+583 common  mq_sendmmsg             sys_mq_sendmmsg
+
diff --git a/tools/perf/arch/arm/entry/syscalls/syscall.tbl b/tools/perf/arch/arm/entry/syscalls/syscall.tbl
index 94351e22bfcf..868bbb6539a5 100644
--- a/tools/perf/arch/arm/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/arm/entry/syscalls/syscall.tbl
@@ -486,3 +486,6 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	common	rseq_slice_yield		sys_rseq_slice_yield
+472 common  mq_recvmmsg             sys_mq_recvmmsg
+473 common  mq_sendmmsg             sys_mq_sendmmsg
+
diff --git a/tools/perf/arch/arm64/entry/syscalls/syscall_32.tbl b/tools/perf/arch/arm64/entry/syscalls/syscall_32.tbl
index 9a37930d4e26..a6103dbcd359 100644
--- a/tools/perf/arch/arm64/entry/syscalls/syscall_32.tbl
+++ b/tools/perf/arch/arm64/entry/syscalls/syscall_32.tbl
@@ -474,3 +474,6 @@
 460	common	lsm_set_self_attr		sys_lsm_set_self_attr
 461	common	lsm_list_modules		sys_lsm_list_modules
 462	common	mseal				sys_mseal
+# 463-471 are kept reserved for existing system call
+472 common mq_recvmmsg          sys_mq_recvmmsg         compat_sys_mq_recvmmsg
+473 common mq_sendmmsg          sys_mq_sendmmsg         compat_sys_mq_sendmmsg
diff --git a/tools/perf/arch/mips/entry/syscalls/syscall_n64.tbl b/tools/perf/arch/mips/entry/syscalls/syscall_n64.tbl
index 630aab9e5425..51d0a1d5023f 100644
--- a/tools/perf/arch/mips/entry/syscalls/syscall_n64.tbl
+++ b/tools/perf/arch/mips/entry/syscalls/syscall_n64.tbl
@@ -386,3 +386,5 @@
 469	n64	file_setattr			sys_file_setattr
 470	n64	listns				sys_listns
 471	n64	rseq_slice_yield		sys_rseq_slice_yield
+472 n64 mq_recvmmsg            sys_mq_recvmmsg
+473 n64 mq_sendmmsg            sys_mq_sendmmsg
diff --git a/tools/perf/arch/parisc/entry/syscalls/syscall.tbl b/tools/perf/arch/parisc/entry/syscalls/syscall.tbl
index 66dc406b12e4..a93b7b0d6ac1 100644
--- a/tools/perf/arch/parisc/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/parisc/entry/syscalls/syscall.tbl
@@ -461,3 +461,6 @@
 460	common	lsm_set_self_attr		sys_lsm_set_self_attr
 461	common	lsm_list_modules		sys_lsm_list_modules
 462	common	mseal				sys_mseal
+472 common  mq_recvmmsg             sys_mq_recvmmsg    compat_sys_mq_recvmmsg
+473 common  mq_sendmmsg             sys_mq_sendmmsg    compat_sys_mq_sendmmsg
+
diff --git a/tools/perf/arch/powerpc/entry/syscalls/syscall.tbl b/tools/perf/arch/powerpc/entry/syscalls/syscall.tbl
index 4fcc7c58a105..a6c97ec03646 100644
--- a/tools/perf/arch/powerpc/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/powerpc/entry/syscalls/syscall.tbl
@@ -562,3 +562,6 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	nospu	rseq_slice_yield		sys_rseq_slice_yield
+472 common  mq_recvmmsg         sys_mq_recvmmsg         compat_sys_mq_recvmmsg
+473 common  mq_sendmmsg         sys_mq_sendmmsg         compat_sys_mq_sendmmsg
+
diff --git a/tools/perf/arch/s390/entry/syscalls/syscall.tbl b/tools/perf/arch/s390/entry/syscalls/syscall.tbl
index 09a7ef04d979..c9f9b89c24f0 100644
--- a/tools/perf/arch/s390/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/s390/entry/syscalls/syscall.tbl
@@ -398,3 +398,5 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	common	rseq_slice_yield		sys_rseq_slice_yield
+472 common  mq_recvmmsg         sys_mq_recvmmsg
+473 common  mq_sendmmsg         sys_mq_sendmmsg
diff --git a/tools/perf/arch/sh/entry/syscalls/syscall.tbl b/tools/perf/arch/sh/entry/syscalls/syscall.tbl
index 70b315cbe710..2888f649ba20 100644
--- a/tools/perf/arch/sh/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/sh/entry/syscalls/syscall.tbl
@@ -475,3 +475,5 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	common	rseq_slice_yield		sys_rseq_slice_yield
+472 common  mq_recvmmsg         sys_mq_recvmmsg
+473 common  mq_sendmmsg         sys_mq_sendmmsg
diff --git a/tools/perf/arch/sparc/entry/syscalls/syscall.tbl b/tools/perf/arch/sparc/entry/syscalls/syscall.tbl
index 7e71bf7fcd14..7f52018977c6 100644
--- a/tools/perf/arch/sparc/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/sparc/entry/syscalls/syscall.tbl
@@ -517,3 +517,5 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	common	rseq_slice_yield		sys_rseq_slice_yield
+472 common  mq_recvmmsg         sys_mq_recvmmsg         compat_sys_mq_recvmmsg
+473 common  mq_sendmmsg         sys_mq_sendmmsg         compat_sys_mq_sendmmsg
diff --git a/tools/perf/arch/x86/entry/syscalls/syscall_32.tbl b/tools/perf/arch/x86/entry/syscalls/syscall_32.tbl
index f832ebd2d79b..85a847c2a784 100644
--- a/tools/perf/arch/x86/entry/syscalls/syscall_32.tbl
+++ b/tools/perf/arch/x86/entry/syscalls/syscall_32.tbl
@@ -477,3 +477,5 @@
 469	i386	file_setattr		sys_file_setattr
 470	i386	listns			sys_listns
 471	i386	rseq_slice_yield	sys_rseq_slice_yield
+472 i386	mq_recvmmsg	        sys_mq_recvmmsg		compat_sys_mq_recvmmsg
+473 i386	mq_sendmmsg	        sys_mq_sendmmsg	    compat_sys_mq_sendmmsg
diff --git a/tools/perf/arch/x86/entry/syscalls/syscall_64.tbl b/tools/perf/arch/x86/entry/syscalls/syscall_64.tbl
index 524155d655da..b4f065b311b4 100644
--- a/tools/perf/arch/x86/entry/syscalls/syscall_64.tbl
+++ b/tools/perf/arch/x86/entry/syscalls/syscall_64.tbl
@@ -396,6 +396,8 @@
 469	common	file_setattr		sys_file_setattr
 470	common	listns			sys_listns
 471	common	rseq_slice_yield	sys_rseq_slice_yield
+472 common	mq_recvmmsg	        sys_mq_recvmmsg
+473 common	mq_sendmmsg	        sys_mq_sendmmsg
 
 #
 # Due to a historical design error, certain syscalls are numbered differently
diff --git a/tools/perf/arch/xtensa/entry/syscalls/syscall.tbl b/tools/perf/arch/xtensa/entry/syscalls/syscall.tbl
index a9bca4e484de..af161058fbb9 100644
--- a/tools/perf/arch/xtensa/entry/syscalls/syscall.tbl
+++ b/tools/perf/arch/xtensa/entry/syscalls/syscall.tbl
@@ -442,3 +442,5 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	common	rseq_slice_yield		sys_rseq_slice_yield
+472 common  mq_recvmmsg         sys_mq_recvmmsg
+473 common  mq_sendmmsg         sys_mq_sendmmsg
diff --git a/tools/scripts/syscall.tbl b/tools/scripts/syscall.tbl
index 7a42b32b6577..fdfee8bb36a3 100644
--- a/tools/scripts/syscall.tbl
+++ b/tools/scripts/syscall.tbl
@@ -412,3 +412,5 @@
 469	common	file_setattr			sys_file_setattr
 470	common	listns				sys_listns
 471	common	rseq_slice_yield		sys_rseq_slice_yield
+472 common	mq_recvmmsg	        sys_mq_recvmmsg		compat_sys_mq_recvmmsg
+473 common	mq_sendmmsg	        sys_mq_sendmmsg		compat_sys_mq_sendmmsg
-- 
2.43.0

