Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17D034F270
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771913; cv=none; b=tz4g01aAg3FhhWn7IAQdXvGp88mLzXyC+HEb4eKlc3Xu7ICgZmS6vN2ycxwEalH+kJy+of5sjl8rXdGeNvpt7Gs4rdzsL1F1ClPm8fk+c3kXM7hJQEPV/YjtU1xpF1Fd5lM36+/p6oIht9o/7/p1sPOHlz+z0SoZKFwIbuiQL1U=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771913; c=relaxed/simple;
	bh=eNaKJZHzVjLsGR5iFJQiDFjUe27aQqhzEkgCjMpHl2U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DDm3owsH2L6NH7aU7E9IsSoD6mPIY3MsHi3++6XqZAe8WMNHtiQa+HiQByP3AsNKrzqIFfCUXGrJqIi5g5tkEaC1Q91dJtl6ukYLXuIBuacE180fAukZSbRbIw32fFwccfBQzLrmd5jFWlq/cMxkr5bt5MxtbjeJpy9C7Y8xSGY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=LnZ+nvqK; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="LnZ+nvqK"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a8a7269547so34370665ad.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771912; x=1772376712; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=U/8o4ouZ+M7Z2mWv3VNB85vyrkqnyACj8Idb9OrxHCM=;
        b=LnZ+nvqKqqvuK0MbeYTryA6DFl43ozlhhdnRhjyM5H2CGGaImV9lpFFYmC45ygIO1H
         a76KlASwwFVPE8OEmTkPaW407wRfUi9fNP8oqEfuCZUYb3wU2lfCw12iFaEpxSMGFUhw
         mV3QHUukN4cfdo8FECXeINtwMACpFzSHbg4B6bePGA4toDISf0L9raRo3ab7hYVmAJZO
         xzeU4DFHFJVEvsUqatosQWSiHlYGunTE+YVsiaLhcamYWDmjtx2sjmReY1zq4xvaDt/o
         js7+fnFSMYpfaU/Rj0fbpJ6ZZFqptHfDCA/FC19liYYsrA5rAwXg3lDXsmuvFKBqPNeF
         v38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771912; x=1772376712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=U/8o4ouZ+M7Z2mWv3VNB85vyrkqnyACj8Idb9OrxHCM=;
        b=Iogds5wvHo7RCOisIM5R2GJrFMAneKw+j+mF8VnrT5fKlTkpX09YasIW9DVa6UZ59X
         iw1Fj1cgQPVTGvHl/4KFN7zQYML//tFTj1YJ6NFrwGfXQksgeMHPPVSwJ3o0fhqCDSEo
         mZdA5BcYIaLZ3hv8q7YcXaCQc2mIK8yUvT77fkpI4R0BlWh4zzyO2tZkAv3K1rRaVTkY
         S3J7VNXuelOthtrZ8KoZ9ytRJ+pv2X3oiQde1Kc81MXpKhEuTSJYuYB9uiUDxffA5na+
         t5iJmGSerY+Wpz+2Pt1tnnbuWEQQaWCN/51qHX7SdKMrOTG9Wbw5VoF10+Pza7xMWVuY
         ncbQ==
X-Forwarded-Encrypted: i=1; AJvYcCWRsNoMQqIxfDJ+AAReAnMgwd6IXXeQMM4w5lGS3NM2gPDqCY0mAegdSkHdMEywDI0Ey1sl@lists.linux.dev
X-Gm-Message-State: AOJu0YxodCRwul+G3I0FBMPcIP0ARSVeSeJWtuA1pXXMmo6afqa/uBRP
	YXxGDkwZLg5btlyTKAS40HgPMffzXj9SPLvRF2bCtfQwIWNJYUewIkyR
X-Gm-Gg: AZuq6aID1CXncArKYeEJvsilzaiSkj7zIpjAkCYapqJcU1KVAAc2O9bIgooohSdgjNi
	iLtlkTfGSjBsrsnzSXPEH0OFlE0FkMv2dLLF3KjuQSL/HQqcUfVG1txFVQl3z4q1wWkG3w+d+GY
	aKLk0c0lNpGDqW4sLhDSTDYPI5B6Y86/sK74s0+PuKih0ck3BmLhmL7oC9Pv5wsbOtRNWvF75fX
	FJd7FNAXG5mmpmO5UPUXodb+e2dlIhKISAaDmOQpI2JRU34EOIlUxAPzl2dKKWmEGRU0Ksp7KNK
	lyCQkhy6Vf1pGGoEs5A7wkdQ1fAdzo/oy4R5Z/di8V7hvwbjeXdNhYy868UJlfnBALxgLws+s/O
	UoL+X2BHolzdElbDYL1j9fFDIrj+JjCNesZnDytvgC6c59ZtTxtbglaRBFl/6j2uEkeVGI76Qrk
	QmNOMp2fM9fSODG2mwJzJ1prY/yCALV0CJAeRKDYNTPgjbBhFa4eVEQtI=
X-Received: by 2002:a17:903:1a4c:b0:2a0:b4f6:5595 with SMTP id d9443c01a7336-2ad7455a038mr52643795ad.50.1771771912018;
        Sun, 22 Feb 2026 06:51:52 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:51:51 -0800 (PST)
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
Subject: [PATCH v2 03/10] man/man2/statmount.2: Document STATMOUNT_FS_SUBTYPE
Date: Sun, 22 Feb 2026 20:15:53 +0530
Message-ID: <82e6babcdac48155cdb64c6f4b98c058e6f19060.1771771560.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771771560.git.b.sachdev1904@gmail.com>
References: <cover.1771771560.git.b.sachdev1904@gmail.com>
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
index c2682646c..29080246b 100644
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
@@ -259,6 +261,13 @@ .SS The returned information
 .TP
 .IR smbuf.mnt_ns_id " (since Linux 6.11)"
 The unique ID of the mount namespace the mount belongs to.
+.TP
+.IR smbuf.fs_subtype " (since Linux 6.13)"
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

