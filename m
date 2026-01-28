Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E424C219303
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608905; cv=none; b=ME5WuoXMgSEqkkRbpNN8bDBPtyX/YGi+1uvRIj/2o4s9CwNsRGYaq9rGgJ0HF0FqbVATsakjxp8LH2edtR2JcFi5J+ipg0olsMqGaQBtUamJ9Lg416/AB3HTmms3G2dY0QCI09C8RPWz8kjBVJnf5n7WzBgKl70OaM7yynjE3II=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608905; c=relaxed/simple;
	bh=yOFbI57odM2RekiXxfjeE1nSe+15SFpMiPDdK9F/iDM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aKAUVm1SZ0KTnk0u47oyJdPWkhsEO1YLwRG/2pvHoocA5CuLGaXlynZy4ykbwlDDlONbGTIpBfNLoruGG6We3N/AEa/ySUm0RkfC+WWfJs/HXCYzy14v5pXF5MbKKtBRewiNqsVPwQuF1rRnstKcINmrq951E5qp8q1jo4NBIuc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=KiCW1Skh; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="KiCW1Skh"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2a102494058so4655135ad.0
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608902; x=1770213702; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=PNJ7IhBUFUJXZrMMRldRjDNnLtmAdT5jjLs/YEX8fcs=;
        b=KiCW1SkhQAVdxciMfxL5p7rB7WhlRfbUy/VpC1rK2GOm+on14cjH7+HoksaLEqkTri
         PgVm8+qR3DlEgiCkL9NlSUeAAbA0lVkhjEC87yvtcC6NhFCt9ZoBVW0+P1CAe9naY6aU
         nYu0/1y5RC04mQopR9MlUhlPfbQr9t2V7HFed8KgPjvxDP0MmVp1Hau3ZYqOgwL0NDYL
         gPU+EOLXSliFuSVMUqMMvWQp81sIQ7AnVelIG8b7sPCM9Afi72Nrn0aaHK2tJGabV5S6
         QxCYVYSQrR1Lxedg0GVAOFUbnFOXJt5g7Sz4jU0U2aGrCwSLGLhcAV43rjZhWOFF10sB
         AJdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608902; x=1770213702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=PNJ7IhBUFUJXZrMMRldRjDNnLtmAdT5jjLs/YEX8fcs=;
        b=Y5KRWqR/toUcqG5KdISxsBAPVgliriSast2K+YQRRxxZiZLYcJWmQII+99ypjg4+SS
         F5OX/nFB1c8uq9Id18c2kqIGJh+gMJ5HHzmhFHqJI7lnuZJdSf6xCVv5LtDAOrENybJQ
         BrZLBOSidRLwWTqHhdXZk9Sro+WptMugT8sin1zJ4yUv6b8+XjB/AGe6PnLYRiG3hqYT
         x2mwnNLLd7826IN1ZuJFU3so0GwCm01taKvcLp1eZTiutL4a+Oc1KFoBMgp1zg/qDSQ+
         5x39hokdjxhgWHAK+TpAmsfh6Hyy+fRuEjrhqGChWVUu/1bH/DXOGz0YVzADFGFdLLfG
         qH8g==
X-Forwarded-Encrypted: i=1; AJvYcCW8YkHt2TjzWb0L/jHlKTuIP/d4zX9z698fWB2vcKI00ppYUyq39BTPDKHLmFLrZ9eqZhPQ@lists.linux.dev
X-Gm-Message-State: AOJu0Yzql34vEfkD36axE8lKmO5uNztIHLKxS+6xTtm73HRa9ZJmYL53
	hYd0tJgrLe64KKl2YvawDAWhqo3rEC3ofLyxOioNKGwvLowCdAvnkvoP
X-Gm-Gg: AZuq6aJNcPiPpUEHfOlVIR6xG7AE3urPHoRgyPRpz6fQUU0aiAa1zpvs1zY3ycFkIq2
	YgbqkAGksClUWRFKXc17MiK2mANKw0xYieEOGkZXBdYeY2GeTMaOlRLozNG5DQhQVyv94wwHfGT
	CKOHzQ27SVBQM3wIVGFNj4enmgauVXYvMnYZ4KDyLFCHBwiXEIsROFEGzT86gG4MPH0aQrApVBY
	e9SIjreXDeRqsn50yrWsmvhZ+xltshKFw1FkU/W3wHZRcR3dBS1dVHEWA5TYIiP3JifJJD8BWHk
	+/4NpN7nmuOvJwv7Y93n5LuBFdGlxKNfN7GfDz/sguvQ2EQjf2nq+HbgZqlqAhXHkrILeKPTYEV
	ce2IfZcoXZYIUdtCutQF4FwfQRWm4iRZPoHoLZmlLVVg3CRk5Vhoy61dVN0CW+0si9vVepgCJuQ
	PJBVZdggt+9HCRSfmt234lp3wFVhmC9v/Ia5ebropZD9t9BLVA7Gv59Q==
X-Received: by 2002:a17:902:cf09:b0:2a0:9a3b:d2a4 with SMTP id d9443c01a7336-2a871272221mr55099545ad.10.1769608901621;
        Wed, 28 Jan 2026 06:01:41 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:01:40 -0800 (PST)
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
Subject: [PATCH 1/9] man/man2/statmount.2: Document req.mnt_ns_id and STATMOUNT_MNT_NS_ID
Date: Wed, 28 Jan 2026 19:27:30 +0530
Message-ID: <b312000a204c408f452757793c12e65be510cb96.1769608658.git.b.sachdev1904@gmail.com>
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

Document the new mnt_ns_id parameter to struct mnt_id_req and the
STATMOUNT_MNT_NS_ID flag.

req.mnt_ns_id can be used to query for a mount in a foreign mount
namespace.

STATMOUNT_MNT_NS_ID can be used to retreive the mnt_ns_id of the mount
being queried.

The mnt_ns_id parameter description is based on this commit message [1]
and STATMOUNT_MNT_NS_ID text is based on [2].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=71aacb4c8c3d19da053363a5fe7538a8af082d56>
Link [2]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=09b31295f833031c88419550172703d45c5401e3>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index cdc96da92..8cf6775ff 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -23,9 +23,10 @@ .SH SYNOPSIS
 .P
 .EX
 .B struct mnt_id_req {
-.BR "    __u32  size;" "    /* sizeof(struct mnt_id_req) */"
-.BR "    __u64  mnt_id;" "  /* The mnt_id being queried */"
-.BR "    __u64  param;" "   /* An ORed combination of the STATMOUNT_ constants */"
+.BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
+.BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
+.BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
+.BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
 .B };
 .P
 .B struct statmount {
@@ -47,6 +48,7 @@ .SH SYNOPSIS
 .B "    __u64  propagate_from;"
 .B "    __u32  mnt_root;"
 .B "    __u32  mnt_point;"
+.B "    __u64  mnt_ns_id;"
 .B "    char   str[];"
 .B };
 .EE
@@ -59,6 +61,9 @@ .SH SYNOPSIS
 .SH DESCRIPTION
 To access a mount's status,
 the caller must have CAP_SYS_ADMIN in the user namespace.
+In case of accessing a mount in a foreign mount namespace (specified via
+.IR req.mnt_ns_id ),
+the foreign mount namespace should be child of the current namespace.
 .P
 This function returns information about a mount,
 storing it in the buffer pointed to by
@@ -102,6 +107,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_ROOT	/* Want/got mnt_root  */
 STATMOUNT_MNT_POINT	/* Want/got mnt_point */
 STATMOUNT_FS_TYPE	/* Want/got fs_type */
+STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
 .TE
 .in
 .P
@@ -130,6 +136,14 @@ .SS The mnt_id_req structure
 as one or more bits may,
 in the future,
 be used to specify an extension to the buffer.
+.P
+.I req.mnt_ns_id
+can be obtained from
+.B NS_GET_MNTNS_ID
+.BR ioctl (2)
+operation and is used to specify a foreign mount namespace in which to query
+.IR req.mnt_id .
+.P
 .SS The returned information
 The status information for the target mount is returned in the
 .I statmount
@@ -232,6 +246,10 @@ .SS The returned information
 relative to the current root (ie if you are in a
 .BR chroot ).
 It is a null-terminated string.
+.TP
+.I smbuf.mnt_ns_id
+The unique ID of the mount namespace the mount belongs to.
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

