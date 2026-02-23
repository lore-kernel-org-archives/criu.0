Received: from mail-pf1-f196.google.com (mail-pf1-f196.google.com [209.85.210.196])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB07283C87
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 14:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.196
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771856005; cv=none; b=ESaG7nYn30TtfdKn5E8ojQYbE0RLazlN280G8QfnlWkFdj+3auxJm0kKHwDevMfVvfwznDV+qcej9K00QwXjOAKEbY6m7loFL/0R9U0Z5xnSNF/GXFayJXdT49lG7VR4l+b2cBAPLZ67JwDDF3GzuGhHhzZng2nxCUWrcXeAoho=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771856005; c=relaxed/simple;
	bh=7uSrSFnMi79kSzRlfziNDfIuAcavqnnheXk+ekC7/es=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IpucjP6ule/bWZHYLOmcv9TiLqPPdAumDdYZNbleV55lee51r1d6Kyzy573dFr3+aY7UAfD0aM5sK+2wM1fwVkDkOJHdwV7Cke0ppAY1wDC3vBnRSzDfsIH/PQiMPODE9aIv0l5b5OftXxvZ4bZqtJF58fa1iW7bKX0x+Aw01S4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=SI8C+hUn; arc=none smtp.client-ip=209.85.210.196
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="SI8C+hUn"
Received: by mail-pf1-f196.google.com with SMTP id d2e1a72fcca58-82318702afbso4020236b3a.1
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 06:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771856004; x=1772460804; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=2Jj7CK4lzak6eh8YAd0RaKb+T0gBkmC//KAb1xA1bE8=;
        b=SI8C+hUnVvgF6PQb47s+sVaIYAYgpKQTlqZBGe7ecYXlhikJHJHgnxdz+7QMf6EZT/
         rXvcIDmS4SIvK9oV9v+hspToVQ3uYvqPoEo35hhtBUZ0CHcIBYly4bgC/UiaMEn7uT/F
         hCXikJAoJLyRNi5VKulQjvvHR9lt4m3b9QSx/3/dWCKa7GQno3kcMVzmArOVqMS4/vxn
         d0E4NEHCTwc0UD4n8e762K3TGQ9nioGXBqwtVpcjcJNN9Cfat/91oCAU3+VXjlhYxaDU
         AFcTlOQr3X/P2UIaIri6RUO7fBviLdm9vouqh6LkhC70rGBI60MmvvNLz/PLJfLp+GyW
         OqYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771856004; x=1772460804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=2Jj7CK4lzak6eh8YAd0RaKb+T0gBkmC//KAb1xA1bE8=;
        b=YTtUs3MFCR9jqC/MuBwkUHICxYMUrEKT++8Cf7rbnH/M3vqNyDYcLbMKYqH/aw5q1W
         yzSfHBNQi/eEkLxyXrwXCkVwAjqP/A4kwur7SjeX36u9HssjpFmvCj9OAiniJrkw1Kb3
         Xw94hAS36UdXYCjmZhdMJ8BL27saUYHFUqDeuSfqIlxhU5/oNtXTvw2sZtdnuatUNLOF
         H8vOHHFhN/FzV4ohITKm9FoEVRL7AkYp0Hh+mLQ1ZpCN0qSAFALi63pu5Z28x6+84LFT
         a7toXl7qGTv9I4PoLYF5SN5/Pe4Da3XDKrIgWQQ02sDrk7K8PQZbQzJjN5f8q60TiW80
         HU+A==
X-Forwarded-Encrypted: i=1; AJvYcCWapW0HaQnmUuFlyn01aaTKZzNxGzgKAjPjbafKlidkc39KPAtllI69EYiPEt0aym4ehjjG@lists.linux.dev
X-Gm-Message-State: AOJu0YzvqjzLVyszOS0zYCsa7aR+wLMMCmYJOE/IFxt0yv7PeymzjJH6
	9PbmJs0Wx64MP4Vjw7eF2M+zzkfCneoHZqXP5Er29YEU0cVjdEKARRhi
X-Gm-Gg: AZuq6aK7HBd4kK7bOlpNUIIZWcuXPNrX60cl+4Yjm67xs8m01c8+w9PFulgAQ/uly0n
	HTMLWI8ZF7zNaOpFvMACqXxnx/9f+hPTn7UU+hTU1dwN0BZWPgp9XznFs9E2hR2QlhrVs+xYxdD
	tcOWV8U3cwmpnPXw1pse+qUMhqjhwLVRhbjN58PZqKFMkq/Ld0eMyt7z0vUpfR1R9GnclcuOatp
	HgcLHetZQfqIHJXplvHiX0NxIfa0D+AjrP9z8VPlIrszBrhkqhZrpPfRX2cNCfj8q2HP8r17LuZ
	pjWuyUHAFN7wqm/vayYAwzUdmAwDd19Dt/K39vhBq4P1sN8n0njXoBPEi34uXCztbDFBtf/hFXa
	iKk1H7OS+hsRO/XFYgvzKhl4OzdL/eNXZ6pcd2GXrcQCXRyi9WJ+hvcWn85UhcykNz577mG31QX
	PtKltsNwk8ZIW1lf/X7Do7mr24s3qoKA8UFOAbCDZggdefrqZdyYbWwJJXGkaOOqCu8Q==
X-Received: by 2002:a05:6a21:e0a4:b0:393:f002:ff59 with SMTP id adf61e73a8af0-39545e91cd1mr7331311637.19.1771856003804;
        Mon, 23 Feb 2026 06:13:23 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-c70b71a75e7sm7214260a12.14.2026.02.23.06.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 23 Feb 2026 06:13:23 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: alx@kernel.org
Cc: avagin@gmail.com,
	b.sachdev1904@gmail.com,
	brauner@kernel.org,
	criu@lists.linux.dev,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	linux-man@vger.kernel.org,
	miklos@szeredi.hu,
	ptikhomirov@virtuozzo.com
Subject: [PATCH v2 4/4] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Mon, 23 Feb 2026 19:40:26 +0530
Message-ID: <4ac53f8183d28932a7a6fd863f079c2c0f396a63.1771855680.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aZt6WFt5uATpgPDY@devuan>
References: <aZt6WFt5uATpgPDY@devuan>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

STATMOUNT_BY_FD introduces the ability to get information about a mount
using a fd on the mount. This functionality is currently in linux-next
[1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20260126&id=d5bc4e31f2a3f301b4214858bec834c67bb2be5c>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
Message-ID: <57c96336ccfbdc05f60b7875c315a8c1dd0d14b8.1771855135.git.b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 816ddc24b..73faa8ccc 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -24,7 +24,10 @@ .SH SYNOPSIS
 .EX
 .B struct mnt_id_req {
 .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
-.BR "    __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
+.BR "    union {"
+.BR "           __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
+.BR "           __u32  mnt_fd;" "      /* fd on the mount being queried */"
+.BR "    };"
 .BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
 .BR "    __u64  param;" "       /* ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -89,7 +92,7 @@ .SH DESCRIPTION
 .I bufsize
 with the fields filled in as described below.
 .I flags
-must be 0.
+must either be 0 or STATMOUNT_BY_FD.
 .P
 (Note that reserved space and padding is omitted.)
 .SS The mnt_id_req structure
@@ -110,6 +113,25 @@ .SS The mnt_id_req structure
 .I req.mnt_id
 (Since Linux 6.18).
 .P
+.I req.mnt_fd
+is a file descriptor on a mount.
+If STATMOUNT_BY_FD flag is specified,
+.I req.mnt_id
+and
+.I req.mnt_ns_id
+are zeroed, the function will return information about the mount the fd is on
+(Since Linux 7.0).
+.P
+The fd can also be on a mount that has been lazily unmounted (see
+.BR umount2 (2)
+with
+.BR MNT_DETACH ).
+In this case,
+.BR STATMOUNT_MNT_POINT
+and
+.BR STATMOUNT_MNT_NS_ID
+will be unset, since an unmounted mount is no longer a part of the filesystem.
+.P
 .I req.mnt_id
 can be obtained from either
 .BR statx (2)
@@ -392,6 +414,17 @@ .SH ERRORS
 .I req.mnt_ns_fd
 were set.
 .TP
+.B EINVAL
+.I req.mnt_id
+or
+.I req.mnt_ns_id
+was specified alongside
+.IR req.mnt_fd .
+.TP
+.B EBADF
+.I req.mnt_fd
+is an invalid file descriptor.
+.TP
 .B E2BIG
 .I req
 is too large.
-- 
2.53.0

