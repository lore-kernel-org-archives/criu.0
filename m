Received: from mail-pf1-f195.google.com (mail-pf1-f195.google.com [209.85.210.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFD233C195
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 18:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771870654; cv=none; b=mdsYqQ/RKCxiwb8GDzTzxuPQaJUfaPmLkOcny2dM8cncHK7OMzdrQKp5YvJ0R15emRIHZN4AJk+es5ScVLYS8KANIe9uXDIiz6vOsAXekV+eAnmE/6HQj/IMZxc0MHk7LhDcwqaCTGOrVrep9pK/9gi6j3jrxT6BS2J8UDoyU60=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771870654; c=relaxed/simple;
	bh=rKiSJpvHzC26gNwUv7SOHcviwsTuEgBEO4AKEmH7x5g=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WTa3ooMMFTJnoGrdfLGtB0l7SQqYE+bqbrkVB+21h1hqu1sGyTiqhXBYun57tdfgM9xVgkz3QF59WquK6JCxcvsRRDIewAgTbtRNlXJHl7rQ1wOu/sA+F7p5OG5Qlx5PT79AWmDxOQqfbX2qIAyCUzjK9EcJOgLfMP3qzq0Vpbc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=NmDgvjuK; arc=none smtp.client-ip=209.85.210.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="NmDgvjuK"
Received: by mail-pf1-f195.google.com with SMTP id d2e1a72fcca58-826c49b7628so2333748b3a.0
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 10:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771870652; x=1772475452; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=Wcw/PqwocRM5Id4EKWOCJb15MR8JyYwObAk/H/U2vB8=;
        b=NmDgvjuKNts57C0tFvz+qHzM2K6XgESFsCmTPQHviTmAsz5ORy8tXUnoiaODLA3DVV
         NiGDX69V4mfrq8p0FligHB3kRV9X0t/U0FR2BPxTQ7aUEruLjR4PeWrIAw2RvAMhVBXi
         DRBnJrekSv8URKZ9kx0UP13SyE8ppfVP9mgh77Hqfa14bBO36MZBf5O4cGHO5kCPcdaQ
         iKtXVTYyO8ezrwTpSl8U1fxFMxylCD0gju6uSBXKgiCPvGUhm/ZcDqaKS9suKjs+N1YY
         ixnT8auAui8ZThR6B9aXbdmDKUtDyyJI0c/ldAV6VHSyIVP9zZR3xfJo5U+6vzsxEODA
         csGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771870652; x=1772475452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=Wcw/PqwocRM5Id4EKWOCJb15MR8JyYwObAk/H/U2vB8=;
        b=UAwE7ZPrlZfjHWrdKDMrdEtVlhFBjYH+kuOHSoOYS7MXZ2703N21WD6OKXkIbs1XiI
         iuDS0+TjDh7CpJoTWAMDJZLhKtEBLj3fTs/iCDjGO+1IOfjTIShYzWmCflQ4Q0FdWG1N
         6HL5oHk85NTBLlR+bqa4TDCxbnaORDU4PgyJvvn0HrslAZKXM7ryLY8lu7pvrA4IDNnc
         /tnOnEHv1QAqQE0TZMnHFQ2bGjsaqdW5TsVBogJ/5nvRBLNvCoDBrrNIhRCGGvYUjTQb
         xKROp8WiuGtiNujIX1abL+nWsDeRmqWbA0zpdaFUO/6SOmp2KAAFu8RLdoOADsG/WSdu
         CYIg==
X-Forwarded-Encrypted: i=1; AJvYcCWONNJfNYupK3WBHKf/kjhvxIr64e4lsjQY5ZstNr6HUBj75AOVVw3vKP+KC8L8zSqVlY89@lists.linux.dev
X-Gm-Message-State: AOJu0Yxo6KNuighElHzZQgkYqurvGo5WnKzyhC9lfBZZtD6jUlPP10lc
	iu3tEaek0Y6ZFhty8NJvRILZP4hfMCNjIUoUVFs90aas4B/bVQt6NSin
X-Gm-Gg: AZuq6aLsPSvwkJPRWnW4eoIydv++0COqWj8CIyz+L7uNQ63b0puqlXsAxzkKsa0JBIB
	hLbMTK6MDFL+hSjW7yMlY1cZJagYq2FwUTMdTrnKCjQ/YWaNztHxghRO27b+Tlj1ONy6Xb9j9mx
	9Yy7ApJ66mX7hCIeAwfzPMpq7CzmEIpGrNP3t8C3dVkRUgrhyitTKFTWyprHNdcp50B2iV1u9Oe
	yUvPJA77A2cQBZSuB611bFY4rAYwKrIY+/RKfqEZlKOTnTy9h6EHg6lCKp6eYnt+WCqh8X35w+H
	zWTml90sTrAYtwyMOfI3amyNHXPuM0a+r9Blqb1G5JYlvWmVCvQauD4xTaNm4bJv97cvQDPnYvz
	pEtJ0C2huGq1lbl2YTIG9FMpof8ulogg37xhA9hnlB3DN5SD7ZWLpmVJVNowjT9kaN6BaVs6juZ
	KZvohrHMKHb0OgrES01cvcwHT3D8GtIQEsWnR+ZdVIt+BnNg6NlZIudg1Jkj5FyUBr
X-Received: by 2002:a05:6a21:e0a4:b0:395:7fb:9362 with SMTP id adf61e73a8af0-39545ec9972mr8379963637.19.1771870651808;
        Mon, 23 Feb 2026 10:17:31 -0800 (PST)
Received: from fedora ([2405:201:3017:184:8df:188f:bb44:232b])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-c70b726eb92sm7888784a12.33.2026.02.23.10.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 23 Feb 2026 10:17:31 -0800 (PST)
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
Subject: [PATCH v2] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Mon, 23 Feb 2026 23:47:03 +0530
Message-ID: <7d4b22c595feeadb3be6df8a8781344597120f7e.1771870502.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aZx02VGlW2GfBdce@devuan>
References: <aZx02VGlW2GfBdce@devuan>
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
Message-ID: <57c96336ccfbdc05f60b7875c315a8c1dd0d14b8.1771870334.git.b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 5ac96796c..a5b135bee 100644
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
 (since Linux 6.18).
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

