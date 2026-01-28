Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C39023ABBF
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.196
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608955; cv=none; b=cdBtNSeOyYsnpZ3UwSmNE9rbwrEIv0C5axkgXUdXsyF7JiFizzlC82lBcLFPmzhQpxZpPwiNPPYE2WYLycOVrQVPalpFtv1RVNiAa0GM01kResrUMv6SZV7ZeWWYreD334Ub+5K6RECzb9TCL6VSxyVrnseWxXrVqnFmtKsZasA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608955; c=relaxed/simple;
	bh=+KCOXpuTxCo3qjLt7jq+6fDxxqznx5V0fvujgM+YFbU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Q4R630Eka27nQ8PNmcZ+t8H4GScrYjk5SIM8FJjpEIrlfKv50cNF3cpldv2Fhj+0t/TFSqhk4bVZo9gto5EV73ralPHCNnOnn/6HaBJMu5jdou2J+J+oPXdWlN9zlHZIamItZfZoVwO7PGP7rEcjASF9PHP6mYYSzCLI2VytaLk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=N6mkaefI; arc=none smtp.client-ip=209.85.214.196
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="N6mkaefI"
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2a0fe77d141so40200255ad.1
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608953; x=1770213753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=PKD59H9k08a2+243gLvH5N5yJoMzhWSBvqPqgBJgEE8=;
        b=N6mkaefI1D7nYOrq/z99BUyyVLGuPjYNBZq7UJW5y/sgQ/CpBrGUzSiWp4kPKG3KeG
         22zj3ASuSeTV7sVl9i6DPbXX6vtT6GYMvi8V/HSHEgvHSO/Y3ZV4ZjQgZP9+nrD0a7Oh
         DCNCKE+Ps+Xh9HKYqiMIFj8QwfeqFgIy8zJQgHo00RauhlL9/rp3kxxMJfKbmcqkcg0I
         j2DycBOl3Xr7qNXhA+up7HLcCz6+5xPYriIOLpQijPGtPkdFTBFlC/KRsm6UWP+SBioQ
         X2Y0sV9YTaBnoprw3D3TD/rJHvaHTa0BeHjk5Q+prmO2ztK+D8z+8zJY9L0ahNOi4ocT
         0R4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608953; x=1770213753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=PKD59H9k08a2+243gLvH5N5yJoMzhWSBvqPqgBJgEE8=;
        b=fqZLEJ4HsL8t53s9PgUiZcFJZm2bddL+5n6U8aOYQuhHlAVwLhziCZs9lwJlv+XttP
         50PnXX5B3CDRhDEOsW7WOa2mTQ+EbChGBiJhkJCLlDKSUlVubxSSGFB61v6E92YwfIWJ
         p/YS9Px/EV1DCIObiwwaIDt6Enuju11s8ymdoSsxPleODdNru0tvvykPp6Ho+lJ7lM4K
         JpMV7y8YkQ5b7XAPE3riUvr9i4nrv8l4/2wUJePibSkoiJmpylDD2su4J3ObeFipaJFp
         mffmUCmuGoAcPlyCvW43e8nADq8BB6aIMJJsYozY+k2R4xVbbBSQk2kLN/g0jus5RPFk
         EXxw==
X-Forwarded-Encrypted: i=1; AJvYcCVrymnMXsEO+cV3XauMLA4IdYAb25kv+f9+KtsoC4ZyM+smjeeSQjHoHTfwlR5TpMze2KsU@lists.linux.dev
X-Gm-Message-State: AOJu0YzHUG+0Q/pKs562lJ8a42PMLh9zioDGv6RRe6b3JYbbcU/1f7SL
	iEXvdSI3LqdsHjnevgNWujfHWNqz/4Bj5s/NoKNPdIEUcsaswyDw8+Z1
X-Gm-Gg: AZuq6aLD4NqQRABHRCcAEF5STBJ0Ab4eJFVC3kNJH3xr9JMmqgkYlyDsirkjKUDJmR2
	dvIBe64tkvxWnFmVQz1PfOa0O1wVUKlZrR+YcjwLRXp0WcEdvltGdez+M+X8KaudCBfL/AFXL3E
	ssLciccBtaoemWyehd6alv6cxnUcYZsDbmZysGpPxlZfiKxFS/2zljOo0o88wloySjNsrp9F0HB
	O2PwvKXbInB8BHiUoYed4IPf0NEbZpff4GWNUTvl/RIGfKVJ9cZTlsimSlGzB8hqV2KGCclI9Xf
	C0zuK7hS8dypArUKJ1IfBpletRwgD9WOgo+3w3Yn7s7BL0wvq5ws99LZJY09HU3LmBa7E4AYxAb
	89zX4zZgIMZqOfDu5UTVhFr13AGjMEEfxEs6oVO+ValZekC7dXXonWfDwDf9NuXKKYL548fBDIm
	DgwmoNkCSyG5uegWjXTXsm8GHnorBzwXGZ30XrvtrEsXY=
X-Received: by 2002:a17:903:384c:b0:29b:e512:752e with SMTP id d9443c01a7336-2a870dedf9cmr62133545ad.47.1769608953276;
        Wed, 28 Jan 2026 06:02:33 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:02:32 -0800 (PST)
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
Subject: [PATCH 8/9] man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
Date: Wed, 28 Jan 2026 19:27:37 +0530
Message-ID: <d0813bdbdd231e41f323aa2c5a8417d6ceb69348.1769608658.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_SUPPORTED_MASK flag and the corresponding field
introduced by it. It is used to determine the flags supported by the
current kernel. The text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8f6116b5b77b0536d2ad7482ee42bfe58b8fac01>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 4ae609818..79ee752c1 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -60,6 +60,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_uidmap;"
 .B "    __u32  mnt_gidmap_num;"
 .B "    __u32  mnt_gidmap;"
+.B "    __u64  supported_mask;"
 .B "    char   str[];"
 .B };
 .EE
@@ -126,6 +127,7 @@ .SS The mnt_id_req structure
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
 STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
 STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
+STATMOUNT_SUPPORTED_MASK	/* Want/got supported mask flags */
 .TE
 .in
 .P
@@ -313,6 +315,7 @@ .SS The returned information
 They can be iterated over the help of
 .IR smbuf.opt_sec_num .
 .TP
+.TP
 .I smbuf.mnt_uidmap_num
 The number of uid mappings in case of an idmapped mount.
 If STATMOUNT_UIDMAP was not unset and this field is 0, the mount is not an idmapped mount.
@@ -340,6 +343,12 @@ .SS The returned information
 .IR smbuf.mnt_gidmap_num .
 The whole range of gid mappings must be resolvable in the caller's user namespace.
 .TP
+.TP
+.I smbuf.supported_mask
+The ORed combination of
+.BI STATMOUNT_ *
+flags supported by the current kernel.
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

