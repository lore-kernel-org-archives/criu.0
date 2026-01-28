Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DE723F294
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608964; cv=none; b=asQIh6s85ZiIK+Fra/uUyUeU1gnZkNXWEUBfHp79lxrYFFf1jQ5pfwDV0flNhPVf+QYZp4IRpmelVLi2FvitE1GBLTMsOVj3ijZD3J92pn7cGm5tbUlAwudfhQ5kgxs7f684LnDk1pqlpgixmaZkJNYeRaeTFKQEZlkEnulqhWY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608964; c=relaxed/simple;
	bh=LDi0exzhCm3kmj0vMHQ/YcU7aepk2BYK9UfglzhINpM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kVQM2VoZ+2oKLde75vcY0Dzk2Gpy/BsHVtSZd4wWpGvNPLMiRrl+13zqqxsJIhVgu6M5J/GEdj3by337KQ8KYTEZ2Q+rIKJ8YhpCU21VlK97XsKxYfyzkEDQJg82NH45r5Rvo8+TJj8TPB197LOPAdTutS7QPH8Vt2+xYwIKFjI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=OpgbjPGi; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="OpgbjPGi"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-29f102b013fso62728855ad.2
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608961; x=1770213761; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=j4RC/JKUxEaS+5UJQo/U/RXYQJzwR79k/DL2LAerCq4=;
        b=OpgbjPGimQj/KSnvkZyLgwSCTIgzAj65IF1G5s/ov9fMVCpn/Eh2r8UkHQ/QqSlzef
         itPN4zIDNMugcxjam1W6rkqiMdy/QkoZQLHypOQiBTfaCCHDC5Ivj0gzlo7sfySOnwkl
         Mw+dSauMRFVJWan1/IV39TkxfTtjV/QmmnD/SSBQ5LelMj6GF5DR9trwtqEfyuyv6N92
         xyEXOjaQvYQb51iLjbRxLptWv3H+gAxgg7TEyN0qc6aBYyhn13to+Kai8znZh3kCJFZy
         nKQzZuNrH6yd/X3qRo/I1uO12n9m+fA0WfsJqCb7j0ovo7KGLqcw71jJ04ccf1xPXcZN
         0/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608961; x=1770213761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=j4RC/JKUxEaS+5UJQo/U/RXYQJzwR79k/DL2LAerCq4=;
        b=Rpux7NoC6XlxiFewffi4JpIM0gSyCqkVmDjYP+GCQhdlnAz4N0GI2oLWSnx617tJFm
         jWvd1HGliWHS+4YHKAPxih5MSVYjpXzuG59Kn05sHAVVfgu6ikCm8c6cnlKjjMx2y/jP
         +FANtkshHmcte1SvP6B1xdzmWWXQ40SIEfyPd4vOUhrV9ArXP2LDkZCzU21PaDawFMhg
         X7930fKHId48swcQCgEKaIr680upazCewcm2S5yo69fblhtnG6rGdjlVEsMhZcnFihGa
         psIHmeChFBQMfdVMlDNYWMZI2BWOr0yoV/ZF75S2nMc7RaWwRst5+Q5wQhlhtkcFg3v5
         8KOQ==
X-Forwarded-Encrypted: i=1; AJvYcCX5v80eHeJLwGPg9+7hKNYKLIOC572uKp2DcTBSt0xMHYdn3O6YqHc7G+ZqSg9VZUpez4jH@lists.linux.dev
X-Gm-Message-State: AOJu0YwPcatl3R07B0/soBxUDFb33gNoan3ZC8BOO98FZ3uzUoIUH5qM
	6w7DI1prOwKgz5TxQk2VOmXUf89C+jIW15hp3qw6TbHcD9ystMymZnQh
X-Gm-Gg: AZuq6aJ5GPzktPiSbYRn1y1+LHkWub3Ejy4zJn+bBP5AAvHU+9zzpMGwBcVEbvVgFx2
	57IZmUyHZLGyvVJ8/V9dOx9GxdoQHs5doOxbUrPtpL9sxgphiQi9Gnf6Xx+7camO27iRpw8ogl2
	x9B+Wz3hHRA1kmX3P/zk0LA2YlltCaiU6BXEUsj9a/cXkmR/177kPdNLjbhVAvyfN4F+oFE+OBz
	CbX7xkNDMK6nIgbHHpkUF1DxCJ6tPmkSMA+R9rzTUomGjJxDmfWn3GiXucFJ55/07opUcfGbJzb
	5iD7PhnDsufKQBHBEo5aIxpvJSnOeWeh7I5CvhsycHDyhXPT0SKb0epUNmFSOqkbILY5ccc3ZMt
	aM/xAKlWewBbJsYgTHTCvV4V7zp4PfexA62cXoZ4I5HMuT9GYzaJJPaxf0px2BynQmiibPpc6Jj
	sccWBzNxc3Ok8+fznByKGdUteEIlAhrSVDSSlsuGFdFCw=
X-Received: by 2002:a17:902:ef52:b0:2a7:d7b8:7672 with SMTP id d9443c01a7336-2a870d4d015mr51242415ad.4.1769608960749;
        Wed, 28 Jan 2026 06:02:40 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.02.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:02:39 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Bhavik Sachdev <b.sachdev1904@gmail.com>,
	linux-man@vger.kernel.org,
	criu@lists.linux.dev,
	Andrei Vagin <avagin@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jeff Layton <jlayton@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>
Subject: [PATCH 9/9] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Wed, 28 Jan 2026 19:27:38 +0530
Message-ID: <5bc8d1e2b565f5c10c9591c9fab8b6e7f545bf5d.1769608658.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769608658.git.b.sachdev1904@gmail.com>
References: <cover.1769608658.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

STATMOUNT_BY_FD introduces the ability to get information about a mount
using a fd on the mount. This functionality is currently in linux-next
[1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20260126&id=d5bc4e31f2a3f301b4214858bec834c67bb2be5c>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 79ee752c1..d354f988e 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -24,6 +24,7 @@ .SH SYNOPSIS
 .EX
 .B struct mnt_id_req {
 .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
+.BR "    __u32  mnt_fd;" "      /* fd on the mount being queried */"
 .BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
 .BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -86,7 +87,7 @@ .SH DESCRIPTION
 .I bufsize
 with the fields filled in as described below.
 .I flags
-must be 0.
+must either be 0 or STATMOUNT_BY_FD.
 .P
 (Note that reserved space and padding is omitted.)
 .SS The mnt_id_req structure
@@ -97,6 +98,23 @@ .SS The mnt_id_req structure
 it should always be set to
 .IR sizeof(struct\~mnt_id_req) .
 .P
+.I req.mnt_fd
+is a file descriptor on a mount. If STATMOUNT_BY_FD flag is specified,
+.I req.mnt_id
+and
+.I req.mnt_ns_id
+are zeroed, the function will return information about the mount the fd is on.
+.P
+The fd can also be on a mount that has been lazily unmounted (see
+.BR umount2 (2)
+with
+.BR MNT_DETACH ).
+In this case,
+.BR STATMOUNT_MNT_POINT
+and
+.BR STATMOUNT_MNT_NS_ID
+will be unset, since an unmounted mount is no longer a part of the filesystem.
+.P
 .I req.mnt_id
 can be obtained from either
 .BR statx (2)
@@ -366,6 +384,11 @@ .SH ERRORS
 points to a location outside the process's accessible
 address space.
 .TP
+.B EBADF
+.I req.mnt_fd
+is an invalid file descriptor.
+.TP
+.TP
 .B EINVAL
 Invalid flag specified in
 .IR flags .
@@ -374,6 +397,14 @@ .SH ERRORS
 .I req
 is of insufficient size to be utilized.
 .TP
+.TP
+.B EINVAL
+.I req.mnt_id
+or
+.I req.mnt_ns_id
+was specified alongside
+.IR req.mnt_fd .
+.TP
 .B E2BIG
 .I req
 is too large.
-- 
2.52.0

