Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD81130F53A
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672166; cv=none; b=AxpaA6TGj6+cEJXYY+8oFTqAbptYcIftR7A/MXt0l0fdQD/5L4XWJpfk0gby3NUb1mrPuFNQLaiNYT6BYrs9+vm3i5OaoXcZrNnuDXkYlbHwi7+qYlL2hevr4HDv6G2G3jucLr4EHmFUIvW7lKJ7XQWGHlzi4h2uWPozjsOpYDw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672166; c=relaxed/simple;
	bh=S6nXjY9htyGEyB/mgVY2E6dD1BoN/D1GXmGuUgqzVuU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=iW1l6nw3AYdJiabvneJ554eZE8q/FADkvAE+eIfXlTqhD1Mvq+ri9lBtfFuTw2+YrgSSI4bzO1Djk8KhY1TGrEAyI5Ca4jdPLf5JGhQcvRhswLlTBgEGUWM+vJ8RqyUAVtuSacLGZlFVTbvd81Tr/JDN9btWJMVtlEg0alkY0BY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=haGuf4wY; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="haGuf4wY"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a929245b6aso29839965ad.0
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672164; x=1771276964; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=IKf6o5zO4sCua2LGVZOEnR8f4cMeCsztQICiGiCuNq0=;
        b=haGuf4wYIbNFWjxXPbU3DFAdtJuag7GRnpbswvboOqbPFp+/FaYxvray/zgcUVlAbf
         N4NGwISeOCUbKH1UdA9I5URVcUrENRPuXSeN5PHpnkI/skCmfbPZfrWqPqIRKyLfwZua
         XRV1BNRHqYlLA5rnHE0MZ1BwQmxNa11FslpVURz5acSGVjvRgZ9XcQupnmhNal3j0TiM
         LjW9haDMO7wNz7Q24U86ccnUSUfR7CjA+bsBYxDN7cG4wK5onKF8za4CKqSKlKV8f4no
         hAs5kcMO9B9OM1QuJYhIxfKFb3FSTe5GC9obs7VY8Gjbh/uH0n1DoJvdhgjXqux9bYiK
         gssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672164; x=1771276964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=IKf6o5zO4sCua2LGVZOEnR8f4cMeCsztQICiGiCuNq0=;
        b=swttiwrqO0xHRlN8CK5ynUELVylyZmys7L7l55GJaZssS7pK28Fr0nAtSCpqV4KsMi
         1dCBUtgfiHQfggZbfOEt0K8/zXCcdZiOLBjd1w7PEJhFJwEOWD3K317z8uqWiTz2deYX
         qTDsA/SFZlhWbtC2PjMZXDHst8aO+ZuWILZsUAOR8IqmPUburA5Gyc5HZUJoDQweu4qv
         9s7/bYSZYx+BnohzmMda35DNonIrDTrUFR6EnMdAYNthCbnAeWA0w9c79YYR5ugT7eKw
         3OZCchoeWQm59v1G9EQJrkzY1/6cOKsJkf7+3K3x2QW0KGG9fohowfw3ErDeQKIxCumB
         7qlg==
X-Forwarded-Encrypted: i=1; AJvYcCUkeUxh8jLPLaq3FC11L+coYAMndINsPMzhGuPbbZvS/pX4auchOJ7oJbiqoWkgOWOp2Soh@lists.linux.dev
X-Gm-Message-State: AOJu0YwOIf3R/Wq8Ox/PAxd3gA7zm628Mme3YuwIkzH/NbqN8eQ8tvp2
	nlw1Ej8sIWPOgCOmiZNHp6p0Jzs2N8bKeIM3Rk964S059CNJusUiQdnG
X-Gm-Gg: AZuq6aLjsT8sgDDBzFTJAUnkxTLvUVUDFlgl5M/pz9W8RZZ4BOfe3CEHwVD4cKAYUz1
	A8P8myZKojnnhd0Wp5RdTAhkKPEm3g1QyMMhfMY0bEH8upNOqGlLZEmrhCfCTzp29fuOpIF9fey
	f5OYoIVSPQBQbPKTT4YsT1ZLBuJLslEaihcjP9YEMn6KGG+KKjX47vh1u6jLwMG0/K+sJQ6oPIU
	l5ehHHFyhjnkkEvk98rVpnp8QtdqGD8tHLWbTHRmXx6gAc8pjaNgiqNrXdshSzy0G8OuWs/JGBt
	m9TzmQpapEGZR/ssA1tjBN+vEuv4n0RnR0ZZNS6IKwh584mS3SDX4MHYvZ7l1ptjY/oysaciwcG
	DR1k1DqrQAQbiabqUocpXMf+PVCArABKG4F3FxA1Py9He54aGEouu+Ui/Ug1Th4ZvkOZxts0ZQL
	HKE4lsV9RRQt979zurVDpwvlfPKdqC8crImzTJ0hRX6f8=
X-Received: by 2002:a17:902:e84c:b0:295:62d:5004 with SMTP id d9443c01a7336-2a9516c4cb8mr143886555ad.26.1770672164200;
        Mon, 09 Feb 2026 13:22:44 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:43 -0800 (PST)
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
Subject: [PATCH v1 09/10] man/man2/statmount.2: Document req.mnt_ns_fd
Date: Tue, 10 Feb 2026 02:47:42 +0530
Message-ID: <43470f57e3a7ffdb7646e32a66b458e104b391f4.1770671863.git.b.sachdev1904@gmail.com>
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

Document the new mnt_ns_fd parameter to struct mnt_id_req.

req.mnt_ns_fd can be used to query for a mount in a foreign mount
namespace.

The mnt_ns_fd parameter description is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=9020d0d844ad58a051f90b1e5b82ba34123925b9>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 0b906a334..e835eb0f6 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -24,6 +24,7 @@ .SH SYNOPSIS
 .EX
 .B struct mnt_id_req {
 .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
+.BR "    __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
 .BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
 .BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -74,7 +75,9 @@ .SH DESCRIPTION
 To access a mount's status,
 the caller must have CAP_SYS_ADMIN in the user namespace.
 In case of accessing a mount in a foreign mount namespace (specified via
-.IR req.mnt_ns_id ),
+.I req.mnt_ns_id
+or
+.IR req.mnt_ns_fd ),
 the foreign mount namespace should be child of the current namespace.
 .P
 This function returns information about a mount,
@@ -97,6 +100,15 @@ .SS The mnt_id_req structure
 it should always be set to
 .IR sizeof(struct\~mnt_id_req) .
 .P
+.I req.mnt_ns_fd
+can be obtained from
+.B PIDFD_GET_MNT_NAMESPACE
+.BR ioctl (2)
+operation or by opening a file descriptor to
+.IR /proc/[pid]/ns/mnt
+and is used to specify a foreign mount namespace in which to query
+.IR req.mnt_id .
+.P
 .I req.mnt_id
 can be obtained from either
 .BR statx (2)
@@ -365,6 +377,13 @@ .SH ERRORS
 .I req
 is of insufficient size to be utilized.
 .TP
+.B EINVAL
+Both
+.I req.mnt_ns_id
+and
+.I req.mnt_ns_fd
+were set.
+.TP
 .B E2BIG
 .I req
 is too large.
-- 
2.53.0

