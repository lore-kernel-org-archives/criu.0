Received: from mail-oo1-f73.google.com (mail-oo1-f73.google.com [209.85.161.73])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49392C0F95
	for <criu@lists.linux.dev>; Thu,  8 Jan 2026 05:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.161.73
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1767848875; cv=none; b=D/EoFWpMocdYUezmZ3cwFIv2PX5VaI0bXO+ncF/EVXx7U5/1foAjF2QaQeTp0OIv3o7AVhr62hYx9sUC8+B9LqANpUV84ZiK5j+J3a6HzUBtZLdzcSQPpLrD3NTPiKyWHfAX9JdCiQRK6nguz4s7xU5nCvVEA0cC10OOR3zj7xA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1767848875; c=relaxed/simple;
	bh=LNdHpOYhkvVAHh3PEnvRLPGEb6i8i1k190yRkr69lE8=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=rzVvl5q+t0E4hQdyiFSRJB2eoy2qUeSoJf6LNUxFhqhJzQFRwHPKdWBi6EhHhbSSuu86//cvvo/cUjylpHugXm4mat+ezU3ZiktPZjh0pDZx7VggVSQ3pKChHuS6WrtKSXbpa7kAhK05/XwyyvnWamN6avpnuRI+tMXgN2ZxGHs=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=BY5voXmR; arc=none smtp.client-ip=209.85.161.73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="BY5voXmR"
Received: by mail-oo1-f73.google.com with SMTP id 006d021491bc7-65b2d43a899so5328305eaf.1
        for <criu@lists.linux.dev>; Wed, 07 Jan 2026 21:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1767848873; x=1768453673; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:from:to:cc:subject:date:message-id:reply-to;
        bh=dZQOsX2pgJ2tnboOIsX6ynvBnKeb3FSCcqmuKWQBi3o=;
        b=BY5voXmRXp4/oRQja82rYTYXKXjNgEZSJYxGsXtip0ei9WP4mVSdv55wxwIMedbgGu
         RZRs6iFKZzeb8zO/Nw+rwBqd3c+dGcgREeBVj0XhPlYMapm5rUFzMp+dStswLXazrGsx
         VPSg4CdBgrYhFXNfeQwq+H8Gf5MdbBu0DaigltWR6xntwshMlPaBqhu7/UR2Jl07M/BF
         8zA6ffDYffRRZwYv+u7T4x/QYOm+ewjN62LAfB8CtZuE7iE8tqQvQovPpZKMhtR2qg36
         jr3gxU6KhxpneNIoGjJXCl6E6dYolf20GnNCaI48csNvHVHlAR7rBmMjrX/61u3UIYkI
         rHGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1767848873; x=1768453673;
        h=cc:to:from:subject:message-id:references:mime-version:in-reply-to
         :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=dZQOsX2pgJ2tnboOIsX6ynvBnKeb3FSCcqmuKWQBi3o=;
        b=I5yXIdFDr3co9DrXfX4i9PVTnjzRm+0dHW7gymAEuy7IB9e4/auwwxAOL6/nTyxO2m
         wRIYN4GLmBRfBRYBlM0qcasq70+NS0b04jQPGHFXxOfQGuAkWJNaxsMalWjuIlFS20Fs
         iXzKjnwRq1ON2++KVLc2I+viBQPcxcX+A0boZDYeAUf65XQ7s2ug/Ty8bCqmPAQSk/CQ
         OEagzIT8uRy08L/I6WYc8zs8Lhj3+QW4NkUxNza9SNffR11gCt1ZoH5mxDG3uyjCMR9R
         ya/X3U7qict7ziiAw86vWIZoJDS44Odjq9f1qg3WlA3AOQ09Q5jv+5wj75gJb53wTeAI
         1gzA==
X-Forwarded-Encrypted: i=1; AJvYcCUK+ULmj7rRix1dITlyuUiqqd5JKIIb1I/r+M98zAdpOC89t/fikmerbjO7e6O35EzOvvz+@lists.linux.dev
X-Gm-Message-State: AOJu0Yz58vuTBsnzrJPSi1oBzk5G49j0F3sMhWiU/HAukifLZuXpwxfR
	/+DQlhBFDoY54NNyo1kw3dT2+VESOhQAT0s3yhFG+kMcKu9CUzCT7brsMlOrH4yQM1Ip31NHmO9
	rNclM4Q==
X-Google-Smtp-Source: AGHT+IFrclr5UQo7zl+uW+fx86un/1H6WIw+B6ZZGi+Mh3xwDR/cU/G0W87Tu8yHbTlESc7N66Kjw62yaIA=
X-Received: from ilbdr9.prod.google.com ([2002:a05:6e02:3f09:b0:439:46f3:4729])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:d666:0:b0:65c:f12c:e74e
 with SMTP id 006d021491bc7-65f54ec7815mr1678998eaf.6.1767848872864; Wed, 07
 Jan 2026 21:07:52 -0800 (PST)
Date: Thu,  8 Jan 2026 05:07:46 +0000
In-Reply-To: <20260108050748.520792-1-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
References: <20260108050748.520792-1-avagin@google.com>
X-Mailer: git-send-email 2.52.0.351.gbe84eed79e-goog
Message-ID: <20260108050748.520792-2-avagin@google.com>
Subject: [PATCH 1/3] binfmt_elf_fdpic: fix AUXV size calculation for
 ELF_HWCAP3 and ELF_HWCAP4
From: Andrei Vagin <avagin@google.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, criu@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, 
	Michal Koutny <mkoutny@suse.com>, Andrei Vagin <avagin@google.com>, Mark Brown <broonie@kernel.org>, 
	Max Filippov <jcmvbkbc@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Commit 4e6e8c2b757f ("binfmt_elf: Wire up AT_HWCAP3 at AT_HWCAP4") added
support for AT_HWCAP3 and AT_HWCAP4, but it missed updating the AUX
vector size calculation in create_elf_fdpic_tables() and
AT_VECTOR_SIZE_BASE in include/linux/auxvec.h.

Similar to the fix for ELF_HWCAP2 in commit c6a09e342f8e
("binfmt_elf_fdpic: fix AUXV size calculation when ELF_HWCAP2 is defined"),
this omission leads to a mismatch between the reserved space and the
actual number of AUX entries, eventually triggering a kernel BUG_ON(csp != sp).

Fix this by incrementing nitems when ELF_HWCAP3 or ELF_HWCAP4 are defined
and updating AT_VECTOR_SIZE_BASE.

Cc: Mark Brown <broonie@kernel.org>
Cc: Max Filippov <jcmvbkbc@gmail.com>
Fixes: 4e6e8c2b757f ("binfmt_elf: Wire up AT_HWCAP3 at AT_HWCAP4")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 fs/binfmt_elf_fdpic.c  | 6 ++++++
 include/linux/auxvec.h | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/binfmt_elf_fdpic.c b/fs/binfmt_elf_fdpic.c
index 48fd2de3bca0..a3d4e6973b29 100644
--- a/fs/binfmt_elf_fdpic.c
+++ b/fs/binfmt_elf_fdpic.c
@@ -595,6 +595,12 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 #ifdef ELF_HWCAP2
 	nitems++;
 #endif
+#ifdef ELF_HWCAP3
+	nitems++;
+#endif
+#ifdef ELF_HWCAP4
+	nitems++;
+#endif
 
 	csp = sp;
 	sp -= nitems * 2 * sizeof(unsigned long);
diff --git a/include/linux/auxvec.h b/include/linux/auxvec.h
index 407f7005e6d6..8bcb9b726262 100644
--- a/include/linux/auxvec.h
+++ b/include/linux/auxvec.h
@@ -4,6 +4,6 @@
 
 #include <uapi/linux/auxvec.h>
 
-#define AT_VECTOR_SIZE_BASE 22 /* NEW_AUX_ENT entries in auxiliary table */
+#define AT_VECTOR_SIZE_BASE 24 /* NEW_AUX_ENT entries in auxiliary table */
   /* number of "#define AT_.*" above, minus {AT_NULL, AT_IGNORE, AT_NOTELF} */
 #endif /* _LINUX_AUXVEC_H */
-- 
2.52.0.351.gbe84eed79e-goog

