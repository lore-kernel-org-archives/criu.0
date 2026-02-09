Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D9830E843
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672154; cv=none; b=FU27NuWW+QCvXwHGtXtoPambS9XZV7nNP9bwbeDYY9tg4xNAbOpzY6Y7/SEgjZfFGTTnS9LXfJr30iTxHLWyZ7hQLHjPFZq6ekn2YUqi2NfnECl6lMqqog2X7dtpUKi1u6KistUbMHO173TWlSwcsDquikS2FG53aD9fLPrLCPk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672154; c=relaxed/simple;
	bh=CDtJC3aUf8bV9z2g3R0+16wSzbMNzpycJrrTnlUwerk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=J8aYBZlvW1uNvgAyO2Cg8vRGc8XwEY+ZE/mCuOfdwwzewOjLML2l4AdKMjoOa9rA4Gcssd2OqfPxDr3/kJwIQBP543hABzL2uRdrN+clUi3Fx+tSPQF1Vw/D1WVnPvOvvmYxSvzgJ/2nzQa/7FCBM3cuLB4EesCC84KT7YwOVTs=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=kCcI4bfh; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="kCcI4bfh"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2a7d98c1879so28136475ad.3
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672153; x=1771276953; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=CLRrj4+71aOFSQmtioZ/w85BdjhNNXXIzSVbSmo4NSo=;
        b=kCcI4bfh8Xb+MMaHWRoOEQrdkNywz5MZZOqNrqfvWVE6DXgu5BxD2719BpoufV3MwW
         E6QOpCM3/DYP+v0V7ARDaGdDI8D9BXJXT27EtNqPKOnWyZTfnjSe8nYNNE7o3jEjuGFz
         BfPi906tufSfOdUk8InAW2Jy7mcw8y+LKS3ZH61putACQ9sD4V9hdHqe/NCWLN4gO9T9
         WJ1HWdfc0P+F6aubFjGHuAShT+zgFU0/nExJw8DEUN4xWujNI6QoYNQhjaKDjbCCHvy8
         kbEMDIC4rcU0UlbQtSzCr0VoHEwB9Tf+h2/Uk5pvyg7/uANg/Pg7X7ILjIJPMrUiYmNH
         FOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672153; x=1771276953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=CLRrj4+71aOFSQmtioZ/w85BdjhNNXXIzSVbSmo4NSo=;
        b=tpDcG+w1gWuiYQzaP+GVWzoIXjl0+x66N1H59CE7s2WA9K+jN+OWwKaO/wtC9AqlQ4
         CwkWWcERTeXtePDAHfk593wyPhqgvTqSccEpK2LjItKLIzxiY1HOnZXXPi/BFL8cCJKf
         BLxIQr0EaUmOXKAnH/90dXJ+03HzDSz6fxayL4FWQFji6P/u1NH6loz0avEu1l/GJ78B
         1wP6aJByZlJiQUH1fe6lUqNo3DPpnQz80XfPfbjkQFVKX2X/0UAgsXDegetysPTVba+M
         iI+uNBsLc+WcBoweYCmEc/ZSotUEmz8772+TCUVyJA3UrwTUzFRKKdphSOVWLCEXCyDZ
         1wbQ==
X-Forwarded-Encrypted: i=1; AJvYcCWoVEtnY8qxM0iZDlJoGfmppApsUP3IWJrE0PzmgTtq3hODwLRV5XxobgytV7CtCvdorTNr@lists.linux.dev
X-Gm-Message-State: AOJu0YzqR9H8gRmtOODQmiV7UcGE9xJ6CcDPO8xEgVBFwGdn7G9rJtEC
	tLdDQz0xUIYBbkdVB2mih4eV+DPGiotdKL3MjO1o9/3mwcmHclmSeaGa
X-Gm-Gg: AZuq6aJvbRUlbA8ByTDha1TdFbe6kjgRY1WePJxTjRtd/tIcVRyiX/Az3nJ6z5r5evY
	WjtLsedF/FPKCkxI75qkZFM+i1hInkh+1SyObOjxMHWmgXIxNw3fjvZlo3hUikF9hUirEACExcG
	T3gCQ0TRJFNy/itX2PfNC6hjOZbKXqrJB/Z578MlcCvEHYvEoP8rTy5lVNCRLWO68qM8dky22ET
	G/BUmZtythYOK4kT4PhnfdRl6LIEQEEh+/a4DXp74hy0nzXRQXzshZe/ABRYfoL55PCqDDXJ4Qk
	N6tp+QGVaHrQIQ6coALBfqDvoewoKIDzIl6aHThXmLcP/bP24FxLyL7BC3Wu2mvdlyf8Z0tU1TD
	M0U4DNtHCfCQ45acycP3lY9nvmTHkxJMh//qolBJJcCUQjadU55cWeuHBwwEqtZchOIWtvE0Rj7
	UOhPv0kcy2cG930CJRzVIO3AzjHhgZO3bIcvb9OM+XygY=
X-Received: by 2002:a17:903:2282:b0:2aa:cfee:a476 with SMTP id d9443c01a7336-2ab10b3dffdmr512575ad.48.1770672152988;
        Mon, 09 Feb 2026 13:22:32 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:32 -0800 (PST)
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
Subject: [PATCH v1 07/10] man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
Date: Tue, 10 Feb 2026 02:47:40 +0530
Message-ID: <fe86edd32cea5b9bf80320fc2ce9b6507a85af1c.1770671863.git.b.sachdev1904@gmail.com>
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

Document the STATMOUNT_{UIDMAP,GIDMAP} flags and the corresponding
fields introduced by them. Most of this is based on the commit message
provided here [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=37c4a9590e1efcae7749682239fc22a330d2d325>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index b7acde8f4..4da55eb38 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -56,6 +56,10 @@ .SH SYNOPSIS
 .B "    __u32  opt_array;"
 .B "    __u32  opt_sec_num;"
 .B "    __u32  opt_sec_array;"
+.B "    __u32  mnt_uidmap_num;"
+.B "    __u32  mnt_uidmap;"
+.B "    __u32  mnt_gidmap_num;"
+.B "    __u32  mnt_gidmap;"
 .B "    char   str[];"
 .B };
 .EE
@@ -120,6 +124,8 @@ .SS The mnt_id_req structure
 STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
+STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
+STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
 .TE
 .in
 .P
@@ -299,6 +305,34 @@ .SS The returned information
 buffer that contains security options separated by null bytes.
 They can be iterated over the help of
 .IR smbuf.opt_sec_num .
+.TP
+.I smbuf.mnt_uidmap_num
+The number of uid mappings in case of an idmapped mount.
+If STATMOUNT_UIDMAP was not unset and this field is 0,
+the mount is not an idmapped mount.
+.TP
+.I smbuf.mnt_uidmap
+The offset to the location in the
+.I smbuf.str
+buffer that contains uid mappings as string array separated by null bytes.
+They can be iterated over with the help of
+.IR smbuf.mnt_uidmap_num .
+The whole range of uid mappings must be resolvable inthe caller's user
+namespace.
+.TP
+.I smbuf.mnt_gidmap_num
+The number of gid mappings in case of an idmapped mount.
+If STATMOUNT_GIDMAP was not unset and this field is 0,
+the mount is not an idmapped mount.
+.TP
+.I smbuf.mnt_gidmap
+The offset to the location in the
+.I smbuf.str
+buffer that contains uid mappings as string array separated by null bytes.
+They can be iterated over with the help of
+.IR smbuf.mnt_gidmap_num .
+The whole range of gid mappings must be resolvable in the caller's user
+namespace.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

