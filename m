Received: from mail-pf1-f194.google.com (mail-pf1-f194.google.com [209.85.210.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE09221F06
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608934; cv=none; b=e+/msa9yPlvL+8vwC2ovZy2vhjlE38CYT/KjCP9ql0aSXSMFdo9Wkow3wluNovYR0fxAwFiwl7XhT82ESXkTpyHuGHlvNQM2IAFRowE9vQg4p/Zko+C4gMDty0nrYccwqyV3WOdGrkLR+G4pwflYLZJ9LFJ5sXbv9PZrsYNsM7A=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608934; c=relaxed/simple;
	bh=+GxEdSA1yQcDTlFtje4y53WH3Kd9oUBvg19BPOPvxOg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XYDPEgcTXil12MD7ySu5WqQ78VYuexQTFbrq4l1zCHP95BHFm+XUh/AweVLn0IuWwN8IRgBOBFC+as5kngXh6aQNhL+YmG2LMopAXYME+TWxs2fUUgua7f3xl3TotpP9nUMUNKgJz2XvOTYS4SZPBstKV33y12DRjDPzT053oPA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=boQgyPYn; arc=none smtp.client-ip=209.85.210.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="boQgyPYn"
Received: by mail-pf1-f194.google.com with SMTP id d2e1a72fcca58-823081bb15fso3883030b3a.3
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608932; x=1770213732; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JJgyhC1v60HrfWitit72g3Ghh592jCmfJIyC2pa91ZM=;
        b=boQgyPYn4bOF0IJJf47o3+YuXXAJ2GSo6MXx3OJoDAX5Mn9kj33E3bRc32P9V51uv6
         aG8CtpexfpHT/ZV9DNQ+V1j673vtjIZVIDoR6t0B9glqHKEI6ltoK9cLVzKwuHRB4M4A
         lRFZ4kqXCF2T0kWnfdc0UrN1qmJXJ5FDU4huIxtdwqZY5zfHJStFQcgfm/hhcS6ClaO/
         4WWD2YgR9W/2Bv1XytU6z6jBpliDzm/F6pcy/7biZEkiIY2rtn1CEvKQQHjzHAB8N3o9
         AFuJQGbNljX1QeTS4wRn6orqtWRD4OjN6x6he0XZAAtkkvgcto4lpwhXBbHnP///00GS
         ZpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608932; x=1770213732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=JJgyhC1v60HrfWitit72g3Ghh592jCmfJIyC2pa91ZM=;
        b=hPvLwoDcbHAY1d8yt/LsKUHbCR6htv1LKBtyCcBSqKjkoG7SiqMLeI77gdVTusNv4w
         GWjpKbj9g5M9eNO6CiRvs5SnwmI9C+JXGuIpPP/HRJ9lbphyWbGXn3bJqz3uxLGvB/Cl
         +8SQXGl12LeMkHrALq21GPDpRydtHrsGDrEFhyXan/HejJdQ7rIJWw0eGTwxkIQK9gLn
         24C2B3n/zUbE/5LU1DixjoO2WnEJ8OcMN0AAqf5hLKZVJGBIAH0NP04n9ydp0hwpQm3V
         jCv2zPizTgYZ7PW6iETzGUJ32El/yJl21vbf/KVZ38jvt3aqKnc57d1Jc72jDad9A/LN
         MvMA==
X-Forwarded-Encrypted: i=1; AJvYcCWg/WV8QIYNP47FVExf5kv9UkBGphTvkfqzENTj7/vX0LHJ09y3F+y5CfLTJ79EX1R9lIM+@lists.linux.dev
X-Gm-Message-State: AOJu0YzZetfBXifauloK2sooqgQlc0b1YJ/qYLGwcO2mCDB4W3AE7Rtv
	me4nN2FOY5eRPqzG2ZuIuTdzl5q9Ye980uUv96c6y5pqAn9MgEgUe9Bi
X-Gm-Gg: AZuq6aLWqHl5tZgOaMOUApALVVHJ+KKEh+ZJhWzu1R61vTu4DmE+TPxzN6e9oKr5MM0
	VVdnEg/sRDhApXLxqJWkMvaAx8DnuH8SA0Ret6DMyEIM5lIqzoenTIbuOYe5X64jPh+xCaK7/If
	Lh+DJl/9e/8s8+xsD6usWBSSEUeOBARZNJmAkQ1qvFyv7HKFLWrY/j2TMW/ERudvUWx/Z5GIstb
	Pq7tQXLifZLWwhcaa4SM2KOZkh3d7bHgaikGwDxlYmzzEHHBEnC+rEl5xdjdKlVpcrw3nArAcgW
	W62uZFIhAERD9IL7hOMaSkDHiaJ6a7a1/bsb9jguRlQ3FBI4F2ZYFGZjp4EpPR2VTa3fXRIxalN
	oHWmZ/tEBa+l+PCzwaDNWsbF+SmnknMPctWL/dPfhOokCbeGXY7FDfzEuPzCfvJv0Z29y4f9dCm
	vSunkAyCGDNp+rsaN2PpRYetUcOoRIEx+U0xFpYlVK3SM=
X-Received: by 2002:a05:6a20:cf83:b0:35d:1bcd:6882 with SMTP id adf61e73a8af0-38ec629f23fmr4538826637.23.1769608931962;
        Wed, 28 Jan 2026 06:02:11 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:02:11 -0800 (PST)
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
Subject: [PATCH 5/9] man/man2/statmount.2: Document STATMOUNT_OPT_ARRAY
Date: Wed, 28 Jan 2026 19:27:34 +0530
Message-ID: <be09040f394bd0a3ffd1e9f21ecd94dbfac97559.1769608658.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769608658.git.b.sachdev1904@gmail.com>
References: <cover.1769608658.git.b.sachdev1904@gmail.com>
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
 man/man2/statmount.2 | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 8d390fc53..e9e1f28e7 100644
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
@@ -278,6 +281,18 @@ .SS The returned information
 the source for the mount.
 It is a null-terminated string.
 .TP
+.TP
+.I smbuf.opt_num
+The number of filesystem options set on the mount.
+.TP
+.TP
+.I smbuf.opt_array
+The offset to the location in the
+.I smbuf.str
+buffer that contains file system options separated by null bytes.
+They can be iterated over the help of
+.IR smbuf.opt_num .
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

