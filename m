Received: from mail-pl1-f193.google.com (mail-pl1-f193.google.com [209.85.214.193])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A6D2EA173
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.193
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672132; cv=none; b=flOnP5L/ifx9JDcTzaBXmaVke0p0dN6m6R9vuOODy9kvralJnXKu9GHrzCauGwIGGm2CxWKDwh6iHWQw8mtZ2Yij0zK46vswttJ+rQrxCrxNpMIplygv/6bM/YI4ZhwXaCwk56bNdbAoeKRrhOOBn8+JvZpLdEcKXnL/gZOBOYc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672132; c=relaxed/simple;
	bh=jCE7tubq+c+PXvG4Tvpi8GeCBposITj015F2+HwtN98=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hb/5yh9Y5X3iSLNGd1KeKmEF3SF7QZbkL+TOdRgmFWAk/W5u5ORirRrOKkLgEFqVHHZuT8KiZKY9B63AIkYqP4mKfRR14hJlD6KzqPXPyT+kkKyUjXOK94fKm9p4lYVkxICEOWarnCI/iri2XmAylru1dY/iRRk+FDwoh6p01Mw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=UsNhKmHE; arc=none smtp.client-ip=209.85.214.193
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="UsNhKmHE"
Received: by mail-pl1-f193.google.com with SMTP id d9443c01a7336-2a7b47a5460so28447045ad.1
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672131; x=1771276931; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=pJhFX73pl+it20AxSkcAN8QXPHiJ5dp30ptTXkOkhEg=;
        b=UsNhKmHEvZrgnq3KCHg1BWLIRGlQ8w4NVrz42C/DhNCYz/eXpwfi+HN1FiAdFhNQhW
         dEPb3dz4W7U3kTW8H09Q3ky5uhYKgfM1F4smJuvy1cvrdmfZapzxGsJ73hBkFOyUaWFa
         godtPqk54880Yk65qC/L01ev43G36aFZnWO9fA+MRg1/DFw+irdPvU7SunL1u8smEJYn
         8WPYr8ufWHRmV+V3WidqQrSq1MtbDK8cA7r5qLpbwFo9I+MJz+UOpytf5hikW4CLptRQ
         rfteXt4zneO+i1gLxj3YgPGwXF6+tSOj8Bf4McnrRBZftwrO9QkHmKVL8uNFIYlUs09u
         TEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672131; x=1771276931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=pJhFX73pl+it20AxSkcAN8QXPHiJ5dp30ptTXkOkhEg=;
        b=lfeiyjZRnGPD7UZM3/+8+kO9O4BQG+qVx07uQDwxhbEgHY7JN+Q4tda9IYtdF6idz4
         S9EUcPKuZM3/pc1MRPyPgRC1/ANjpYvYQpUdmsR8Nqnv0BnwaC8QORMjPXq6an3qczq3
         cB7dOvYiXcGKy3JcjHpwy0+54RuULNwjNty9hM1xoaxAX23PzvPEGwpVe09+ssllCYbR
         H2Yz79lSNI738+vZVYSg3tJMP/coU9wCcScqfzOjliHBfxMrgXP7cW7Zt+gP/SomagiX
         GJnlX4v9Bp5aTb97emsraFZ3JFZOcVJNBnzom3M6wjBMoNE5qVNPk/KQO0VRCMuwBpLw
         1gDA==
X-Forwarded-Encrypted: i=1; AJvYcCXQP7uKRXArIQ2gEMORoFOk3O8LE2sVC//o45SkFkhIL8RXZJHwEu4jStllfK8qQpc8fJCu@lists.linux.dev
X-Gm-Message-State: AOJu0YwJaftoT5R5QdbROVVOU0w8P2dKM/dcv0OW/embMSrH8vFepIDa
	1Fnts9KraYA/gucQ/y2RHcU+Ei4QITM6GWX1Y1ZMSiopDIuCfmOoi0v7
X-Gm-Gg: AZuq6aKufGvQHqH8WEXEt0Of7z+U8gYyxnSsb2P5SRw0uyFXsrQBA6EXRDp4xSuWjTa
	Yg449vxfq02Q3eIj2QOdYXRmkURfrk/UI3ePoqP/2hNZxNkrr2EG61z/Q5HGbCvbkALo3WaT6be
	b46zX2bfnaKDggi0RQU5AtzGR+PMdhyrep7/dM/TO7GlQN1KRbp5HUG8YpUGBRTNEKstEaRJeRb
	PCWvNhand3ZvTH/mvDQV4jyAHUMWAW4bmTW1wY5gZZhIXzOuRemj4X2CKpLj0oTKKQgQaxBYD8D
	PkhKM2To31M1531IKa8LW/FUPQjgIIl7HL1zPPSft+hmdxcUokeNiAi4XojFTFmaZw+w3M8K+Kr
	hZhBgNBHIj57GlLpA56wYG6faZwwxo3CLutAj1TjhuEl7K1/ZZbft5l8ofGcBDxWDcsaDOohJaD
	rlO4dwC8ObO6xslTsgJSyaDiz8+ZHe35dUv6hfC3alRys=
X-Received: by 2002:a17:903:1a6f:b0:2a0:9934:a3f3 with SMTP id d9443c01a7336-2ab0fe74d1amr1039005ad.24.1770672130584;
        Mon, 09 Feb 2026 13:22:10 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:10 -0800 (PST)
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
Subject: [PATCH v1 03/10] man/man2/statmount.2: Document STATMOUNT_FS_SUBTYPE
Date: Tue, 10 Feb 2026 02:47:36 +0530
Message-ID: <ca83056dc1c01bbccf63ba6e046fe2db7f0ed5d1.1770671863.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770671863.git.b.sachdev1904@gmail.com>
References: <cover.1770671863.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document STATMOUNT_FS_SUBTYPE flag and the corresponding field
introduced by it.

STATMOUNT_FS_SUBTYPE retrieves the subtype of a file system, useful for
FUSE mounts (example: fuse.sshfs, where "sshfs" is the subtype).

This work is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ed9d95f691c29748f21bc019de9566b698fdfab7>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index fee37069a..b24b4a5fd 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -50,6 +50,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_root;"
 .B "    __u32  mnt_point;"
 .B "    __u64  mnt_ns_id;"
+.B "    __u32  fs_subtype;"
 .B "    char   str[];"
 .B };
 .EE
@@ -110,6 +111,7 @@ .SS The mnt_id_req structure
 STATMOUNT_FS_TYPE	/* Want/got fs_type */
 STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
 STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
+STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
 .TE
 .in
 .P
@@ -257,6 +259,13 @@ .SS The returned information
 .TP
 .I smbuf.mnt_ns_id
 The unique ID of the mount namespace the mount belongs to.
+.TP
+.I smbuf.fs_subtype
+The offset to the location in the
+.I smbuf.str
+buffer that contains the string representation of the file system subtype.
+This is particularly useful for disambiguating FUSE mounts.
+It is a null-terminated string.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

