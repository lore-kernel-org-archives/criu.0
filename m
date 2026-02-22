Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7604F2253EC
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771925; cv=none; b=NDPMpJY6mOoX5dqsTEOdfow32+hbRcbxaiHVevlRX2HGmvfZY9r3CAHi1cg2WczY+lPSMORSvet9vFVrRn671nz9l52QFoPdIEuV7NfLtFU/b24AcuxcPJAbXM1w1QZIopJ07wsJ5Q2jSZ//V2AxjgufyDU21OdgOgQUh6qBy1Y=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771925; c=relaxed/simple;
	bh=4psPyNHjjr6cesJp68pwEkIUFcdurTM+dBh+FWXuCD4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WqIYzkEbO1jWfJ0couPGd0y2SFLCUEgcb1RvuzIwFOmKIIIufk9fuc3ZMiJG47wxbbSVE2uokI9BRFiiZEEpDJVFcX2mmRxzVkuLFnQoRPoIe0OCRWjvVBPTd/DdziV/ZjZBx8Wce1El4NEqy65D9KlDMrB8mS3XsDaC0Idlh6o=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=DnNY/ca9; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="DnNY/ca9"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2ad22a5e245so23651615ad.2
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771924; x=1772376724; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=CpwAPmqADOAPTXRI5pHi4gkHnEnd9mhehY8QXM3FBx8=;
        b=DnNY/ca99o/QluHJpGPEgWSXx15t+D6LB9RuJLBsjPSHWQIWl0ylBCk8Wjh6WaJ1Xw
         7GVBwPxmdLLXxXHeovZZsaFOXJonuCgrQOkRycVIaM/cXCsYtKby97xDQlOFMNEft6pc
         47oNA8hvbS+1a6/JNSdp5Fda71eXM5577BNMHEQXNSO58FxbYa4Bqov22QYQKxykSXE7
         eKlYP0QncEso3VNNQNMEmXhcTZvxX4WT1B+3T0LMH/UbIzFxEawHsOl7gq/NptblSKF9
         ulAcuadkgj63bEontsjyghNXf6+DND+abwfG7jakBnJs3AS0P2Hpfm0EbnMiwqDHjLXS
         nNnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771924; x=1772376724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=CpwAPmqADOAPTXRI5pHi4gkHnEnd9mhehY8QXM3FBx8=;
        b=u76W/8bYjYMGFpmoPwbnDhiJuKuEx0z5HOKKGIp05ueH+v5Ivk9BsGKgoLXj9a5FXM
         x9Jjo09IPoXYTz5icZrv39dxKHCkVnOhlu0mm54Wqyr3RdFafUhrAjbjnQn9BuROq6jp
         /MBm7Vf8plQ1+D+8/wA5V9WLCuGmapKYurXUyNueaLt+lPyQqgRe2qV0G1nGWcI20L/l
         f1Xhu0YL5FXmJnVOMuKgR3q1nWwjBM+GbLqkB3qaG1tKNCOCDL+oyBfObQU2AfBnod6V
         XoSTXE6hucYbUEv8MdLxmtDWZLOioDc2e2bF5YSNwCqnvUAI1kgInzMzXuiwsyM0zUFL
         wjzA==
X-Forwarded-Encrypted: i=1; AJvYcCXiF2SN2kHJ8OcSWXu/xbN8bsnYy1gBofpdDPhPgzdO1LgCCYU6VS+T3/r0z6/ENnxSGVhE@lists.linux.dev
X-Gm-Message-State: AOJu0YxYyc7zJMBzHyrFjj8DF16YrBxOpvsoE9+MfKrWxr+uXn6f8jM5
	K5/WVdqAbdmHIq+PQMp7dTiil7FbnUtXBQZ3VQhk+0puxOSArgPa5KxT
X-Gm-Gg: AZuq6aLg3j7e70th86CEKg7PJMbII+3X87BexaAM7SbKwj/WPvOuzP/G6VawdLdJSDE
	pahxOQc6Q55+d26umEUxWkh+G87aVurBSR0IC7exsrcC2ivW/iodsTaKnHETIOGkHQI97w3prBP
	mRp7kiAE3LkNnUmHk3E5nvjEPunbVWFcyVbDq4ZcVVw65oFMJuA9X+KURdiD8YyhmOOxLFfuIBs
	SYZjRxk2VdLiHUGWXu0kxVF9O6L5KJUe8HrUYpol5qHIrzrVFcRjJJypoAuNIu+K2tqXxOaW92V
	DS8ZURKg2lB3yIaOO1gUGn1Vp6PqxVf+dOVCKjdtWilV8AawTaofDBI3GeGnkGj9eWZFo8V/n0t
	9TxnNyrlMlaAsi6CG1A+0tZhLQTXteJj85PZhE27J2aaGKsqtCH4D+2hpa2xffcM0YjrM7pTvGL
	npbZTW+vHGNo8hyuuCQe5G+xfsAgJBnIfpPN0pRjb2c6DQBeJ8sZurOBI=
X-Received: by 2002:a17:903:286:b0:2a0:d629:903f with SMTP id d9443c01a7336-2ad743fea3bmr53322925ad.9.1771771923752;
        Sun, 22 Feb 2026 06:52:03 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:52:03 -0800 (PST)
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
Subject: [PATCH v2 05/10] man/man2/statmount.2: Document STATMOUNT_OPT_ARRAY
Date: Sun, 22 Feb 2026 20:15:55 +0530
Message-ID: <4e925a9f871ec408d82db0124300d97200c4a778.1771771560.git.b.sachdev1904@gmail.com>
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
index f7a2feff9..c238a3d9f 100644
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
@@ -276,6 +279,16 @@ .SS The returned information
 .I smbuf.str
 that contains the source of the mount.
 It is a null-terminated string.
+.TP
+.IR smbuf.opt_num " (since Linux 6.13)"
+The number of filesystem options set on the mount.
+.TP
+.IR smbuf.opt_array " (since Linux 6.13)"
+The offset to the location in the
+.I smbuf.str
+buffer that contains file system options separated by null bytes.
+They can be iterated over with the help of
+.IR smbuf.opt_num .
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

