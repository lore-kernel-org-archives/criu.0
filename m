Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FDE221F06
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608943; cv=none; b=uOLsYGgvU/nh/nrxAJWENb2EHVGUHw8/g0G0FnDXcVz+FRCqqJsNnxslUc5+ovoCbpY9TFYtJKvtKaQw6tH1mXmBFdOn+OBL4y8eemJo0IDg9x0av4w6wnQqksSgzL/DQztd58T4DW8I+QGKmHDcZ0bpNnB19DNMAOYVdpWaGoQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608943; c=relaxed/simple;
	bh=hg3dze/I52MUS62c02QglYCK+BJ38AD4pFWrIXPQR60=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VMzgYqYO3W2QVA8aFLUDVc+YJCFlzDqvnrkDgLcFQqXGK+67SeLtr8ZTgIoc9l0oxtDXcOYDzqOVTdBUzqKuoT6z9uGgB6Ci73nPYJ/+fwpcDL2BXd4tWMWOwC3xgayoUy0CSX2tawU93lh4/J7DuSJ5hNWrXbp48HMkSujtbts=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=GGAzdgYY; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="GGAzdgYY"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a0fe77d141so40198705ad.1
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608941; x=1770213741; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=KljyJIEPvjTVewfxnvnKfcVWXcgl6CWl7zvYnVyl4qQ=;
        b=GGAzdgYYtjIhsH/itg4VZEaoMm2qkVkphbZp69P+oLsJ2r82vHdBdqUPHI/dNEL8em
         lG3YVxL8SH4ntmvosYxNUOUE/eCoeesAtyCJ/hLlUeom9Ci/9unu/b0lIiqnREODneue
         elGWgGIF7iDp43IgOs5NyB/iw4uwWrCP6JJaGfhU7zdrBHAuKUvOISOf5BFJXp5YZ1r4
         kk1wtGBLT1lZqLvVclCocVMga2yUsnq8cM64XD8owK1yxF/AjnAliFLYId5wXNoPkEqE
         I8BnVdH67bISmuSA1P+HbF8EzfgiApWYeW4gHy15cIY3wHzKx/6l7e+WeYWwmd6Hndre
         7gbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608941; x=1770213741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=KljyJIEPvjTVewfxnvnKfcVWXcgl6CWl7zvYnVyl4qQ=;
        b=muNazNHLvrQtn1WbBXPCevtoKsToq5H0JqQFh2u7yX6Hbmiejp5nwFZPtkq+dEiHKQ
         chipwEd44fnghPM8KdIqwf9BMfDlejL4SqWEO0zwV5ZPWVfIz2nby8bh+JmI7W3pvQT5
         RD0zM0s+Eizq6y/WllemF0J1yxfps0xJzZRYuR8YTRRyD3MZoN47w8MyD8/tMXHUIKh4
         AI5bK5FTdIOD9uKfdaGZypvhdH0OG3vOHCQ2tzVaKIx7Z/Cu4rdiVqu4Zh9Yxhj14IP/
         EjP15Z+n8TwycaQUfTEYA2TERXHKBaoch9Ae6e2pInThRU4AsywCPuxCbwQ1TdplTxB4
         Uq5g==
X-Forwarded-Encrypted: i=1; AJvYcCU543MurJ5q1n7GBy/Gn7kL13q8e4IwUyNQQk2TdGHmSKpaFamusGyL0diA1yC1KU5CfZg9@lists.linux.dev
X-Gm-Message-State: AOJu0YxLfYQSK01vTGwAaRhNBd0ue/yq/JXo+EH3gq5pp2Yhv6drF6ft
	VOP4xjTxm1DqUk9IjCtY44RAAYj0Wl+HaDpfgGsKymlNRyh8YQCbN1W0rc2sPxCJSkU=
X-Gm-Gg: AZuq6aLEpd/FmJBrMEA9FHUi32hunoALG9AfLw52cR2zTAHLcZg8DQdu6P3bEFfwnY6
	NZy3YPHUNyYnARvbu2wG3ezqjMfbznUyk/3MaJXoMVKY1HJe0auH/Ysit/dgm1I/H7oazPc9tWM
	tDJuJBMJj7rPpAYqpNbfFgOFzPHSCLH+o28EEucrCI/feNRALCCAbn8FOMKz50ZQbLgRSdqZ5WJ
	RS8U9BTs8hHWPGRLsVIunl0lNCQRE8IHnKHerp8QV5a7qnHSBfD5Yfm9uFyehq0eOuRwuwx1CDn
	CEXDhXOsSU6pjOFGw3dKSjBeJFh43ILoNUlYByZ3NR1s/VyRiE9YmgRwc5kHEKjSfArxAPK3muW
	dFmZbQ2q7AtR03vXlKPPxDVqW4rNyFTdRR4+BWN5VN5hWLz4megCvwFNVhxNcNMu7jrsJXFuUqu
	UVoHpd0p8xNdiUi3lrWCR87TnatsXjeHRZ5N0rErIu3VhK6TYrxV+RMA==
X-Received: by 2002:a17:903:1a6f:b0:2a7:5095:c92a with SMTP id d9443c01a7336-2a870dc6c2bmr57620675ad.31.1769608939327;
        Wed, 28 Jan 2026 06:02:19 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:02:18 -0800 (PST)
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
Subject: [PATCH 6/9] man/man2/statmount.2: Document STATMOUNT_OPT_SEC_ARRAY
Date: Wed, 28 Jan 2026 19:27:35 +0530
Message-ID: <60fa4a70cdd5f9591a20a17f21bc26c3f208814d.1769608658.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_OPT_SEC_ARRAY flag and the corresponding fields
introduced by it. This text is based this commit message [1].

Retrieves only security options separated by null bytes.

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=aefff51e1c2986e16f2780ca8e4c97b784800ab5>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index e9e1f28e7..4dc312ec8 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -54,6 +54,8 @@ .SH SYNOPSIS
 .B "    __u32  sb_source;"
 .B "    __u32  opt_num;"
 .B "    __u32  opt_array;"
+.B "    __u32  opt_sec_num;"
+.B "    __u32  opt_sec_array;"
 .B "    char   str[];"
 .B };
 .EE
@@ -117,6 +119,7 @@ .SS The mnt_id_req structure
 STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
 STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
+STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
 .TE
 .in
 .P
@@ -293,6 +296,17 @@ .SS The returned information
 They can be iterated over the help of
 .IR smbuf.opt_num .
 .TP
+.I smbuf.opt_sec_num
+The number of security options set on the mount.
+.TP
+.TP
+.I smbuf.opt_sec_array
+The offset to the location in the
+.I smbuf.str
+buffer that contains security options separated by null bytes.
+They can be iterated over the help of
+.IR smbuf.opt_sec_num .
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

