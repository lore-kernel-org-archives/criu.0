Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0263090D6
	for <criu@lists.linux.dev>; Tue, 18 Nov 2025 08:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.44
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763455743; cv=none; b=dEhReg2ePi/aYiiTCgSAPUIUyrpa6ttHPJJ2eyZ/G3qCfhwzh2rg9yhga2uFdChGVvkU4aufT0R25EpLDEGu/5epOhwmTppS1SkbQcdBGNqFiPtwKQhZcM+qssr8FUIDXFeLuYTbyfBAl89EXCrLrNGkWCGuo+XtdtXvtbDn+nw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763455743; c=relaxed/simple;
	bh=RuTyOcTIQsIa1VQF+wrIemSx1Hn8e8BwIKHEiQA93sc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=f/pGjI1lnx1g4sj97faWC8rv3gn7wRtPeAJjje1F+liVA1XA82QimNa2ouXNb63Daj7ZA4QBCLIaxJq0Lt3M/GKSFUd7ko/BNyNmFGVOr/J/DrrzX3cPmGk0nMeKzWp+rIpuXqekW4Kzh60aOg+NXAV2ASMEn9xkhg+9abXAiL0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Gxf3LmYD; arc=none smtp.client-ip=209.85.216.44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Gxf3LmYD"
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-34381ec9197so4870871a91.1
        for <criu@lists.linux.dev>; Tue, 18 Nov 2025 00:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1763455740; x=1764060540; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=vp0MpNZH1XSmnkdi/mlOHPVzzuRzZWUK9O/KMKN+QwY=;
        b=Gxf3LmYDD4X8RKX2Rvr51oOIlsHo8HYLrzJEQcPITBko5X/KOiYxf2OoGsGn/dgs62
         +/DxesN/h1xUTSYdwctYK62S8IdwVRtAtY4d11w+S+FRfoZNNZGVDZ7tI2SUPVZW06r+
         rvcoltMGxAXTxcCo2HNS8ZZlkCLhYJjTTNeMiHaJ5zrkfUGUVVPtAO7+mzfdN27ut5uq
         F/9JruU7Q9FBszvpPBXdR4pppaNo0tInVnHrGw7qdEhIeekxTwng9pj530f9A+w/0b17
         S5o1H4NI4yEE6ZAYojnEsQkgmTvej5Pqe7rQGcErpPlQPFqafvm05jv7CujoBkKPTtGc
         fAhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1763455740; x=1764060540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=vp0MpNZH1XSmnkdi/mlOHPVzzuRzZWUK9O/KMKN+QwY=;
        b=FmlYLXebsi7cxxEE7kJIOWCLceh10I9z3TaDpRxRArWLC7YSfIwrYHHduuVKhpR1WA
         TqHmLjGBH1YieBOp5qPDBupBnqkI7ZcL6uX0Xt5MKvH70Duut3i0EBrxo5hnAGaztgmU
         3lXnzO6OOnfmaZ2tjVJptlOGtK/cBQbXjLoBuW+wf/yNNtdZ8TevLYsePGdXtW4Z/k05
         Wf/V1R4NfunJyMHW0DedO1jOiJp6znmZqA9rrbXdykFYUK5wx9vBT8Uge5vw/aZB6VWO
         gW9SLc4PNbYkLC3ap/yACud1j7A5X6o3u/SsNoQOnTzzl5W8GNTFaxIsLs056waV7I5r
         YwSg==
X-Forwarded-Encrypted: i=1; AJvYcCX/dYSDXbiambAgLPovoNENsZCDCjpN+XWEtYa6VACuxS9EuwxmN8e7V+rIvcV7BHm66wF/@lists.linux.dev
X-Gm-Message-State: AOJu0Yy4OZiE8NMOZgcAi0GprgFplxF3OfsMZXi4QL/ldnRVs2yyWbRu
	m4+WnPU9bUU0P1y8VsFMrgxvYxsVmhP09WX2vuTmXA4YBm0D3pchK33+
X-Gm-Gg: ASbGncvqDqcia6b897O3r/RFN8EXBsM5APIigTQV5J+qX+dYuZpingt4OIGDX6qGglv
	GPhUrFAtfG3BmX2ovRSPisMhT0Dki9GjlgUjTXyucDuzSH8YXcGaIjYSLd7fQK1OanET6KKY6QV
	nwuvF3OXrFViKH5o3nd76Mre8TvMciPs9BZnudqcn4/zRRGSb4iuJ2BZWU01t58vxLrRR2WzhfY
	MPB8VD8QjxkDJr4eH8doJcG+JR51tz7mN6+d0pXG7SxhECLxTb1myMWnvyahkCYZ22PyRX2iSvh
	rmv+pnwojVsKf6eBfECBIQfJ9xh9xta+HodDA7CkoiET5ppEnaAd0VoenZtM5A9O5mqmGJovPNy
	Ev2wUSQ77CFTIExmx6Fee+ZMRF3pW0sqiNEXiO+SjCquSNArxD0q9Auk8VvaUKRci3cc8UwibYI
	VO
X-Google-Smtp-Source: AGHT+IG+GRClDMkEK2hjiVfmJtVo3DrOWbGJbOp09mNb0w4tfFqhDJXjtqwFu7hlYuGncAjBckJb8A==
X-Received: by 2002:a17:90b:2d85:b0:340:bc27:97b8 with SMTP id 98e67ed59e1d1-343f9e9fed3mr17027369a91.10.1763455740049;
        Tue, 18 Nov 2025 00:49:00 -0800 (PST)
Received: from fedora ([2405:201:3017:184:2d1c:8c4c:2945:3f7c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-345b01d934csm964041a91.1.2025.11.18.00.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 18 Nov 2025 00:48:59 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	criu@lists.linux.dev,
	Aleksa Sarai <cyphar@cyphar.com>,
	Bhavik Sachdev <b.sachdev1904@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jan Kara <jack@suse.cz>,
	John Garry <john.g.garry@oracle.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ingo Molnar <mingo@kernel.org>,
	Andrei Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Subject: [PATCH v6 1/2] statmount: permission check should return EPERM
Date: Tue, 18 Nov 2025 14:16:41 +0530
Message-ID: <20251118084836.2114503-2-b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251118084836.2114503-1-b.sachdev1904@gmail.com>
References: <20251118084836.2114503-1-b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently, statmount() returns ENOENT when caller is not CAP_SYS_ADMIN
in the current user namespace. This should be EPERM instead.

Suggested-by: Miklos Szeredi <miklos@szeredi.hu>
Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 fs/namespace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 2bad25709b2c..ee36d67f1ac2 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5795,7 +5795,7 @@ SYSCALL_DEFINE4(statmount, const struct mnt_id_req __user *, req,
 
 	if (kreq.mnt_ns_id && (ns != current->nsproxy->mnt_ns) &&
 	    !ns_capable_noaudit(ns->user_ns, CAP_SYS_ADMIN))
-		return -ENOENT;
+		return -EPERM;
 
 	ks = kmalloc(sizeof(*ks), GFP_KERNEL_ACCOUNT);
 	if (!ks)
-- 
2.51.1

