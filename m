Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592893064A0
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672138; cv=none; b=mKYApTvuMLXBaGT22RE2YE4/VKfPw1p4y7WStU8NWxNGpgVU+Ze7tcbPimtanggrB+rJvA8dhNJynEBa9FrAyjKSDdq6/aYLU8clQ34MWCpiYPx5gtWHJ5roAMkbI768/LgpHCMvbPmYK7tK7iSE/ClFLCQlONPw8E2khhT1KUA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672138; c=relaxed/simple;
	bh=hLphhPXN4kRht9tHEr0kR0hjnjgtqkVvmIdhhrRhQws=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CsmkpFrjwQmY/FWKzNyIEihEF1Jhr6V8oKDUd1S75Mdnh7KE1LFzJGO1zspKmCK7XzZS2wuxZUiKX1RMDQQbXTwP11TJNhZ4/t4/+fjY4/pVwiKRXqupioVGWC8oWoe8JCb0M/9y/vOjDMznvJpFC1k0IylPfcHrCUkb29+Soks=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=FTBb/GcS; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="FTBb/GcS"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a7a23f5915so32129045ad.2
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672137; x=1771276937; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=vPYUQMsoaCZRY3HclfZK5Tlr7Prst6aINa4zW0vTaJQ=;
        b=FTBb/GcSlKcKpW7BN+E+eD1Ayfa3KTK+DsyKMCSDQe3+HX1cQd4S3EgrzpsaB6Nw9m
         ae36cXGIC9W1O0xTKxNX08DffCfDvCvqrRY4G9bu9DGqvPWpr2HHvyRUF8vBYAol86fd
         xKmvmNTMYWSlpbKAervZk2Gnruw+Fd844jY0tHswYDD4r8hYhiQlJqjgtdERew6XKKF5
         Lf9Qulzgj+FnBlcEAmLJY0YIq7J3v9zxAMw/+q9UsbQ2chG7Io3LnEdhen1nNomx5Ctt
         Ff9xny5oX8x1xwgzTiULjzLdtaebyCsBJTmUKzRORgDMC/Z3+XhR4W6xM8mugd+hSaOE
         7Csw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672137; x=1771276937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=vPYUQMsoaCZRY3HclfZK5Tlr7Prst6aINa4zW0vTaJQ=;
        b=GU7OCPPmcraPWldV7rk1Yo+2CXzwDbmZLIO1Rm+GPm8BGd7vH0oEdngmMpub3YEDsE
         HrzGi02xBTU1vtzovhFt0Pdn2cgn1DDARDVbte6/ovDrYeetgRaY1jWCqt9PqVpbzWd5
         h8PVddQakdCniKs1sD4bmPdt3IgX5GBhb5zjk094+wjMaTTJHWRYpwDJX6JpHkPGF+vc
         WezJ84PMi8fVYGDlziLiHDjNQwifzefAgqVqgkxMhFuuvRU2YWJfmgwc/UdfGfnJSvBN
         8XwLnQrebySccdFenY0ueTFKDn0OFwyDdTCLdNvxKODBJ/ytBsZGPfuKdSuW+2RcK8MU
         GqIw==
X-Forwarded-Encrypted: i=1; AJvYcCVclquE8PzF64OmJolnQpXgcbsveA8qTAjwVctudSOp2p3EAjSSRPFwwBj4EVDN4s1hYI4q@lists.linux.dev
X-Gm-Message-State: AOJu0Yz40P4NRzhlYGfbjWtO/H+3YS4oFURPPzxhUhiSZQU39sxO9tJw
	3MxWWMrSiXSRyFBynL8y/lnLEpWwO6jnCFehjM+xCykVHvv6b0fx9s1p
X-Gm-Gg: AZuq6aJW0lljYcBrpwC14A0gGZNIRVD9BKwDl9vr6J6ZHlb9KJ44Uy+UydfanqrgeH1
	aaTKZi69COmNMpuZy7UPIBlImsG0p9Kvk47asLLW6gFMQLExcY5XkYakbWz7XllKYkW1Dqjt3b4
	7qOtD/HPRBbIsfdw5WTHV8Uigk+6SZ1G5Dx5VqbVFHRdrUIkuMFivYQmQMaV26F6YQB2h4KmUwC
	bgAma0clrLGfdFRwMmruMymfG6lrohQUf1PR8q4WOFqKHAj+uPFqCue+hBn78VMLyiM1BfJ1h4F
	reWAbQpohL8IJ6HsspJD58xR3QyPsCsd766j0E7dMTj0wwuA+wTta6s3GSRIOpSBNzdPUFN610c
	YCpsml6LP+gTDZTLsUEG3MTtmU/bG3d8fpXxwcuTkVWIygnww35UMapa8OmuU9cwzXvy1oGwAO9
	r4WGyOwtdvOq8mZo42YQRdihxSD0oEysueKCW/dNX8dgU=
X-Received: by 2002:a17:902:f68e:b0:2aa:f9d7:68a8 with SMTP id d9443c01a7336-2aaf9d76c74mr36024755ad.28.1770672136406;
        Mon, 09 Feb 2026 13:22:16 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:16 -0800 (PST)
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
Subject: [PATCH v1 04/10] man/man2/statmount.2: Document STATMOUNT_SB_SOURCE
Date: Tue, 10 Feb 2026 02:47:37 +0530
Message-ID: <99da88a0ded02935d8ae9b5502f8ff24803ebcfa.1770671863.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_SB_SOURCE flag and the corresponding field introduced
by it. This text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=44010543fc8bedad172aa5b6c43480e5d2124497>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index b24b4a5fd..dd1f1f17d 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -51,6 +51,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_point;"
 .B "    __u64  mnt_ns_id;"
 .B "    __u32  fs_subtype;"
+.B "    __u32  sb_source;"
 .B "    char   str[];"
 .B };
 .EE
@@ -112,6 +113,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
 STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
 STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
+STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 .TE
 .in
 .P
@@ -266,6 +268,12 @@ .SS The returned information
 buffer that contains the string representation of the file system subtype.
 This is particularly useful for disambiguating FUSE mounts.
 It is a null-terminated string.
+.TP
+.I smbuf.sb_source
+The offset to the location in the
+.I smbuf.str
+the source for the mount.
+It is a null-terminated string.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

