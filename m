Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA4323BCED
	for <criu@lists.linux.dev>; Sat, 20 Jun 2026 22:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.171
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781995027; cv=none; b=SPoBXN88kAxMZkMoKolEDekjfodFzwaaQSyh/hXl50IM246EMlvaY80XfbJyDdKdSq0hfMhSIzs40iduK3Q+nCevcinAUAtO4UxlWFujP6OBRV1rTAGmLguobUAaDHMFw6PGGSCmF7vGME5aWTg3D5W23PHaDZ3f8dbFHdRDbRc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781995027; c=relaxed/simple;
	bh=GAbsYBRKe794Symj/AX7PF8pE4jz1Gmg31O5WvlukPo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SD9I+bFy9c4tHmjdhgGXhm3bJluhJeq9qR/w4NQs2ucdf8w5vN1O3N7qDHW+Gb4JlEwt/OzG7+BXMHP/p+lFgJ4LgNhiMbhOm3RTHb2aGD3iN/8p/Bd8LtuB8Z87MqRBUZ8fgpfMG4fiwuONh9xmgbYDPWEGuquzrLFIsMD3/zc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=kevrDfOZ; arc=none smtp.client-ip=209.85.210.171
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="kevrDfOZ"
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-84536e2857eso1985869b3a.0
        for <criu@lists.linux.dev>; Sat, 20 Jun 2026 15:37:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781995025; x=1782599825; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=e5blk8Hzy8uTbk6y3qitD4dzboe8z80NTSgEtlbzjfU=;
        b=kevrDfOZ3U+FpdwOltb83ycHARj+dxs3a0szyC64a5TZSYbVi0IwkJH/8voaoeiEyH
         KGL0NnmhkH1tr/UsI3yOqPIlX7JeVwhBI3zrD6ibBiTmxVRW4Ysp+5Bc5HFJum6HqFVt
         TvpEj7SrXTO5QqvQ5QiOljlhioXzu/gzGJBdyGsW0xu+sBjemuLFRCF0Y4i0sTijRwLA
         P2U6AtpW7Uvq3SbEEjJE5wRzRrjyp//hLMOav+W3bYElXBObF6Z27fBwI41i6YRgDcVF
         fxSRuDeEvEkuY1vBgoXltJlpbblViYdsQ9eEcHd186weGaN3Nl5AvpyiZJ/TuZ6sfQcf
         qA2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781995025; x=1782599825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=e5blk8Hzy8uTbk6y3qitD4dzboe8z80NTSgEtlbzjfU=;
        b=boYvJTXLIx4wa/D5Z0mlb8pOntCE5RBYFRpBISwoZD2I82bisMY+X3ppg3Sn5VA8es
         j8MoAAb5Wc5V4X9WqeDjw/0vOCfKVEfCkFi5D7rVasaJGQ6khy2SBO+OzF9Rkyj6yIVW
         RWCvpoppoAetmgs3KzCn/jFaZmCSTHPZf0dNxMOkszWlwOsl+QSfGiuA1HrOIn2NKZhC
         K/i/ba37T8aibd6O/xqFzp+Gfz27DNxQf/MRzGCat9D8xbaGHvVsm+GgAj/ONGvTORFf
         CcbBVEg2cuFNZsrdaYb5u1tXXyF+7MCiKb6nSSMWD7uIxCQuzOQ6b+PRdW0KcK5WAH/K
         CUGw==
X-Gm-Message-State: AOJu0YyuvMltw8n0Lj/5cmfY3/a4eZtx1lCM+MztVvUKcT9BM4aVFAiS
	f0x+YJ6fYjVu3f5WBv8WBcKwdN8aWlkzb0eAtnhMOjrVaQyItbEcKX/Kd0zOBbT4
X-Gm-Gg: AfdE7cnCL/Jd5iYJdeZSrEz2lwLRAzVp1eMMC1IOv6Cwg8Ho95dnWb/nbHMUkDghrm7
	ryDNU30z2+zE5x7sxjnINXVZcUD+OZkKunSlyMOg0tXH8zsJTHbMmpjMFMnVN195vHBKPPDqFho
	Lqpvm31uZWPtT2rwluTlN6UvCXueeDE27aJm0cZ0UxwIqjH9UF1wWzVcsxFvfRBQk2iikAgZRDy
	QPsLMsCfShIOYBqmg/0s7YKnyfDtWwmaXeGKfXB64I8LTcLjVhYq1nZb4p9QFaectSsoGRVxpIi
	TGfDgat9bM5lQ7q7B++787LCwz/jfiQMX8SRLLT4npQv1MPlQ9o7x+tX9Z60jlOX2TNzkNsa0YU
	MXeu6fQeBD3M03CW0OEuxST7oVGgUAhwLCxeb0D5xUy7RPc5CSQijK2BjcyCfMPugwOizBrNVpk
	ZVah+InnBAkO5wizXoJ9iB
X-Received: by 2002:a05:6a00:1c9c:b0:835:41f3:f440 with SMTP id d2e1a72fcca58-845507bf423mr9167599b3a.14.1781995025234;
        Sat, 20 Jun 2026 15:37:05 -0700 (PDT)
Received: from Modern-15.. ([2401:4900:3c92:303:ed:9072:ba03:263d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-84564e74646sm3017590b3a.29.2026.06.20.15.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 20 Jun 2026 15:37:04 -0700 (PDT)
From: Mathura_Kumar <academic1mathura@gmail.com>
To: criu@lists.linux.dev
Cc: academic1mathura@gmail.com,
	avagin@gmail.com,
	ptikhomirov@virtuozzo.com
Subject: [PATCH v3 3/4] IPC: Added system call entry in performance tool
Date: Sun, 21 Jun 2026 04:06:16 +0530
Message-ID: <20260620223619.380502-4-academic1mathura@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260620223619.380502-1-academic1mathura@gmail.com>
References: <20260620223619.380502-1-academic1mathura@gmail.com>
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

