Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BEB30FF33
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.196
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672126; cv=none; b=dHi2/uiRILoEC40Le4V/iR6dp7tn0nib1YlDL29iXtet3vRHDLpQEDh6TDXOTx55KLijwMfXAiJLDPyrSiIwF5uIB2Wb4u0/EKZw8QLGEq/ajMs87jAOmiEgwh1x5Ots7yZqhhtiay/to90AjDF7FZ+sCrNbwqtKYDjvYiiXED4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672126; c=relaxed/simple;
	bh=SpUWHm8gZ5CceaeF0m1Ops9eD0PyJ6acr61KvSfn7Z4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=a/rwPSyJl98UzANsZs/Ageq/d9NYyUhhyi3PcxZHDl4Buqh7InaY3C5h+h8ax4I1s54z9OCP1YatZTMe8X9MV0zSlqfkmh4r2SgHELrxKo+/77VVeN88O2ng1FGqxIozsJeUC94pt3/G5rnekYAB+BhbCWaDXm8X4OXiv+8g9hs=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Rcp8O+vN; arc=none smtp.client-ip=209.85.214.196
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Rcp8O+vN"
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2a8a7269547so45281325ad.0
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672124; x=1771276924; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=PasGuMIVPiX2gcgn5MIdyWsDDAUt9OP40qYIb5B3ZL4=;
        b=Rcp8O+vNO2Lu4n3IgnK/yzKYMlhN+Kcb+Bv9RGrZobex77fnrw+N6NWEKWNH/Yh0+A
         VvrbdfM+T5mF7WjS4eZOIO6z/d+tw22LDJxFAXkuS5L8cTvEtapyrfPr9NXa3uKXWfrq
         2vuzmb4a/+/oacXsb+8LVnAyhKPoX46mG9Rfx+/kzJGaETIzeJ03aHnyoVJc79xpGj2b
         7GcaddKOPjcOfNUNoLsbEoxrBBag6EdDWiaaTr8cFuYFRsbNXqpRqnTlOUsRxrMAqJ2m
         BbDKjDv4H8+nDLAX61ie2GWIZV/Qw5xE6/P1g8ATsTh+Dx8XfEValNq15ZitbzaF6FRS
         q7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672124; x=1771276924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=PasGuMIVPiX2gcgn5MIdyWsDDAUt9OP40qYIb5B3ZL4=;
        b=VB5rr7V7sI8HfTARKQUrdj7QqLkxDUa6wWSkbL0uvTfhMoAo+XYXHdXdskGzJbu8Lm
         07CXMZTkRqAjqssLgte8Ju3HvO40UzwWHfh9EP5hFb79fHCoucUymrFytBSIG8T1tA1T
         DVXry6HBzhznZg/ZhGqjhF/ENLZt38zg3ja3noqSXqi7V56AI4v5e4lBvnSe2/dF9Lls
         s302g9SO38tkrrx0y5OImrEd5ajr07MFrUqYqiHyn32QAjnT+yxpjTsf2Mi33sLH84rQ
         e2HWEpKCkKSP1XnazpFEea5FE5uBBIt3kdyFBJvhW+um9PFX846YPJnR1SjDEDuk81B5
         1puw==
X-Forwarded-Encrypted: i=1; AJvYcCXXV8Fs4C4dG7ymhwvmRL+nYykhTWk12nEi5XltINHuc4pTawtnOFb4v5gtobGZDMGODJ8l@lists.linux.dev
X-Gm-Message-State: AOJu0Yzp8svABFRnquaA2P89OyEHk9mabiERJ+49lCDdDaKRx8pTdBLl
	7jVWE9GD7nD/6KqEAz6nOCTVYw5cK0+4NBCosBI4aIJWxQUZtYg3OIfw
X-Gm-Gg: AZuq6aLLu4SGOlPJAKHo2rpfEb9uT59C4sSpXvI1mtOBTgtZEznAIMzszCFiMDhDevF
	+sPG/Yv+rtgqp2Ptda2UuUKlbfQqxLHQi5hHX0TlxwhhCIbVVn8/dBevWk0UaNDBDBaYWFN1HzE
	JRD1Vv6L3BXviTVP0lOlpxGQEC5CWlTe5nMdgqsVYMG7C/hzSs3clVpC5vlX+Fai4MgMpkZWGX5
	I3hXP1tyQBvBR/fTB4N2GNEWYyo6iYM0UX5NwBWGFOytnnq2I1HUlcaNja5Ta4KJB/u41vjekFB
	JuVQ0CJTpWqNq+dEVR5dXFPiyAeIAq2linWf2ZundNiB5VLqyQyZzEw8rtybJ3o8S6KvEx75Jrp
	fDPf9yR4khCs1ySmcq86rjNjojqhOjc2rZGaIxXEoExdU4xZWULoe5ymM/cK+TvyXTzGIEHHVgj
	fNFTV9EOK1S7jM1c+ZCDGJQxGSb1aiDDW801zqHYdcUFEidCkW2DAm2g==
X-Received: by 2002:a17:902:f68e:b0:2a0:cccf:9d24 with SMTP id d9443c01a7336-2ab105763d7mr765595ad.16.1770672124532;
        Mon, 09 Feb 2026 13:22:04 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:04 -0800 (PST)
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
Subject: [PATCH v1 02/10] man/man2/statmount.2: Document STATMOUNT_MNT_OPTS
Date: Tue, 10 Feb 2026 02:47:35 +0530
Message-ID: <ece6d92155a289a30e316ff0c52bb279ec9f1186.1770671863.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_MNT_OPTS flag and the corresponding field introduced
by it.

STATMOUNT_MNT_OPTS is used to get all mount options on the mount
separated by commas. Similiar to how they are displayed in
/proc/[pid]/mountinfo.

This text is based on this commit [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=f9af549d1fd31487bbbc666b5b158cfc940ccc17>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index f5c4da122..fee37069a 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -31,6 +31,7 @@ .SH SYNOPSIS
 .P
 .B struct statmount {
 .B "    __u32  size;"
+.B "    __u32  mnt_opts;"
 .B "    __u64  mask;"
 .B "    __u32  sb_dev_major;"
 .B "    __u32  sb_dev_minor;"
@@ -108,6 +109,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_POINT	/* Want/got mnt_point */
 STATMOUNT_FS_TYPE	/* Want/got fs_type */
 STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
+STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
 .TE
 .in
 .P
@@ -159,6 +161,13 @@ .SS The returned information
 structure,
 including any of the strings fields that were filled.
 .TP
+.I smbuf.mnt_opts
+The offset to the location in the
+.I smbuf.str
+buffer that contains a comma separated list of mount options,
+similiar to those in /proc/[pid]/mountinfo.
+It is a null-terminated string.
+.TP
 .I smbuf.mask
 The ORed combination of
 .BI STATMOUNT_ *
-- 
2.53.0

