Received: from mail-oi1-f201.google.com (mail-oi1-f201.google.com [209.85.167.201])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619FE2054EB
	for <criu@lists.linux.dev>; Mon, 24 Mar 2025 06:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.201
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1742799217; cv=none; b=gco96Pqgn68veBl8QBKxRZwa907XMN9gGS1wZB1wRJLsGFMM2dqQiO6OFodfNC+5qDfjX78OdYPaOIXUpwn3fhvYe5O2/6STA2q4jxapb1XHZlvj1FvvObAtsIpgPVEgQBrG29qoRU7E/5pH0Ibhy5eOzWydtOSe8ByT+uEdboM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1742799217; c=relaxed/simple;
	bh=6Iry22bjOWQ1AjPaz9MRQqCkIqRJczbOa9UlGPD4ElM=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=lTXhBl+EMVzhB9szHCCYuUzTmA/7HK8HODPSeHivXvM+aRYhyJEr1LKp4t2IadA7xWp40Oat6O7b4OcgfqvQgGH7J08y3rIcBWlw6lkRikV/jXcYBK82N/Ja7ufnecovNA8iLBw/OZjMJbck55BDH0HfA16wb7im0J9sBLY4uVU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=bOraHGlB; arc=none smtp.client-ip=209.85.167.201
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="bOraHGlB"
Received: by mail-oi1-f201.google.com with SMTP id 5614622812f47-3fab1478893so1052834b6e.2
        for <criu@lists.linux.dev>; Sun, 23 Mar 2025 23:53:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1742799213; x=1743404013; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:from:to:cc:subject:date:message-id:reply-to;
        bh=mHKQPGagMOpPzVXkQrg+YdchEGJ0YJ8P2M6qhZ6IcLg=;
        b=bOraHGlBJ5NoAxr6a+e/sn3TC4L/JLaZhLMhjsVmKlEl1YA+AvK4dBYOlPkEzqXxs5
         9uxt4RPGYWF1lB5lnAF17G2F3+/7NWWSIYFBdPXU69n3TROH3e/kFIX3Ii/PEkZKB4jl
         UoNdPLO2QbJkp9wCT4WW14sQmu48g7b9TtFuonPHuWNRpSH7sAH2v2a7AtOuXVTFUUx8
         yeDGlwmj21UMbPi7+EfkgjzAq+4LNp607DxfrRY9Pbk9XDQxJmIAS0knic9VSsmd/b8w
         kuGhCcqRTqbETGgbdp9et0IfteYJdxPYWaWUn2W6yTbxkG99F3C+9T1fOxWtV++h9BJF
         5foQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1742799213; x=1743404013;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=mHKQPGagMOpPzVXkQrg+YdchEGJ0YJ8P2M6qhZ6IcLg=;
        b=nLrB24v7QXlsXd8iyhN7WMLUcTPPaR5hsKbVaRHLXByw5TZ40R3fiD4ZGJsfwZ7Xve
         XVkhFKIOCeqOjhnIz2hJNg7BXc/O3KnpzZE7K+GnkAzdR2hbPtiC5QMmNc76/llUrAeu
         iloj2Mf9nNPpXQI8OVaF3Cz0lUShQtWRe/5hiWtxJynEdVF1ckh2GpXBlYIl/wRQD+eQ
         GihyZD8Da/obsMHR0emLdzL15fP1wYHPfke4xaJTh/kOJauJA5ktBvqX6NKDe5KZL9xi
         OlugUQa19aJRD0tThVoWw1Ngi15bMD4FYCibsUcn2XLFPrlkPPkLoKuXxazR6UKg15K6
         qJ/A==
X-Forwarded-Encrypted: i=1; AJvYcCV8tsaueGeciEu/y5M+mWHn13NGODM2Z6W1BMVVTAh/vVvfVzJ8eln+wFuAtsPyKqA/2QYt@lists.linux.dev
X-Gm-Message-State: AOJu0Yx+3VzIgilD1ppGsSCD5KXt0HbJ6oOmfjtEKLp5aGrk5gnG7e6A
	clMHwtd2mIvJelUaasInpPuN+fbJSOKz5m1MKLVoqZ1UxwqLhtSHQYuNw7Ac3RveajPW+qXobHA
	3yQ==
X-Google-Smtp-Source: AGHT+IHdUZdDUihniNDxIj7Y5cXrzFf0YBkU/hlZx14R7lVEo/UwEmOdH9bM8gXluf4n8aUSHGMsn5H0BYM=
X-Received: from oabry11.prod.google.com ([2002:a05:6871:208b:b0:2ae:bdb:eb0])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2813:b0:72b:919a:fa96
 with SMTP id 46e09a7af769-72c0ae465f1mr8859493a34.5.1742799213422; Sun, 23
 Mar 2025 23:53:33 -0700 (PDT)
Date: Mon, 24 Mar 2025 06:53:27 +0000
In-Reply-To: <20250324065328.107678-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20250324065328.107678-1-avagin@google.com>
X-Mailer: git-send-email 2.49.0.395.g12beb8f557-goog
Message-ID: <20250324065328.107678-3-avagin@google.com>
Subject: [PATCH 2/3] tools headers UAPI: Sync linux/fs.h with the kernel sources
From: Andrei Vagin <avagin@google.com>
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, 
	David Hildenbrand <david@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	criu@lists.linux.dev, Andrei Vagin <avagin@gmail.com>
Content-Type: text/plain; charset="UTF-8"

From: Andrei Vagin <avagin@gmail.com>

Required for a new PAGEMAP_SCAN test to verify guard region reporting.

Signed-off-by: Andrei Vagin <avagin@gmail.com>
---
 tools/include/uapi/linux/fs.h | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/tools/include/uapi/linux/fs.h b/tools/include/uapi/linux/fs.h
index 8a27bc5c7a7f..24ddf7bc4f25 100644
--- a/tools/include/uapi/linux/fs.h
+++ b/tools/include/uapi/linux/fs.h
@@ -40,6 +40,15 @@
 #define BLOCK_SIZE_BITS 10
 #define BLOCK_SIZE (1<<BLOCK_SIZE_BITS)
 
+/* flags for integrity meta */
+#define IO_INTEGRITY_CHK_GUARD		(1U << 0) /* enforce guard check */
+#define IO_INTEGRITY_CHK_REFTAG		(1U << 1) /* enforce ref check */
+#define IO_INTEGRITY_CHK_APPTAG		(1U << 2) /* enforce app check */
+
+#define IO_INTEGRITY_VALID_FLAGS (IO_INTEGRITY_CHK_GUARD | \
+				  IO_INTEGRITY_CHK_REFTAG | \
+				  IO_INTEGRITY_CHK_APPTAG)
+
 #define SEEK_SET	0	/* seek relative to beginning of file */
 #define SEEK_CUR	1	/* seek relative to current file position */
 #define SEEK_END	2	/* seek relative to end of file */
@@ -329,9 +338,16 @@ typedef int __bitwise __kernel_rwf_t;
 /* per-IO negation of O_APPEND */
 #define RWF_NOAPPEND	((__force __kernel_rwf_t)0x00000020)
 
+/* Atomic Write */
+#define RWF_ATOMIC	((__force __kernel_rwf_t)0x00000040)
+
+/* buffered IO that drops the cache after reading or writing data */
+#define RWF_DONTCACHE	((__force __kernel_rwf_t)0x00000080)
+
 /* mask of flags supported by the kernel */
 #define RWF_SUPPORTED	(RWF_HIPRI | RWF_DSYNC | RWF_SYNC | RWF_NOWAIT |\
-			 RWF_APPEND | RWF_NOAPPEND)
+			 RWF_APPEND | RWF_NOAPPEND | RWF_ATOMIC |\
+			 RWF_DONTCACHE)
 
 #define PROCFS_IOCTL_MAGIC 'f'
 
@@ -347,6 +363,7 @@ typedef int __bitwise __kernel_rwf_t;
 #define PAGE_IS_PFNZERO		(1 << 5)
 #define PAGE_IS_HUGE		(1 << 6)
 #define PAGE_IS_SOFT_DIRTY	(1 << 7)
+#define PAGE_IS_GUARD		(1 << 8)
 
 /*
  * struct page_region - Page region with flags
-- 
2.49.0.395.g12beb8f557-goog

