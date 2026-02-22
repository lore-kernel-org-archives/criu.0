Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CBD335BA
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771931; cv=none; b=H3+iRp8SC/3jvWfMgNBpnkStjG7rZ4Ia9DDi3H012ZVrWO0ylewgb4EA75uQUy2t6vqlrx4feDzZki4HB5L4ukTlId7KglQYeilCZKai3sJx6EVxGFHlT0/diXHhR2uFR0TkFyTjHchVPdevyJvRAW+TSZFJJf+8GGhx4bX7PWg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771931; c=relaxed/simple;
	bh=rq8V9P75b1Llpz/QYKlVd/DNGPDYJVp3gcuc2l0e8zY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FKyH6exxkwkCOP92BlH/E+VOEqESDiTGQ5Fd4+Yg6ssP5gCZsJUw+2AHiA2nzOrldA926XCS5JkwiFBmc27S5YdkqNN4uMTzWsC5VmwpxxcAhuUF2FTA9L6FGax2d+F2vHuFT7iaXbVqOq+7/o4psbDdyc9m91GEdwa52Wy07kQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=drmWG0G8; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="drmWG0G8"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a77c1d5c3bso14359975ad.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771930; x=1772376730; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JwMOtRBGs+52yq5wfpoCSfdrBzsp/DUlSGxZESfUN9o=;
        b=drmWG0G8M4Kdi2ji+Md4I/ZcxBIiH+2NvozU9/WgGMq+KQWZY/rA6sE43ieeRNPJHw
         ZUgH+Fw8JYMSfRfHC6EKhop4okonq08lje0phimHZ5vkt7otYoJMf68tSxqbEuLZP/Lw
         XfVj5zYM8ACXVI3l6Om9BWra7EGf9V0D1srSvmKmDvImwgz6+IH5GqChHJ1XDwHObKdJ
         9J0795n1L1o5AzsbbPlF21go4PNpA/ltBJfYXvF8cC67EsdbzguTDJwToTt7xXdZvWFR
         mYWgHitSRSmuT/oUiAcSfr//qj6JnOyx01BcQjfRl0BGApo42Ilz1JLXmz4hno/2UU/m
         FXlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771930; x=1772376730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=JwMOtRBGs+52yq5wfpoCSfdrBzsp/DUlSGxZESfUN9o=;
        b=Koozev3cunn147RtcxATQ5YXZFKo/qYDzzJX86IgrfSr/NnnKuNXvMS3/3ly4cJ310
         I1pRWzABmkeAHk6Drf/r8diS8Gh3xuLKBb0XOTgh+cXbbJI3BtsZeVbqWL2OY16/GO30
         5QEFlPOOtfKresXdPhU+QAyg50IcTCisBj2+wAr4mEJ/N3ydBaxZCOkmSSK1sGUjXhia
         28T15JsLEStUpRC0g/zaayWSBfFZDDWM2Kh/mZabKsscicYKc/1C/s8lGbhebyCL9OcP
         Vwy1atZDkaevp4q8mjFKyTPF8yQvPtDfNZZhdlk19N6WYBi6KXF5CBbtNkUlT6J61xmX
         +Q+g==
X-Forwarded-Encrypted: i=1; AJvYcCVF3OBeZZIeMdPoFAt5C/nQ+r4WdYuNg4WxQhNTe2jTBqMiLWCaGHNGGrHag/+LTCnKwRU3@lists.linux.dev
X-Gm-Message-State: AOJu0YxjSfb0oDMF6HoZxIiY1rqR1pnt0oII9BlYGGSmP3E/82iqylN+
	Uc1XU8lgk1xc8tGGSrnCenz4JKQFHEDMQQHVWacKOOGWYcD5qBCHPKhR
X-Gm-Gg: AZuq6aLPp0G3kyX9aW78N6K9APvv9v99nPemh6yZWWsq+dZyMJoA4ChzTaoYJnPZU0B
	vqK+d+3TO3+Wdb3aHjAKaqw9wJpgnQNO4MSR9Bzxkt+SBATuK4If2MuAtS3pestFMqJKP8Lpukb
	FWD61VzN2MjknsCWThLVypPfpRFJPAUuYdx4jwgdHBbYOWsdX2aJ6Xq7JkZWgdEGsf3XfXpoz4f
	qz2zDkt/DsmdW0yoCbSpRxg4jD8q9tcbo1Nc57V4Wy94cT2qHOx019xUqBi/Fwu7ZdyLBTYLq7W
	LU1J28viybZ25WgCkRw0AgwQ9NHWXOtlvoRUguHJzkTf5p4nd5xvrFuQNP0J2dM71StWMSCyi/t
	JuG/jIRVVah5Z60AWdwiNL0j/jPYswPXhGaLiMXSJ1X4sAERtZnO39dedSeiXpSzgQC7vr0C34d
	IY1KUEsOcgbBd57luriv0OGJVL5ZgDNOuDIW/ispCogGOddBeu5s1zFKc=
X-Received: by 2002:a17:903:4b30:b0:2a3:1d78:7505 with SMTP id d9443c01a7336-2ad745690bamr45781665ad.56.1771771930023;
        Sun, 22 Feb 2026 06:52:10 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:52:09 -0800 (PST)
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
Subject: [PATCH v2 06/10] man/man2/statmount.2: Document STATMOUNT_OPT_SEC_ARRAY
Date: Sun, 22 Feb 2026 20:15:56 +0530
Message-ID: <185c7248b4ee5dbe840904d0b0b3782b29ed6579.1771771560.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_OPT_SEC_ARRAY flag and the corresponding fields
introduced by it. This text is based this commit message [1].

Retrieves only security options separated by null bytes.

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=aefff51e1c2986e16f2780ca8e4c97b784800ab5>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index c238a3d9f..c4200d76e 100644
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
@@ -289,6 +292,16 @@ .SS The returned information
 buffer that contains file system options separated by null bytes.
 They can be iterated over with the help of
 .IR smbuf.opt_num .
+.TP
+.IR smbuf.opt_sec_num " (since Linux 6.13)"
+The number of security options set on the mount.
+.TP
+.IR smbuf.opt_sec_array " (since Linux 6.13)"
+The offset to the location in the
+.I smbuf.str
+buffer that contains security options separated by null bytes.
+They can be iterated over with the help of
+.IR smbuf.opt_sec_num .
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

