Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFA978F26
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771907; cv=none; b=IrXg8WsBzgfKjBzP3agaD66w12zXLyTf3BbwbGd1ntqZEzVGKMSQ/6/VgKvVf+w9YIQCgdtxnUlVdANNGoTO8/uNZgJQM31kplVL5rHUmN/2PnQerNR1M4XyhJR1VG3sitOW+unyNWh9MjMr4Zb8eR+04Bi4T84XBwi0/Wc3+p0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771907; c=relaxed/simple;
	bh=ik69i4AJ1oDo5QndHReGW/o+W2D62IkJg/Ck9JfdvCM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JpaVwQuDDQmTyZ9HXRh41jjXMEZdOX6Ey162vEytiG73trRXplPYzLhilBIvNnV8aX3rL1SW0D8BO9ZmiEXn7Vi2e2imITGCtj/QtqwJwRq6e15H+sc3LaiG2RO4ViynsK2x7uK0uFiFCb1j+yLuA/zXWzI1Wv7rehjivtuJWEo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=f+iuM74p; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="f+iuM74p"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2aaf5d53eaaso22671855ad.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771906; x=1772376706; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=IRyxYq0qVVO7CO7FGBKulkJUG4d+8LPuPOxZVf+ltlU=;
        b=f+iuM74pW+qH7BkuX/yAWu94QiMic2OIetY7G+ATnPfK+TK6h7YE9HaV0fbc8ITHKQ
         mp23xmi/x7mZpbMuJVjzrh5/BW7RPlYr4FHDdfeDVIlvKLRqkVoDEk3dOg34o3QXhgr4
         nMBcAbXdxnTA+95SdwH9gPDCDPlYKmwmWX1oiyjuRKqv9zhnSs7wUT/xf5WXCzITx9Av
         +itld/oSKGPrxkpcjqnRNRokBL/tEX36yb/paHQflNCjL2mhcxH5t9LD5pn/6T655Jk6
         3U2ErE63SR/8HOJ+Fhh2CqOHmpAWLANwQlF3ZDDvRE7UC593KRgqPvBJRsAkqsCYe7jO
         qRNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771906; x=1772376706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=IRyxYq0qVVO7CO7FGBKulkJUG4d+8LPuPOxZVf+ltlU=;
        b=AmoPgPvY2JxmU4ebOpKcxW/zrZ0hwBCaDy7hcJ6xaEeL7GUy3lDVgV5JRlAUKxuHAY
         bVeHzuwJ3lPE6nt8oLOWRjO0yXYPYQs736m2KyuONqmVZIx+rZKhn6XFjuUxSPZ7M+C2
         vPsWxoTnMuo7YycJhD66t0GtOrPVdIK1E2lwH51yIApB7PCG8F0h8e1r0+axPFfKZQfc
         hFXIBfGO9+i7uUvZ1U6gashZk6AriiRRz6cEnBZ+uVdYfaR9pDJn8KF2afG/VZUhjqjm
         qX4RTphUtrrUZhonFUQzhr7x8b3p8Wz2rch3d/JTEs8n4Mmfz/GBhnnPthPXv34KxQa7
         AZqg==
X-Forwarded-Encrypted: i=1; AJvYcCUb0gA0nBd3CNrz/MUZLsGK6DC8fEP5vGAi4JjXT488GbK4q2sq2v4vGjqe+d3DZIBiuvEH@lists.linux.dev
X-Gm-Message-State: AOJu0YxCyMCGm8QMnOCYNfrSEIU3wk1+JkYpd8iNA2z2PAdXvLsP/19Q
	mCLSPdgjdaWNSdJe4cClC1HnBlnoiX1taoc6l0mz5l0f0/2c1rXyEQkU
X-Gm-Gg: AZuq6aI9GTmaeoi/EMmQECqSz3VJTeixA1CTJP1y0yBgXCo/PlS0BRxHKWJ3PCq+1Be
	Ik/x7zBlLib1/gdGswYgStdWNSvEAE+3dMshAtQ9Fii9rbd4JEkjr1bZZ92ZGNC9EOs/WXnHOz/
	Injs0P60VnOFiyuH2IwJEvKpnhbZpgCs+iRprpVe8bSjmd51aUhE6fPUb4IL1Q5l5Uo6vQF5bks
	TwCycAl0Ys+rWRhDCLbbNRJcd+1+mNepFnguqhP69g/ZbKgCP2TDs8eWl+zSKVRZUiiX7Fzwlq6
	YShjBo3/CuFJSMtFXRTJZTN8dCYi3vciB/dG1R3i543ckwUImz5arx1rRkIAZQZwQgT0EdW1AgO
	4ipsrbqQKzJkdlK2/RWvhfxaMg/KJaYa3i4IfjCe68DwBlPFGBIN8aoA/nIteDVA1bW+99OFDDf
	ZewZJ83b07amzky+2eU0o7YU7CDRDDRcGISu2P/sr1u3Cmos24hBZnHSKg/8BMpTGN9Q==
X-Received: by 2002:a17:902:fd4f:b0:2ad:402d:4dc6 with SMTP id d9443c01a7336-2ad7453d922mr37870935ad.37.1771771906213;
        Sun, 22 Feb 2026 06:51:46 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:51:45 -0800 (PST)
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
Subject: [PATCH v2 02/10] man/man2/statmount.2: Document STATMOUNT_MNT_OPTS
Date: Sun, 22 Feb 2026 20:15:52 +0530
Message-ID: <24ba21cad0766cf8c1666b85684eda154acce16b.1771771560.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_MNT_OPTS flag and the corresponding field introduced
by it.

STATMOUNT_MNT_OPTS is used to get all mount options on the mount
separated by commas. Similiar to how they are displayed in
/proc/[pid]/mountinfo.

This text is based on this commit [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=f9af549d1fd31487bbbc666b5b158cfc940ccc17>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 4ffddc43a..c2682646c 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -31,6 +31,7 @@ .SH SYNOPSIS
 .P
 .B struct statmount {
 .B "    __u32  size;"
+.B "    __u32  mnt_opts;"
 .B "    __u64  mask;"
 .B "    __u32  sb_dev_major;"
 .B "    __u32  sb_dev_minor;"
@@ -108,6 +109,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_POINT	/* Want/got mnt_point */
 STATMOUNT_FS_TYPE	/* Want/got fs_type */
 STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
+STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
 .TE
 .in
 .P
@@ -160,6 +162,14 @@ .SS The returned information
 structure,
 including any of the strings fields that were filled.
 .TP
+.IR smbuf.mnt_opts " (since Linux 6.11)"
+The offset to the location in the
+.I smbuf.str
+buffer that contains a comma separated list of mount options,
+similiar to those in
+.BR proc_pid_mountinfo (5) .
+It is a null-terminated string.
+.TP
 .I smbuf.mask
 The ORed combination of
 .BI STATMOUNT_ *
-- 
2.53.0

