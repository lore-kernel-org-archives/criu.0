Received: from mail-pg1-f195.google.com (mail-pg1-f195.google.com [209.85.215.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BF4335BA
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.215.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771957; cv=none; b=DnbV398poDJAcogyDq8MqbT+eXVsNwiXyvcQteF2z17v3AOd4yNb3inYjpNdnKNbH/9OrFMrXl3u1KjxI+YmA1MlgcJBxRC5bibwSqOCuV5ZB3MfhHkPW/eN2JZVH7BE53wMZdFAXBmiI+dBcGDS2ze9fWSzHzU30ygYmig6uec=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771957; c=relaxed/simple;
	bh=5dmlYxN368buXyULhBgm9nALSlTsfZpjP/Y3kgqmyz8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oXUVmJeUR1sVCfpkpt2FkIDGUqS0eYPPXCTpaXn4JtwRS5fWSdqx+1aRhP//DdbMcm3bHVr9QxM6bv88Spt7dtwS1UNLJGgvvIpM523CeP55FVIti20DWJWfPLFv9crVSDGPNvlYBuMlY01s7SX4XnIX61QvhOWVjF+cAhN74LU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=TYnox7z6; arc=none smtp.client-ip=209.85.215.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="TYnox7z6"
Received: by mail-pg1-f195.google.com with SMTP id 41be03b00d2f7-c6e2355739dso1200149a12.2
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771955; x=1772376755; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=/Gg7F7q6A5fZgNHOjOVz1Sbpoju5gV/tPPFqBOTskbg=;
        b=TYnox7z6+Z0KQpoa8eVU+gW/n3MU1mBI5ZuzlqmFFusmsRSybMNr38l67qYL7ZPUWT
         lZ/Wxh6yoTsk6tD+xpVn3M/4grh27s5FxQi1m8GKzAnMqPOJbdMdR1lW4xf6V6ltl2Ge
         xzOh4HRXCBQtdT9cLXJcIaxX2sxTlC2VwG5aDBw+t44CXs2uMWzkLiMDDLGyCqjF6Xc/
         HC9e7xQrSNjnmTe1Rv7RdESDvbrQjRkVKYdILZfrfJg2XcwVEZEGPN6H1DaoSU5rejjP
         XHDLLUXvszmeZpOVOLLZTTtYsmAeg/0RMtKe5I7P8mEyNbUWSpOJdqzDFGy9aHOuh2rY
         XpVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771955; x=1772376755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=/Gg7F7q6A5fZgNHOjOVz1Sbpoju5gV/tPPFqBOTskbg=;
        b=WmyCKkRqytCjGmHhFQ/q68aXEG2lgrgtlKZRf+pNSSBCeNWPY4YlqLbgqpEXDAJWps
         sc8+OZig5Hv8v843WtNtOdayfOOWFdXvkf/mgXZgggDizmvWtaGYoAqP2XhVrsbx+uKr
         t5e56qfCsXhFdNOA2wIeRr18ufNH93HnLu4jZphITwUnJw0TN9aFRO/snhl/w8nJpGe4
         0w0NZNqwQIzjFov+JL7FcgqiH8w/0m+jMVScfy5qWyc/kzDrrl6i+szxHTTbrKZpgpX4
         efecHwHsHbV1kfT3ktJF9BToCf1lFKn/YWgjHlLh0euRrY/LAegeohEHF5zcc4wYy0ol
         oQlA==
X-Forwarded-Encrypted: i=1; AJvYcCV0xVt/NDQRaYjv/V9i8hp1Rx9Wx8lZvIlnCA8jBPICJZ53GQyQMJvCCH2ba7aK3l32oQm9@lists.linux.dev
X-Gm-Message-State: AOJu0YxIOAiWrvY23p0BMBrCnHJARuWz64/5Sg86tgRobX5LwSN8aJjZ
	wT4RMizW1QevWLad9AAXWs6CWgUA1wwTNun30AWfsiG7H6tWow2Z4VZh
X-Gm-Gg: AZuq6aIETCk3+yCfJdP9dYjDuFBR6qK2zZ5rJdxhzbmV49yup/oY0OS0J93Wcoe/JoK
	o+qLxgQCCsKZv4Tfvj6W8KUr7FamRMOm2JdfpLil2Tj34VtRP18MIwBumsOg/m0kY5Hwea1UFtR
	BFXZaX/mDZcEUNAvQ4i/QOTtAdzMuEN2AL/NqKDnwYcYqbTt8GX1ea5tzlOyL7nh+JQcYoYWZNh
	+OQCOFZXm3G3IDVWn+5SBRC/5VE0FW/zlJV7UNr/RLaSdvaKiCIINERxqGT4Gkxd+l9odT2mgF9
	sGReg6XLETX4mv+IYJidjSa/8TKIBehbxSozxmUqFchdyiDmfxBiQroZBQzjN45vNcTPCbbs5Md
	gSZGK6fa7aelvXVIh/fPLgTn91bnLUvt1+SCyzV6eBFU5bBAJ9d3ADMXwr16trGdrhG1pgG/Mcu
	y1GEE73KqttebPHhQH581bbW1DQ3w4FJPDqkfMlWU4l6gDsrEw6hDXyEE=
X-Received: by 2002:a17:903:32cb:b0:296:2b7a:90cd with SMTP id d9443c01a7336-2ad744edc14mr58475855ad.32.1771771954786;
        Sun, 22 Feb 2026 06:52:34 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:52:34 -0800 (PST)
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
Subject: [PATCH v2 10/10] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Sun, 22 Feb 2026 20:16:00 +0530
Message-ID: <57c96336ccfbdc05f60b7875c315a8c1dd0d14b8.1771771560.git.b.sachdev1904@gmail.com>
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

STATMOUNT_BY_FD introduces the ability to get information about a mount
using a fd on the mount. This functionality is currently in linux-next
[1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20260126&id=d5bc4e31f2a3f301b4214858bec834c67bb2be5c>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 0b3a65bb3..761df60dc 100644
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
 .BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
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

