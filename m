Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709862EA173
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672143; cv=none; b=t+djoJ6iMx/+pHV3qcqiJYbaxZcMp/0ouoj3PwzxLk4v5Oh1ikQyGm6J4h7DHQ0axXxQ59PkNGkY1k/sEULeLIEIgtS73q8V9M3oS1YEbtAr+5XFpgpX11o90naAkvgszkAZMZXDlpedtWoMuk96O6QK98XoyXGfVd7KP6SfS38=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672143; c=relaxed/simple;
	bh=GnE2ZjFkUGI7j3Xz094Yt+PDehNEeG6khGS29dqCxi8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fEoYbFtDmCruR39BeSa93bLallZ31f2LLkpikrd6FTCMZ6JCNmuJdZyddArhVhTFaQtKQ9GI/yaB9f504rb+wHt5xr9BlNCH8OeOVYDe33fEiu9Di1wrL6tD9EQ/+gNpFBQ2SIt8IK2/83ZLbiDShUQVbqqc4ZXt2PF9sc1xcHM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=iSrrcxRr; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="iSrrcxRr"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2a7b23dd036so16411795ad.3
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672142; x=1771276942; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=0hNrtZUpDDOICmNPiThVP1xpdYzQmeKBIBi4TifeyFU=;
        b=iSrrcxRr58LfArGfppaM/1O/V/fKbo9mjDe4xiGNKq6gw72oYFpOVBTDHTZQJNWaiK
         +iJeckUxSNcv0/8Np1hdHNPTgzODqdJi8E3Olswdcw4ekORnpRkQCw7qzNG7AR1vZwAR
         IVBVUt/7u3nXGdmPOyk6TWqQc/eF/ReJpm7TeUtRPz0X3QK7SClqUco3tt87cYw1PlOJ
         Gv9TO1E2HuTiAIwIUyzFoaIL6AaFg3AhVCQQk2Ev5sZ4FBiDRg0AY9bJSsQIjIQB6ine
         lKj3V3RfEWZPnIRMlg2qXU6b33Zb12jUu009O01bXWvzvmBCvExn4FiR0VeqsBAmRVvy
         VFog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672142; x=1771276942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=0hNrtZUpDDOICmNPiThVP1xpdYzQmeKBIBi4TifeyFU=;
        b=RsdcmQ/nNfHi8vxQWiLyHoyjD9S8qBQASf8bixliV/dlEQWvQ58uOeAzYjIYvhXYr/
         nsfw1jsomt3NuAaeBvJwp1crssg7jr3kSmOElxERFH3U1fBAzEY0t1XYnr1ZePhfbUbS
         vKl9jCl65JYBC/7o+yLP/8et/2Cm1cZBCYsbwAthuEdjLBqRGp/41+40XqNtS96H5zs5
         8Ih/9auP4Hl5yDbz07N0swDijr4YGeMQiXrDJ+3DHiQwcYlO5/iPJY7FLWugPH3us26J
         oAfzX5mZQUQcW082o+bMJ2fyF8p7shNWjp42tETzurH4D6Lmgaria/6P0NjXTZre74Fy
         akwA==
X-Forwarded-Encrypted: i=1; AJvYcCV61KgYmkMc7gFLdGvXVpniAoxh4G+NFuX5DN2rtn91t9Z6nVJV2T3q3tX9e7z7IwrCXtPf@lists.linux.dev
X-Gm-Message-State: AOJu0Yy45i/CQFullmpllEVTP1EZIv/z5dwwQPyIMRjaBsv/9eipLM/d
	/HhTqyrTf9DuJayhm6VzHFqp7Ypirprqw8nIltXL7UN21qhh9nWC8iqYtFrXunztZIPfyw==
X-Gm-Gg: AZuq6aK2238VlzFhLFStvYB2CDQ9fem7Ly7Ge59FMk2HgwWKfHcS/fsAaHOJ5ITBSpV
	eKdV6pAx7+zXlw71XIiRa/s2B3mfShq3wqYGY/XPfgBk2u4pZxkQdieKndBaZtMI7ipVvmlPnG9
	j+11Pb9CixngxLouWfgrBIC4aXx4HfWmNL87yShK5xtF8Gkx8jYeIt1LH4sdPZx67k8CBuBQwqP
	dZaar/6mfzWhT0+GVAO40PDoUtFjUcXA1CzzMyXsxfvlQg6HGBLZwi9FdWoORfTb2gAXIF4IO1K
	dfFdTqQgLpGWxzut4pVCskGSq0dZ3z8MweCxT+q3UV+NtHS8hvYDSqlKgzHyNvkQ62Bi6omaW59
	XwsyBcu72TnjY8q6YwXh64p/1GuuytJN4+exgoxcmXhinU/jjoOE0WaJGskYIGEVrJWqWjEOY5j
	tWvsODb1H+/zc9D6a2gR+IOGfxB+WvAkD2vs0KZDccQ+A=
X-Received: by 2002:a17:903:1b2f:b0:2a7:9163:8e68 with SMTP id d9443c01a7336-2a951609173mr131094785ad.6.1770672141842;
        Mon, 09 Feb 2026 13:22:21 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:21 -0800 (PST)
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
Subject: [PATCH v1 05/10] man/man2/statmount.2: Document STATMOUNT_OPT_ARRAY
Date: Tue, 10 Feb 2026 02:47:38 +0530
Message-ID: <91f613b422c405f77993c2d9c993495a30fb7e53.1770671863.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_OPT_ARRAY flag and the corresponding fields
introduced by it. This text is based on this commit message [1].

Retrieve only file system options, separated by null bytes. For security
opts STATMOUNT_OPT_SEC_ARRAY is used.

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=2f4d4503e9e5ab765a7948f98bc5deef7850f607>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index dd1f1f17d..e47af22c3 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -52,6 +52,8 @@ .SH SYNOPSIS
 .B "    __u64  mnt_ns_id;"
 .B "    __u32  fs_subtype;"
 .B "    __u32  sb_source;"
+.B "    __u32  opt_num;"
+.B "    __u32  opt_array;"
 .B "    char   str[];"
 .B };
 .EE
@@ -114,6 +116,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
 STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
 STATMOUNT_SB_SOURCE	/* Want/got sb_source */
+STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
 .TE
 .in
 .P
@@ -274,6 +277,16 @@ .SS The returned information
 .I smbuf.str
 the source for the mount.
 It is a null-terminated string.
+.TP
+.I smbuf.opt_num
+The number of filesystem options set on the mount.
+.TP
+.I smbuf.opt_array
+The offset to the location in the
+.I smbuf.str
+buffer that contains file system options separated by null bytes.
+They can be iterated over the help of
+.IR smbuf.opt_num .
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

