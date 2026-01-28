Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6992523185D
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608920; cv=none; b=jgKdz/qCfaLS0DOrntfRXJyL/9K3Ny31EuIZg8JQiikWHW6+dhYMSmUVXOkYBeaFTqOEXLk0GrgtEggPBVXyiS+bSWcp1Nv+f6HwF03foGmvcuphF6KrAi2lWv8Dx9uOtthAWE/RNRLrcKDx7u2fkGsSeUMsy5nf7XS5YLcmCJo=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608920; c=relaxed/simple;
	bh=I8hbxKTN5FaI5/Xk65nvlkJQtXY24fo2hQj8mR0PmJw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=pWHksc+SsBl+szVvXI9Dvyv+iFGFTMoszYs+VQJQFtH99sVyDs9xCZHrBAfsU+xAGFH996DYHJL8pnqHgKEXnRsTn7c3X9Lg8pi8NmpnE9bcHr4+hO/a6564sCdmxiJHVH09Z4Rne/WvK7e5RlbJhUO2D1aK0EvRHfxK9O0V0/E=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=RPbjTDcq; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="RPbjTDcq"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-29efd139227so48557445ad.1
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608919; x=1770213719; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=7ojsn4mbrZGqEbH1Ji2uXEq+5cIOso4rPJ/Zq6G+eRM=;
        b=RPbjTDcq/N23JmGI+pcyRZIKIAI6OrcS9jv0NYk6LgBQW5I3FP2y+5FaHCnu5MZJjo
         dQnLav183sJXb4TM4gfKDIZlw32DWN1VDLMFUFOWFaBuNzNLpWAdsVR21TezU93h5zm2
         0vcd9KwrAFKKyuwgd1hNiHRT5whYqQsv37KUXdPDZBFrUAPU4al7WNuJlZj28+dBL7X5
         wGYxhN4oxMS3N6/23PyyZ26Yy2TCtpP5AKMSmt2mThLTnbuka9DeF1pKVDW0c+7xJRLo
         ZxZmZS6k/YAz9MiGBpvrVXao2GRbHu+tX4qrZ+ikGt1HMzfJRozG8OHS9GUR7SEr8nOV
         1iFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608919; x=1770213719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=7ojsn4mbrZGqEbH1Ji2uXEq+5cIOso4rPJ/Zq6G+eRM=;
        b=hJLfpkRvnnaL4gxShiV6cK7mAuP64j4hulMQEUysVxVEp4ttehgYXa29JPhrZn4jpi
         GhdTPefUvEW0ZOuZwEZkeQQJWaaRqpFI+SeqbIvDOR0AXsIGWZNWCKLrPiDUXEncAoaZ
         4q6JwWhBtesLBA9HGjwCbh6nFwJ3UPwgmUsLUWZQAVZP6QhNsmR1qiOaDADWLeJIfwCe
         EJYBMz0sDlTrAXd0tImIhiDZYtcEInVAF1lvf8vlPkEkzJEBOsZkcKdLJJ0JyWlE90/H
         i/5BtltaRthQqQOCjbwCI+qNFnpk7zXamPEPuOiwErcJZRmuZk1C56Q338VwXWp/gzi5
         g5qQ==
X-Forwarded-Encrypted: i=1; AJvYcCXldiBMBMsQmYSlkNFhKRts0woZZW4ndyYLfdDKGPrXbWt9rH2z8ETzDNXeMFSSC0wUtq7j@lists.linux.dev
X-Gm-Message-State: AOJu0Yzi7iNFcWQEk6dQhpWmut4laZfmskv1DGMlr/3e6cP5IuwyBMBa
	BEQMK6F4eR8520mvNzVJD15JrskkuGrkfkocwuidHC+sDIOP2kVSD8Is
X-Gm-Gg: AZuq6aLOQrrm/YTFP7jlSJzSqiDjulMY+rw1fhCwvXiGj6ArD5mfg0clOupbayO3s8K
	N61ea/ZjyHdSQHoFeRgFiJXnIGHjQLV6sFvAVGpvxMIqOQYkCDfx2F7JM7iXTzPS0JmWaZozWp2
	X/xYr2xaKH4XhgSDSSnswJ2iT45XnBOsgwLatSGwRh3HkofTYUpk7DqCHvQqga7K57FIVX9Qp/X
	oRcqVJ4JHVGNYcRncNvp0hEH6tfU0qB5z5hoBGND+QVRh6Evh3iS1e5sNl72Udnif5KcR9Zka/b
	dy5gpYrFz/BY+07ycsVeGR+4kiFiXZr5ovAtaMii8QJLTD9IdkEAZc9+CpUrEReDMcdcUq3mxIB
	exGrAWzeH/G0mllDl0aZLvAObyPkUhZzPyXjqtoXJ88zN37jYrHPS9cguTN0lBCvZYyXK2AniGJ
	yYMsNEIEyNm9nNIF+qggEf5oWwZ4OBktjkT/EbM/wQgHc=
X-Received: by 2002:a17:902:da2d:b0:295:4936:d1e9 with SMTP id d9443c01a7336-2a870e3499bmr49437575ad.36.1769608918520;
        Wed, 28 Jan 2026 06:01:58 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:01:57 -0800 (PST)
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
Subject: [PATCH 3/9] man/man2/statmount.2: Document STATMOUNT_FS_SUBTYPE
Date: Wed, 28 Jan 2026 19:27:32 +0530
Message-ID: <70455137ab7d26ba2dec998e46a35ad8e41749f6.1769608658.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_FS_SUBTYPE flag and the corresponding field
introduced by it.

STATMOUNT_FS_SUBTYPE retrieves the subtype of a file system, useful for
FUSE mounts (example: fuse.sshfs, where "sshfs" is the subtype).

This work is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ed9d95f691c29748f21bc019de9566b698fdfab7>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 8ff01075d..462f6060e 100644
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
@@ -259,6 +261,14 @@ .SS The returned information
 .I smbuf.mnt_ns_id
 The unique ID of the mount namespace the mount belongs to.
 .TP
+.TP
+.I smbuf.fs_subtype
+The offset to the location in the
+.I smbuf.str
+buffer that contains the string representation of the file system subtype.
+This is particularly useful for disambiguating FUSE mounts.
+It is a null-terminated string.
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

